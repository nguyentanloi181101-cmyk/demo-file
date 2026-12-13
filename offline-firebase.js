'use strict';

const MdhFirebase = (() => {
  const sdkURL='https://www.gstatic.com/firebasejs/13.4.0/firebase-';
  const interval=10000;
  const itemLimit=1000000000;
  let connecting;

  function configured(){
    return ['apiKey','authDomain','projectId','appId'].every(k=>
      typeof MDH_FIREBASE_CONFIG?.[k]==='string'&&MDH_FIREBASE_CONFIG[k].trim());
  }

  function encode(value){
    const json=JSON.stringify(value);
    if(new TextEncoder().encode(json).length>700000)throw Error('Dữ liệu Firebase vượt 700 KB. Hãy giữ bản JSON cục bộ.');
    return json;
  }

  // V20: same empty seed as account creation; game normalizes all starter defaults.
  function freshProfileSeed(){return {version:107,profile:{team:null,bag:{}},extras:{growth:{},plans:{},bookmarks:{},motion:true}};}

  function nextRevision(current,expected){
    const revision=current?.revision??0;
    if(revision!==expected)throw Error('Dữ liệu Firebase đã đổi. Đọc bản mới trước khi ghi.');
    return revision+1;
  }

  async function connect(){
    if(!configured())throw Error('Chưa có cấu hình dự án Firebase.');
    if(location.protocol==='file:')throw Error('Mở Admin và game qua cùng địa chỉ HTTP localhost hoặc HTTPS để dùng Firebase.');
    if(!connecting)connecting=Promise.all(['app','auth','firestore'].map(name=>import(sdkURL+name+'.js')))
      .then(([appSdk,authSdk,fs])=>{
        const app=appSdk.initializeApp(MDH_FIREBASE_CONFIG,'mdh');
        const auth=authSdk.getAuth(app);
        // Default Firestore memory cache keeps account snapshots out of persistent SDK cache.
        const db=fs.getFirestore(app);
        const ref=(collection,id)=>fs.doc(db,collection,id);
        const profile=uid=>ref('mdhProfiles',uid);
        const state=ref('mdhConfig','published');
        const control=uid=>ref('mdhV18Controls',uid);
        const system=ref('mdhV18Settings','system');
        const history=(uid,id)=>fs.doc(db,'mdhV18History',uid,'snapshots',id);
        const codeRef=id=>ref('mdhV18Codes',id);
        const claimRef=(id,uid)=>fs.doc(db,'mdhV18Codes',id,'claims',uid);
        const audit=id=>ref('mdhV18Audit',id);
        const stamp=()=>fs.serverTimestamp();
        const safeId=id=>{if(!/^[A-Za-z0-9_-]{1,128}$/.test(id))throw Error('Mã không hợp lệ.');return id;};
        const safeCode=id=>{id=id.trim().toLowerCase();if(!/^[a-z0-9_-]{4,40}$/.test(id))throw Error('Giftcode cần 4–40 ký tự chữ, số, - hoặc _.');return id;};
        const assertOperator=async tx=>{const uid=auth.currentUser?.uid;if(!uid||!(await tx.get(ref('mdhAdmins',uid))).data()?.enabled)throw Error('Không có quyền Admin.');return uid;};
        const assertPlayable=(c,g)=>{if(c?.locked||c?.transactionsLocked||g?.maintenance)throw Error('Tài khoản hoặc game đang tạm khóa.');};
        const snapshotData=(current,kind)=>({json:current.json,revision:current.revision,kind,createdAt:stamp()});
        const bucket=()=>String(Math.floor(Date.now()/1800000));
        async function mutateAdmin(uid,expected,kind,reason,transform){
          safeId(uid);if(!reason.trim()||reason.length>300)throw Error('Cần lý do (tối đa 300 ký tự).');
          const id='admin-'+crypto.randomUUID();
          return fs.runTransaction(db,async tx=>{
            const operator=await assertOperator(tx),target=profile(uid),current=(await tx.get(target)).data();
            if(!current)throw Error('Không có hồ sơ.');
            const revision=nextRevision(current,expected),json=await transform(current,tx);
            if(typeof json!=='string'||new TextEncoder().encode(json).length>700000)throw Error('Hồ sơ không hợp lệ.');
            tx.set(history(uid,'admin-'+id),snapshotData(current,'before-admin'));
            tx.set(audit(id),{operator,uid,kind,reason,before:current.revision,after:revision,createdAt:stamp()});
            tx.set(target,{json,revision,writeId:id,updatedAt:stamp()});return revision;
          });
        }
        async function setAdminDoc(target,patch,kind,uid,reason){
          if(!reason.trim()||reason.length>300)throw Error('Cần lý do.');const id=crypto.randomUUID();
          return fs.runTransaction(db,async tx=>{const operator=await assertOperator(tx),old=(await tx.get(target)).data()||{};
            const next={...old,...(typeof patch==='function'?patch(old):patch),updatedAt:stamp()};
            tx.set(target,next);tx.set(audit(id),{operator,uid,kind,reason,createdAt:stamp()});});
        }
        const read=async target=>(await fs.getDocFromServer(target)).data()??null;
        const write=async (target,json,expected,writeId=crypto.randomUUID(),account)=>{
          return fs.runTransaction(db,async tx=>{
            const current=(await tx.get(target)).data();
            if(current?.writeId===writeId&&current.json===json)return current.revision;
            const revision=nextRevision(current,expected);
            if(target.parent.id==='mdhProfiles'){
              if(auth.currentUser?.uid!==target.id)throw Error('Chỉ tài khoản được tự lưu. Dùng chức năng Admin V18.');
              const c=(await tx.get(control(target.id))).data(),g=(await tx.get(system)).data();assertPlayable(c,g);
            }
            tx.set(target,{json,revision,writeId,updatedAt:stamp()});
            if(account&&expected===0)tx.set(ref('mdhAccounts',account.uid),{uid:account.uid,createdAt:stamp()});
            return revision;
          });
        };
        // V20: reset only Firebase legacy player profiles. Never touch Auth, roles or secure V33.
        function assertResettable(c){if(c?.v33Enabled===true||c?.v33TransactionsLocked===true)throw Error('Hồ sơ V33 riêng: không thể reset bằng Admin Firebase này.');}
        async function resetProfileV20(uid,expected,reason,requireMaintenance=false){
          safeId(uid);reason=String(reason??'').trim();if(!reason||reason.length>300)throw Error('Cần lý do (1–300 ký tự).');
          if(!Number.isSafeInteger(expected)||expected<1)throw Error('Đọc hồ sơ trước khi reset.');
          const id='admin-'+crypto.randomUUID(),json=encode(freshProfileSeed());
          return fs.runTransaction(db,async tx=>{
            const operator=await assertOperator(tx),target=profile(uid),current=(await tx.get(target)).data(),c=(await tx.get(control(uid))).data()||{},g=(await tx.get(system)).data()||{};
            if(!current)throw Error('Không có hồ sơ '+uid);assertResettable(c);
            if(requireMaintenance&&!g.maintenance)throw Error('Bảo trì đã tắt; dừng reset toàn bộ.');
            const revision=nextRevision(current,expected),sessionEpoch=c.sessionEpoch??0;
            if(!Number.isSafeInteger(sessionEpoch)||sessionEpoch<0||sessionEpoch>=Number.MAX_SAFE_INTEGER)throw Error('Mã phiên không hợp lệ.');
            const old=JSON.parse(current.json);if(!old.profile||typeof old.profile!=='object'||Array.isArray(old.profile)||!old.extras||old.version!==107)throw Error('Hồ sơ không đúng định dạng V107.');
            tx.set(history(uid,'admin-'+id),snapshotData(current,'before-admin'));
            tx.set(control(uid),{...c,sessionEpoch:sessionEpoch+1,updatedAt:stamp()});
            tx.set(audit(id),{operator,uid,kind:'reset-profile-v20',reason,before:current.revision,after:revision,createdAt:stamp()});
            tx.set(target,{json,revision,writeId:id,updatedAt:stamp()});
            return {uid,revision,snapshot:'admin-'+id};
          });
        }
        async function resetPlanV20(){
          const operator=auth.currentUser?.uid;
          if(!operator||!(await read(ref('mdhAdmins',operator)))?.enabled)throw Error('Không có quyền Admin.');
          const rows=[],seen=new Set();let cursor=null;
          do{
            if(auth.currentUser?.uid!==operator)throw Error('Phiên Admin đã đổi.');
            const q=fs.query(fs.collection(db,'mdhAccounts'),fs.orderBy(fs.documentId()),...(cursor?[fs.startAfter(cursor)]:[]),fs.limit(30));
            const docs=(await fs.getDocsFromServer(q)).docs;
            for(const d of docs){
              const uid=safeId(d.id);if(seen.has(uid))throw Error('Trùng UID khi phân trang.');seen.add(uid);
              const [p,c]=await Promise.all([read(profile(uid)),read(control(uid))]);assertResettable(c);
              if(!p||!Number.isSafeInteger(p.revision)||p.revision<1)throw Error('Thiếu hồ sơ hợp lệ của '+uid+'; dừng trước khi reset.');
              const old=JSON.parse(p.json);if(old.version!==107||!old.profile||!old.extras)throw Error('Hồ sơ không hợp lệ: '+uid);
              rows.push({uid,revision:p.revision});
            }
            cursor=docs.length===30?docs.at(-1):null;
          }while(cursor);
          // Reset the operator's own player profile last (its game tab can sign out the shared Auth session).
          rows.sort((a,b)=>Number(a.uid===operator)-Number(b.uid===operator));
          return rows;
        }
        return {
          resetProfileV20,resetPlanV20,
          authReady:()=>auth.authStateReady(),
          currentUser:()=>auth.currentUser,
          watch:listener=>authSdk.onAuthStateChanged(auth,listener),
          signIn:(email,password)=>authSdk.signInWithEmailAndPassword(auth,email,password),
          register:(email,password)=>{
            if(auth.currentUser)throw Error('Đăng xuất trước khi tạo tài khoản mới.');
            return authSdk.createUserWithEmailAndPassword(auth,email,password);
          },
          signOut:()=>authSdk.signOut(auth),
          admin:async uid=>(await read(ref('mdhAdmins',uid)))?.enabled===true,
          hasAccount:async uid=>Boolean(await read(ref('mdhAccounts',uid))),
          readProfile:uid=>read(profile(uid)),
          // V32: separate public PVE projection; never expose private profile JSON.
          publishPveRankV32:async(uid,row,revision)=>{
            safeId(uid);if(auth.currentUser?.uid!==uid)throw Error('Sai UID.');
            const target=ref('mdhV32PveRanks',uid);
            return fs.runTransaction(db,async tx=>{
              const current=(await tx.get(profile(uid))).data(),old=(await tx.get(target)).data();
              if(auth.currentUser?.uid!==uid||current?.revision!==revision)return false;
              if(old&&old.name===row.name&&old.altar===row.altar&&old.tower===row.tower)return true;
              tx.set(target,{uid,name:row.name,altar:row.altar,tower:row.tower,revision,updatedAt:stamp()});return true;
            });
          },
          listPveRanksV32:async(board,cursor=null)=>{
            if(!auth.currentUser||!['altar','tower'].includes(board))throw Error('Bảng hạng không hợp lệ.');
            const q=fs.query(fs.collection(db,'mdhV32PveRanks'),fs.orderBy(board,'desc'),...(cursor?[fs.startAfter(cursor)]:[]),fs.limit(50));
            const docs=(await fs.getDocsFromServer(q)).docs;
            return {rows:docs.map(d=>({uid:d.id,name:d.data().name,score:d.data()[board]})),cursor:docs.length===50?docs.at(-1):null};
          },


          // Daily, per-element scores. The server Rules freeze writes at 04:30 VN.
          publishAltarDayV32:async(uid,day,revision)=>{
            safeId(uid);if(auth.currentUser?.uid!==uid||!/^\d{4}-\d{2}-\d{2}$/.test(day))throw Error('UID/ngày không hợp lệ.');
            const start=Date.parse(day+'T05:00:00+07:00'),cutoff=start+84600000;
            if(Date.now()<start||Date.now()>=cutoff)return false;
            const target=fs.doc(db,'mdhV32AltarDays',day,'scores',uid);
            return fs.runTransaction(db,async tx=>{
              const current=(await tx.get(profile(uid))).data(),old=(await tx.get(target)).data();if(current?.revision!==revision||auth.currentUser?.uid!==uid)return false;
              const p=JSON.parse(current.json).profile,r=p?.mdhAltarDailyV32?.[day];if(!r||!Number.isSafeInteger(r.score)||r.score<10||r.score>400||!Number.isSafeInteger(r.stars)||r.stars<0||r.stars>r.score*3)return false;
              const name=String(p.mdhPlayerNameV22||'Thiếu hiệp').slice(0,64);
              if(old&&(old.score>r.score||old.score===r.score&&old.stars>=r.stars))return true;
              tx.set(target,{uid,name,score:r.score,stars:r.stars,start:fs.Timestamp.fromMillis(start),cutoff:fs.Timestamp.fromMillis(cutoff),updatedAt:stamp()});return true;
            });
          },
          readAltarDayV32:async(day)=>{if(!auth.currentUser||!/^\d{4}-\d{2}-\d{2}$/.test(day))throw Error('Ngày không hợp lệ.');return read(ref('mdhV32AltarFinal',day));},
          listAltarDayV32:async(day)=>{
            if(!auth.currentUser||!/^\d{4}-\d{2}-\d{2}$/.test(day))throw Error('Ngày không hợp lệ.');
            const q=fs.query(fs.collection(db,'mdhV32AltarDays',day,'scores'),fs.orderBy('score','desc'),fs.limit(1001)),docs=(await fs.getDocsFromServer(q)).docs;
            if(docs.length>1000)throw Error('Quá 1000 tài khoản, chưa hỗ trợ chốt.');
            return docs.map(d=>({uid:d.id,...d.data()})).filter(r=>Number.isSafeInteger(r.score)&&r.score>=10&&r.score<=400&&Number.isSafeInteger(r.stars)&&r.stars>=0&&r.stars<=r.score*3).sort((a,b)=>b.score-a.score||b.stars-a.stars||a.updatedAt.toMillis()-b.updatedAt.toMillis()||a.uid.localeCompare(b.uid)).map(({uid,name,score,stars})=>({uid,name,score,stars}));
          },
          settleAltarDayV32:async(day,rows)=>{
            if(!/^\d{4}-\d{2}-\d{2}$/.test(day)||!Array.isArray(rows)||rows.length>1000)throw Error('Ngày hoặc bảng không hợp lệ.');
            const cutoff=Date.parse(day+'T05:00:00+07:00')+84600000,settleDay=new Date(Date.parse(day+'T00:00:00Z')+86400000).toISOString().slice(0,10);
            if(Date.now()<cutoff)throw Error('Chưa đến 04:30 sáng hôm sau.');
            const target=ref('mdhV32AltarFinal',day),legacy=ref('mdhV32DailyPveRanks','altar_'+settleDay);
            return fs.runTransaction(db,async tx=>{const operator=await assertOperator(tx);if((await tx.get(target)).exists())throw Error('Đã chốt.');if((await tx.get(legacy)).exists())throw Error('Kỳ này đã chốt theo bảng cũ; không phát trùng.');tx.set(target,{board:'altar',day:settleDay,runDay:day,cutoff:fs.Timestamp.fromMillis(cutoff),createdAt:stamp(),operator,rows});return rows.length;});
          },

          // V32 manual daily settlement (no background worker). One immutable snapshot per board/day.
          readDailyPveRankV32:async(board,day)=>{
            if(!auth.currentUser||!['altar','tower'].includes(board)||!/^\d{4}-\d{2}-\d{2}$/.test(day))throw Error('Kỳ xếp hạng không hợp lệ.');
            return read(ref('mdhV32DailyPveRanks',board+'_'+day));
          },
          settleDailyPveRankV32:async(board,day,cutoff)=>{
            if(board==='altar')throw Error('Dùng bảng Thần Đàn theo ngày/hệ mới.');
            if(!['altar','tower'].includes(board)||!/^\d{4}-\d{2}-\d{2}$/.test(day)||cutoff!==Date.parse(day+'T04:30:00+07:00')||Date.now()<cutoff||Date.now()>=cutoff+86400000)throw Error('Không đúng kỳ 04:30.');
            const operator=auth.currentUser?.uid;if(!operator||!(await read(ref('mdhAdmins',operator)))?.enabled)throw Error('Không có quyền Admin.');
            const target=ref('mdhV32DailyPveRanks',board+'_'+day);let cursor=null,rows=[];
            do{const q=fs.query(fs.collection(db,'mdhV32PveRanks'),fs.orderBy(board,'desc'),...(cursor?[fs.startAfter(cursor)]:[]),fs.limit(50));const docs=(await fs.getDocsFromServer(q)).docs;for(const d of docs){const x=d.data(),score=x[board];if(!Number.isSafeInteger(score)||score<0||score>(board==='altar'?400:10000)||typeof x.name!=='string'||x.name.length>64)throw Error('Dữ liệu hạng không hợp lệ.');if(score>0)rows.push({uid:d.id,name:x.name,score});}if(rows.length>1000)throw Error('Quá 1000 người; cần thiết kế phân trang lưu bảng.');cursor=docs.length===50?docs.at(-1):null;}while(cursor);
            rows.sort((a,b)=>b.score-a.score||a.uid.localeCompare(b.uid));if(new Set(rows.map(x=>x.uid)).size!==rows.length)throw Error('Bảng thay đổi khi đang tải. Hãy thử lại.');
            return fs.runTransaction(db,async tx=>{const op=await assertOperator(tx);if(op!==operator)throw Error('Phiên Admin đã đổi.');if((await tx.get(target)).exists())throw Error('Kỳ này đã chốt.');tx.set(target,{board,day,cutoff:fs.Timestamp.fromMillis(cutoff),createdAt:stamp(),operator,rows});return rows.length;});
          },
          issueDailyRankCodesV32:async(board,day)=>{
            if(!['altar','tower'].includes(board)||!/^\d{4}-\d{2}-\d{2}$/.test(day))throw Error('Kỳ không hợp lệ.');
            const runDay=new Date(Date.parse(day+'T00:00:00Z')-86400000).toISOString().slice(0,10);const snapshot=board==='altar'?(await read(ref('mdhV32AltarFinal',runDay))||await read(ref('mdhV32DailyPveRanks',board+'_'+day))):await read(ref('mdhV32DailyPveRanks',board+'_'+day));if(!snapshot||snapshot.board!==board||snapshot.day!==day||!Array.isArray(snapshot.rows))throw Error('Chưa có bảng đã chốt.');
            const start=snapshot.createdAt.toMillis(),end=start+30*86400000;if(end<=Date.now())throw Error('Kỳ đã hết hạn phát mã.');let count=0;
            for(const [i,r] of snapshot.rows.slice(0,20).entries()){
              const id=safeCode('rank-'+board+'-'+day+'-'+String(i+1).padStart(2,'0')),target=codeRef(id),amount=Math.max(1,5-i),uid=safeId(r.uid),log='rank-'+crypto.randomUUID();
              await fs.runTransaction(db,async tx=>{const operator=await assertOperator(tx),existing=(await tx.get(target)).data();if(existing){if(existing.uid!==uid||existing.limit!==1||existing.items?.length!==1||existing.items[0].id!==5004||existing.items[0].amount!==amount)throw Error('Xung đột Giftcode '+id);return;}
                tx.set(target,{uid,start:fs.Timestamp.fromMillis(start),end:fs.Timestamp.fromMillis(end),limit:1,items:[{id:5004,amount}],used:0,enabled:true,createdAt:stamp()});tx.set(audit(log),{operator,uid,kind:'create-code',reason:'Thưởng xếp hạng '+board+' '+day+' hạng '+(i+1),code:id,createdAt:stamp()});});count++;
            }return count;
          },

          writeProfile:(uid,json,revision,writeId,register=false)=>
            write(profile(uid),json,revision,writeId,register?{uid}:undefined),
          readControl:uid=>read(control(safeId(uid))), readSystem:()=>read(system),
          watchControl:(uid,next,fail)=>fs.onSnapshot(control(safeId(uid)),d=>next(d.data()||{}),fail),
          watchSystem:(next,fail)=>fs.onSnapshot(system,d=>next(d.data()||{}),fail),
          history:async uid=>(await fs.getDocsFromServer(fs.query(fs.collection(db,'mdhV18History',safeId(uid),'snapshots'),fs.orderBy('createdAt','desc'),fs.limit(400)))).docs.map(d=>({id:d.id,...d.data()})),
          checkpoint:async uid=>fs.runTransaction(db,async tx=>{
            if(auth.currentUser?.uid!==uid)throw Error('Sai UID.');
            const current=(await tx.get(profile(uid))).data(),c=(await tx.get(control(uid))).data(),g=(await tx.get(system)).data();assertPlayable(c,g);
            const target=history(uid,bucket()),existing=await tx.get(target);
            if(current&&!existing.exists())tx.set(target,snapshotData(current,'periodic'));
          }),
          restore:(uid,expected,id,reason)=>mutateAdmin(uid,expected,'restore',reason,async(current,tx)=>{
            const snap=(await tx.get(history(uid,safeId(id)))).data();if(!snap)throw Error('Không tìm thấy bản sao.');
            if(!snap.createdAt||Date.now()-snap.createdAt.toMillis()>7*86400000)throw Error('Bản sao quá 7 ngày.');
            const next=JSON.parse(snap.json);if(next.version!==107||!next.profile||!next.extras)throw Error('Bản sao không hợp lệ.');
            // Do not reset already claimed private mail or offline reward counters.
            const live=JSON.parse(current.json);next.profile.adminOffline=live.profile.adminOffline||next.profile.adminOffline||{};if(live.profile.adminDelivery!==undefined)next.profile.adminDelivery=live.profile.adminDelivery;next.profile.adminMailClaims=[...new Set([...(next.profile.adminMailClaims||[]),...(live.profile.adminMailClaims||[])])];
            if(next.profile.adminMailClaims.length>200)throw Error('Lịch sử thư vượt giới hạn; cần đối chiếu thủ công.');
            return encode(next);
          }),
          purgeHistory:async uid=>{safeId(uid);const query=fs.query(fs.collection(db,'mdhV18History',uid,'snapshots'),fs.where('createdAt','<',fs.Timestamp.fromMillis(Date.now()-7*86400000)),fs.limit(100));const rows=(await fs.getDocsFromServer(query)).docs;for(const row of rows)await fs.deleteDoc(row.ref);return rows.length;},
          reclaim:(uid,expected,id,amount,reason)=>mutateAdmin(uid,expected,'reclaim-item',reason,async current=>reclaimItem(current.json,id,amount)),
          setControl:(uid,patch,reason)=>setAdminDoc(control(safeId(uid)),patch,'account-control',uid,reason),
          logoutUser:(uid,reason)=>setAdminDoc(control(safeId(uid)),old=>({sessionEpoch:(old.sessionEpoch||0)+1}),'logout',uid,reason),
          setSystem:(patch,reason)=>setAdminDoc(system,patch,'system','global',reason),
          audit:async()=>(await fs.getDocsFromServer(fs.query(fs.collection(db,'mdhV18Audit'),fs.orderBy('createdAt','desc'),fs.limit(100)))).docs.map(d=>({id:d.id,...d.data()})),
          createCode:async(id,options,reason)=>{
            id=safeCode(id);const target=codeRef(id),log=crypto.randomUUID();
            return fs.runTransaction(db,async tx=>{const operator=await assertOperator(tx);if((await tx.get(target)).exists())throw Error('Code đã tồn tại; không tái sử dụng mã.');
              const {uid,start,end,limit,items}=options;
              if(!Number.isInteger(limit)||limit<1||limit>100000||!Number.isFinite(start)||!Number.isFinite(end)||end<=start||end<=Date.now()||!reason.trim()||reason.length>300)throw Error('Điều kiện code không hợp lệ.');
              if(uid)safeId(uid);
              if(!Array.isArray(items)||!items.length||items.length>20||new Set(items.map(x=>x.id)).size!==items.length||items.some(x=>!Number.isSafeInteger(x.id)||x.id<1||!Number.isSafeInteger(x.amount)||x.amount<1||x.amount>itemLimit))throw Error('Vật phẩm code không hợp lệ.');
              tx.set(target,{uid:uid||'',start:fs.Timestamp.fromMillis(start),end:fs.Timestamp.fromMillis(end),limit,items,used:0,enabled:true,createdAt:stamp()});
              tx.set(audit(log),{operator,uid:uid||'global',kind:'create-code',reason,code:id,createdAt:stamp()});});
          },
          disableCode:(id,reason)=>setAdminDoc(codeRef(safeCode(id)),old=>{if(!old.items)throw Error('Không có code.');return {enabled:false};},'disable-code',id,reason),
          codes:async()=>(await fs.getDocsFromServer(fs.query(fs.collection(db,'mdhV18Codes'),fs.orderBy('createdAt','desc'),fs.limit(100)))).docs.map(d=>({id:d.id,...d.data()})),
          claims:async id=>(await fs.getDocsFromServer(fs.query(fs.collection(db,'mdhV18Codes',safeCode(id),'claims'),fs.orderBy('createdAt','desc'),fs.limit(100)))).docs.map(d=>({uid:d.id,...d.data()})),
          redeem:async(uid,id,expected,transform)=>{
            id=safeCode(id);safeId(uid);if(auth.currentUser?.uid!==uid)throw Error('Sai UID.');
            const target=profile(uid),code=codeRef(id),claim=claimRef(id,uid),writeId=crypto.randomUUID();
            return fs.runTransaction(db,async tx=>{
              const current=(await tx.get(target)).data(),gift=(await tx.get(code)).data(),used=await tx.get(claim),c=(await tx.get(control(uid))).data(),g=(await tx.get(system)).data();
              assertPlayable(c,g);if(!current)throw Error('Không có hồ sơ.');
              if(used.exists())throw Error('Đã nhận code này.');
              if(!gift?.enabled||gift.uid&&gift.uid!==uid||gift.used>=gift.limit||Date.now()<gift.start.toMillis()||Date.now()>=gift.end.toMillis())throw Error('Code không hợp lệ, hết hạn hoặc hết lượt.');
              const revision=nextRevision(current,expected),json=transform(current.json,gift.items);
              tx.update(code,{used:gift.used+1});tx.set(claim,{createdAt:stamp(),revision,writeId,items:gift.items});
              tx.set(target,{json,revision,writeId,updatedAt:stamp()});return {json,revision,items:gift.items};
            });
          },
          readConfig:()=>read(state),
          writeConfig:(json,revision)=>write(state,json,revision),
          accounts:async()=> (await fs.getDocsFromServer(fs.query(fs.collection(db,'mdhAccounts'),
            fs.orderBy('createdAt','desc'),fs.limit(30)))).docs.map(doc=>doc.id)
        };
      }).catch(error=>{connecting=null;throw error;});
    return connecting;
  }

  function grantItem(snapshot,catalog,id,amount){
    if([22686,22691,22696,22701,22716,23046,23061,23066,23071,23091,22901].includes(Number(id)))throw Error('Võ hiệp đang đóng băng.');
    const item=Object.hasOwn(catalog,id)?catalog[id]:null;
    if(!item||![1,2,4,5,6,7,8,9,10,11,12,13,15,16,17].includes(item[1])||
       (item[1]===6&&![1,11,21,61,81].includes(id)))throw Error('Vật phẩm chưa hỗ trợ cấp vào túi.');
    if(!Number.isSafeInteger(amount)||amount<1||amount>itemLimit)throw Error('Số lượng cấp không hợp lệ.');
    const bundle=JSON.parse(snapshot);
    const bag=bundle?.profile?.bag;
    if(bundle?.version!==107||!bag||typeof bag!=='object'||Array.isArray(bag))throw Error('Bản hồ sơ không hợp lệ.');
    const current=bag[id]??0;
    const next=current+amount;
    if(!Number.isSafeInteger(current)||current<0||!Number.isSafeInteger(next))throw Error('Vượt giới hạn số lượng.');
    bag[id]=next;
    return encode(bundle);
  }

  function reclaimItem(snapshot,id,amount){
    if(!Number.isSafeInteger(id)||id<1||!Number.isSafeInteger(amount)||amount<1)throw Error('Mã/số lượng không hợp lệ.');
    const bundle=JSON.parse(snapshot),bag=bundle?.profile?.bag;
    if(bundle?.version!==107||!bag||!Number.isSafeInteger(bag[id])||bag[id]<amount)throw Error('Không đủ vật phẩm trong túi; không trừ âm.');
    bag[id]-=amount;if(!bag[id])delete bag[id];return encode(bundle);
  }

  function loginForm(host,signIn,buttonText='Đăng nhập',register){
    const form=document.createElement('form');
    form.className='firebase-login';
    const email=document.createElement('input'),pass=document.createElement('input'),button=document.createElement('button');
    email.type='email';email.autocomplete='username';email.required=true;email.setAttribute('aria-label','Email');email.placeholder='Email';
    pass.type='password';pass.autocomplete='current-password';pass.required=true;pass.setAttribute('aria-label','Mật khẩu');pass.placeholder='Mật khẩu';
    button.type='submit';button.textContent=buttonText;
    form.append(email,pass,button);
    if(register){
      const create=document.createElement('button');
      create.type='submit';create.textContent='Đăng ký người chơi';
      create.dataset.register='true';
      form.append(create);
    }
    host.append(form);
    form.onsubmit=async event=>{
      event.preventDefault();
      const password=pass.value;
      pass.value='';
      const controls=[...form.querySelectorAll('button')];
      controls.forEach(control=>{control.disabled=true;});
      try{
        const submit=event.submitter?.dataset.register==='true'?register:signIn;
        await submit(email.value.trim(),password);
      }finally{controls.forEach(control=>{control.disabled=false;});}
    };
    return form;
  }

  return {configured,connect,encode,nextRevision,grantItem,reclaimItem,interval,loginForm,freshProfileSeed};
})();
