'use strict';

const gameCloud = (() => {
  const linkKey='mdh.firebase.profile-link.v1';
  const backupKey='mdh.firebase.profile-before-restore.v1';
  let api,opening,user,busy=false,pending=null,blocked=false,ready=false,startGeneration=0;
  let screen=null,loginForm=null,configRevision=null,lastRefresh=0,suspension=null,reconnecting=false;
  let message='Đang kết nối…';
  let retryAt=0, failures=0;
  let controls=[], watchedUid=null, epoch=null, lastCheckpoint=-1, systemState={}, accountState={}, watchingGeneration=0;
  function stopControlWatch(){watchingGeneration++;controls.forEach(fn=>fn());controls=[];watchedUid=null;epoch=null;lastCheckpoint=-1;}
  function controlReason(){return accountState.locked?'Tài khoản bị khóa.':accountState.transactionsLocked?'Giao dịch đang bị khóa; game tạm dừng.':systemState.maintenance?'Game đang bảo trì.':'';}
  async function checkControls(uid){
    const [c,g]=await Promise.all([api.readControl(uid),api.readSystem()]);
    if(user?.uid!==uid)throw Error('Phiên đăng nhập đã đổi.');
    accountState=c||{};systemState=g||{};
    if(epoch!==null&&epoch!==(accountState.sessionEpoch||0)){await api.signOut();throw Error('Admin đã yêu cầu đăng xuất.');}
    epoch=accountState.sessionEpoch||0;
    if(watchedUid!==uid){
      stopControlWatch();epoch=accountState.sessionEpoch||0;watchedUid=uid;
      const token=watchingGeneration;
      const update=()=>{
        if(token!==watchingGeneration||user?.uid!==uid)return;
        if(epoch!==(accountState.sessionEpoch||0)){hold();api.signOut().catch(e=>setStatus(e.message));return;}
        const why=controlReason();if(why){hold();setStatus(why);}
      };
      const fail=e=>{if(token===watchingGeneration&&user?.uid===uid){hold();setStatus('Không kiểm tra được quyền: '+e.message);}};
      controls=[api.watchControl(uid,c=>{if(token===watchingGeneration){accountState=c;update();}},fail),api.watchSystem(g=>{if(token===watchingGeneration){systemState=g;update();}},fail)];
    }
    if(controlReason())throw Error(controlReason());
    if(g?.notice&&typeof g.notice==='string'&&g.notice!==sessionStorage.getItem('mdh-v18-notice')){
      sessionStorage.setItem('mdh-v18-notice',g.notice);alert(g.notice);
    }
  }
  const local=()=>localStorage.getItem(storageKey55);
  const setStatus=text=>{message=text;document.dispatchEvent(new Event('mdh-firebase-status'));};
  const key=uid=>MDH_FIREBASE_CONFIG.projectId+':'+uid;
  const link=()=>JSON.parse(localStorage.getItem(linkKey)||'null');
  const remember=(account,revision,hash,coreHash)=>localStorage.setItem(linkKey,JSON.stringify({account,revision,hash,coreHash}));
  async function hash(json){
    if(json===null)return null;
    const bytes=await crypto.subtle.digest('SHA-256',new TextEncoder().encode(json));
    return [...new Uint8Array(bytes)].map(byte=>byte.toString(16).padStart(2,'0')).join('');
  }

  async function open(){
    if(!opening)opening=(async()=>{
      api=await MdhFirebase.connect();
      await api.authReady();
      user=api.currentUser();
      api.watch(next=>{
        if(next?.uid===user?.uid)return;
        if(fight53)exitCampaignBattle53();
        suspension=null;
        reconnecting=false;
        stopControlWatch();
        user=next;
        pending=null;blocked=false;retryAt=0;failures=0;
        configRevision=null;lastRefresh=0;
        if(screen)loadAccount();
      });
      return api;
    })().catch(error=>{opening=null;api=null;throw error;});
    return opening;
  }

  function hold(){
    ready=false;
    profileWriteBlocked55=true;
    document.documentElement.classList.add('mdh-loading-profile');
    for(const node of [pane,$('battle'),header16,dock10])node.inert=true;
    if(screen)screen.hidden=false;
    if(modal16.open)modal16.close();
    if(fight53)paused=true;
  }

  function enter(profile,resume=false){
    if(profile)applyBundle55(profile);
    profileBaseline55=local();
    ready=true;
    profileWriteBlocked55=false;
    if(user?.uid)void globalThis.mdhV32PublishPveRanks?.(user.uid);
    if(screen)screen.hidden=true;
    document.documentElement.classList.remove('mdh-loading-profile');
    for(const node of [pane,$('battle'),header16,dock10])node.inert=false;
    if(resume&&suspension){
      if(suspension.inBattle)paused=suspension.paused;
      suspension=null;
      reconnecting=false;
      return;
    }
    if(suspension?.inBattle&&fight53)exitCampaignBattle53();
    suspension=null;
    reconnecting=false;
    openPage('home');
  }

  function verified(raw){
    const source=JSON.parse(raw);
    const emptyExtras={growth:{},plans:{},bookmarks:{},motion:true};
    const value=normalize55(source?.extras===undefined?{...source,extras:emptyExtras}:source);
    const oldProfile=source.profile??source;
    for(const name of Object.keys(oldProfile)){
      if(!Object.hasOwn(value.profile,name)&&name!=='version'&&name!=='extras')
        throw Error('Hồ sơ có trường chưa hỗ trợ: '+name+'. Dữ liệu gốc được giữ để chuyển đổi.');
    }
    if(source.extras&&Object.keys(source.extras).some(name=>!Object.hasOwn(value.extras,name)))
      throw Error('Hồ sơ có dữ liệu bổ sung chưa hỗ trợ.');
    return value;
  }

  function pauseForConnection(){
    if(ready&&user){
      suspension={uid:user.uid,inBattle:Boolean(fight53),paused};
      if(suspension.inBattle)paused=true;
    }
    reconnecting=true;
    hold();
    setStatus('Mất kết nối. Game sẽ tiếp tục sau khi kết nối lại Firebase.');
  }

  function storeRemote(raw,remote,next,digest,coreHash,uid){
    if(raw&&raw!==MdhFirebase.encode(next))localStorage.setItem(backupKey,raw);
    const oldMeta=localStorage.getItem(linkKey);
    try{
      writeBundle55(next,true);
      remember(key(uid),remote.revision,digest,coreHash);
    }catch(error){
      if(raw===null)localStorage.removeItem(storageKey55);
      else localStorage.setItem(storageKey55,raw);
      profileBaseline55=raw;
      if(oldMeta===null)localStorage.removeItem(linkKey);
      else localStorage.setItem(linkKey,oldMeta);
      throw error;
    }
  }

  async function loadAccount(background=false){
    const generation=++startGeneration;
    if(!background){
      hold();
      setStatus('Đang khôi phục đăng nhập và tải hồ sơ…');
    }
    try{
      const before=local(), cachedLink=link();
      const firebase=usesCloudProfile55();
      if(!firebase){
        setStatus(location.protocol==='file:'?
          'Bấm đúp Mo-Game.cmd trong thư mục GAME-FULL để mở game và đăng nhập.':
          'Chưa có cấu hình Firebase để mở game online.');
        return;
      }
      if(!navigator.onLine){pauseForConnection();return;}
      await open();
      if(generation!==startGeneration)return;
      if(loginForm)loginForm.hidden=Boolean(user);
      if(!user){
        reconnecting=false;
        setStatus('Đăng nhập để vào game.');
        return;
      }
      const uid=user.uid,owned=key(uid);
      await checkControls(uid);
      if(!background)syncConfig(uid).catch(()=>{});
      const remote=await api.readProfile(uid);
      if(generation!==startGeneration||user?.uid!==uid)return;
      if(background&&(fight53||modal16.open||document.hidden))return;
      if(before!==local()||JSON.stringify(cachedLink)!==JSON.stringify(link()))
        throw Error('Một cửa sổ khác vừa thay đổi hồ sơ. Tải lại trang để tiếp tục.');
      if(!background&&suspension?.uid===uid&&cachedLink?.account===owned&&pending&&
        remote?.writeId===pending.id&&remote.json===pending.raw){
        remember(owned,remote.revision,pending.digest,pending.coreHash);
        pending=null;blocked=false;retryAt=0;failures=0;
        enter(undefined,true);
        setStatus('Đã kết nối lại Firebase.');
        return;
      }
      lastRefresh=Date.now();
      if(background&&remote?.revision===cachedLink?.revision)return;
      if(!remote){
        if(background)return;
        if(cachedLink?.account===owned&&cachedLink.revision>0)
          throw Error('Firebase chưa trả về hồ sơ đã liên kết. Bản cục bộ được giữ.');
        if(cachedLink?.account===owned&&cachedLink.revision===0&&before){
          await createProfile(uid,before,verified(before));
          return;
        }
        if(await api.hasAccount(uid))throw Error('UID đã có tài khoản nhưng Firebase chưa trả hồ sơ. Giữ nguyên dữ liệu để khôi phục.');
        if(generation!==startGeneration||user?.uid!==uid)return;
        await createProfile(uid,before);
        return;
      }
      const next=verified(remote.json);
      const digest=await hash(MdhFirebase.encode(next));
      const coreHash=await hash(MdhDelivery.core(remote.json));
      const sameAccount=cachedLink?.account===owned;
      if(sameAccount&&remote.revision<cachedLink.revision)
        throw Error('Phiên bản Firebase thấp hơn bản đã liên kết. Bản cục bộ được giữ để đối chiếu.');
      const hasLocalChanges=sameAccount&&before!==null&&await hash(before)!==cachedLink.hash;
      if(generation!==startGeneration||user?.uid!==uid)return;
      if(background&&(fight53||modal16.open||document.hidden))return;
      if(before!==local()||JSON.stringify(cachedLink)!==JSON.stringify(link()))
        throw Error('Một cửa sổ khác vừa thay đổi hồ sơ. Tải lại trang để tiếp tục.');
      if(!background&&suspension?.uid===uid&&sameAccount&&cachedLink.revision===remote.revision){
        enter(undefined,true);
        setStatus('Đã kết nối lại Firebase.');
        return;
      }
      if(hasLocalChanges&&cachedLink.revision===remote.revision){
        enter(verified(before));
        setStatus('Đã khôi phục bản cục bộ mới hơn. Chờ lần tự lưu tiếp theo.');
        return;
      }
      if(hasLocalChanges&&remote.writeId?.startsWith('admin-')){
        storeRemote(before,remote,next,digest,coreHash,uid);
        pending=null;blocked=false;retryAt=0;failures=0;
        if(background)applyBundle55(next);else enter(next);
        setStatus('Đã tải thay đổi Admin. Bản cũ được sao lưu cục bộ.');return;
      }
      if(hasLocalChanges){
        if(coreHash!==cachedLink.coreHash)
          throw Error('Cả Firebase và bản cục bộ đều đã đổi. Hai bản được giữ để đối chiếu.');
        if(await mergeDelivery(uid,cachedLink,remote)){
          if(!background)enter(verified(local()),suspension?.uid===uid);
          return;
        }
      }
      storeRemote(before,remote,next,digest,coreHash,uid);
      blocked=false;retryAt=0;failures=0;
      if(background)applyBundle55(next);
      else enter(next);
      setStatus('Đã khôi phục hồ sơ Firebase r'+remote.revision+'.');
    }catch(error){
      if(generation!==startGeneration)return;
      if(!navigator.onLine||['unavailable','deadline-exceeded','auth/network-request-failed'].includes(error.code)){
        pauseForConnection();
        return;
      }
      reconnecting=false;
      if(background&&['permission-denied','unauthenticated'].includes(error.code))hold();
      if(background&&/Cả Firebase và bản cục bộ/.test(error.message))blocked=true;
      setStatus(error.message);
    }
  }

  async function exclusive(operation){
    if(busy)throw Error('Đang xử lý yêu cầu Firebase khác.');
    busy=true;
    try{return await operation();}finally{busy=false;}
  }

  function account(){
    if(!user)throw Error('Đăng nhập Firebase trước.');
    return user.uid;
  }

  async function createProfile(uid,before,existing){
    return exclusive(async()=>{
      if(account()!==uid||before!==local())throw Error('Phiên đăng nhập hoặc hồ sơ đã đổi.');
      const next=existing??normalize55(MdhFirebase.freshProfileSeed());
      const json=MdhFirebase.encode(next);
      if(before)localStorage.setItem(backupKey,before);
      const revision=await api.writeProfile(uid,json,0,crypto.randomUUID(),true);
      const digest=await hash(json),coreHash=await hash(MdhDelivery.core(json));
      if(account()!==uid||before!==local())throw Error('Đã tạo hồ sơ Firebase. Tải lại trang để tiếp tục.');
      storeRemote(before,{revision,json},next,digest,coreHash,uid);
      blocked=false;retryAt=0;failures=0;
      enter(next);
      setStatus('Đã tạo hồ sơ Firebase r'+revision+'.');
    });
  }

  async function syncConfig(uid){
    const remote=await api.readConfig();
    if(user?.uid!==uid||!remote||remote.revision===configRevision)return;
    const config=OfflineConfig.parse(remote.json,DB.item_base);
    OfflineConfig.store(config,DB.item_base);
    reloadOfflineConfig();
    configRevision=remote.revision;
    if(ready&&page==='summon'&&!modal16.open)openPage('summon');
  }

  // Only merge revisions whose gameplay data still matches a known baseline.
  async function mergeDelivery(uid,beforeLink,loaded){
    const owned=key(uid),before=local();
    if(!before||beforeLink?.account!==owned)throw Error('Liên kết hồ sơ UID trước khi tải thư và VIP.');
    const remote=loaded??await api.readProfile(uid);
    if(!remote)throw Error('Chưa có hồ sơ Firebase.');
    if(remote.revision===beforeLink.revision)return false;
    const cloudCore=await hash(MdhDelivery.core(remote.json));
    const localCore=await hash(MdhDelivery.core(before));
    if(cloudCore!==beforeLink.coreHash&&cloudCore!==localCore)
      throw Error('Hồ sơ chơi trên Firebase đã đổi. Cần đối chiếu bản sao lưu và bản Firebase.');
    const current=JSON.parse(remote.json).profile.adminDelivery;
    const next=current===undefined?undefined:MdhDelivery.validate(current,DB.item_base);
    const remoteHash=await hash(remote.json);
    if(account()!==uid||local()!==before||link()?.revision!==beforeLink.revision)
      throw Error('Hồ sơ vừa đổi trong lúc tải thư. Thử lại.');
    const merged=verified(before);
    if(next===undefined)delete merged.profile.adminDelivery;
    else merged.profile.adminDelivery=next;
    writeBundle55(merged,true);
    if(ready)applyBundle55(merged);
    remember(owned,remote.revision,remoteHash,cloudCore);
    pending=null;blocked=false;retryAt=0;failures=0;
    setStatus('Đã đồng bộ thư từ Firebase r'+remote.revision+'.');
    return true;
  }

  async function flush(){
    if(!ready||!user||busy||blocked||!navigator.onLine||Date.now()<retryAt)return;
    try{
      await exclusive(async()=>{
        const uid=user.uid, owned=key(uid), savedLink=link();
        if(savedLink?.account!==owned)return;
        const raw=local();
        if(!raw)return;
        const digest=await hash(raw);
        if(digest===savedLink.hash&&!pending)return;
        if(!ready||user?.uid!==uid||link()?.revision!==savedLink.revision)return;
        // Validate and bound the snapshot before sending the exact saved bytes.
        MdhFirebase.encode(verified(raw));
        if(new TextEncoder().encode(raw).length>700000)throw Error('Hồ sơ Firebase vượt 700 KB.');
        if(!pending){
          const coreHash=await hash(MdhDelivery.core(raw));
          if(!ready||user?.uid!==uid||link()?.revision!==savedLink.revision)return;
          pending={raw,digest,id:crypto.randomUUID(),coreHash};
        }
        const job=pending;
        let revision;
        try{
          revision=await api.writeProfile(uid,job.raw,savedLink.revision,job.id,savedLink.revision===0);
        }catch(error){
          if(user?.uid===uid&&/đã đổi/.test(error.message)){
            const remote=await api.readProfile(uid);
            if(remote?.writeId?.startsWith('admin-')){pending=null;hold();await loadAccount();return;}
            if(await mergeDelivery(uid,savedLink,remote))return;
          }
          throw error;
        }
        if(user?.uid!==uid||link()?.account!==owned||link()?.revision!==savedLink.revision)return;
        remember(owned,revision,job.digest,job.coreHash);
        pending=null;failures=0;retryAt=0;
        setStatus('Đã lưu Firebase r'+revision+'.');
        void globalThis.mdhV32PublishPveRanks?.(uid,job.raw,revision);
      });
    }catch(error){
      if(!navigator.onLine||['unavailable','deadline-exceeded','auth/network-request-failed'].includes(error.code)){
        pauseForConnection();
        return;
      }
      if(['permission-denied','unauthenticated'].includes(error.code))hold();
      blocked=/đã đổi|vượt|permission-denied/.test(error.message)||error.code==='permission-denied';
      retryAt=Date.now()+Math.min(300000,MdhFirebase.interval*2**Math.min(++failures,5));
      setStatus((blocked?'Tạm dừng đồng bộ. ':'Giữ bản cục bộ. ')+error.message);
    }
  }

  async function refreshInBackground(){
    if(!ready||!user||pending||busy||!navigator.onLine||document.hidden||fight53||modal16.open)return;
    if(Date.now()-lastRefresh<120000)return;
    lastRefresh=Date.now();
    const uid=user.uid;
    await exclusive(async()=>{
      await Promise.allSettled([loadAccount(true),syncConfig(uid)]);
    });
  }

  function start(){
    screen=el('section',null,document.body);
    screen.className='mdh-profile-gate';
    const panel=el('div',null,screen);
    panel.className='mdh-account-panel';
    const title=el('h1','Mộng Đại Hiệp',panel);
    title.id='mdh-account-title';
    screen.setAttribute('aria-labelledby',title.id);
    const status=el('p',message,panel);status.setAttribute('role','status');
    document.addEventListener('mdh-firebase-status',()=>{status.textContent=message;});
    const run=action=>async(...args)=>{try{await action(...args);}catch(error){setStatus(error.message);}};
    const firebase=usesCloudProfile55();
    if(firebase){
      loginForm=MdhFirebase.loginForm(panel,run(async(email,password)=>(await open()).signIn(email,password)),
        'Đăng nhập',run(async(email,password)=>(await open()).register(email,password)));
      btn('Tải lại hồ sơ',run(()=>loadAccount()),panel);
      const logout=btn('Đăng xuất',run(async()=>(await open()).signOut()),panel);
      const updateLogout=()=>{logout.hidden=!user;};
      document.addEventListener('mdh-firebase-status',updateLogout);
      updateLogout();
    }
    if(location.protocol==='file:')
      el('a','Mở Mộng Đại Hiệp online',panel).href='http://127.0.0.1:8080/game-offline-dev.html';
    return loadAccount();
  }

  // V9: do not overlap periodic sync cycles; manual flush and auth logic remain unchanged.
  let periodicSyncInFlightV9=false;
  setInterval(async()=>{
    if(periodicSyncInFlightV9)return;
    periodicSyncInFlightV9=true;
    try{
      if(reconnecting&&navigator.onLine&&!busy){await loadAccount();return;}
      await flush();
      await refreshInBackground();
      const nowBucket=Math.floor(Date.now()/1800000);
      if(ready&&user&&!busy&&!pending&&!blocked&&navigator.onLine&&lastCheckpoint!==nowBucket){
        try{await exclusive(()=>api.checkpoint(user.uid));lastCheckpoint=nowBucket;}catch(e){setStatus('Chưa tạo bản sao: '+e.message);}
      }
    }finally{periodicSyncInFlightV9=false;}
  },MdhFirebase.interval);
  window.addEventListener('offline',()=>{
    if(!screen||!usesCloudProfile55())return;
    startGeneration++;
    pauseForConnection();
  });
  window.addEventListener('online',()=>{
    if(!ready){if(screen&&!busy)loadAccount();return;}
    lastRefresh=0;
    refreshInBackground();
  });
  async function signOut(){
    const uid=account();
    await flush();
    return exclusive(async()=>{
      if(uid!==account())throw Error('Phiên đăng nhập đã đổi.');
      const raw=local(),meta=link();
      if(user&&raw&&(!meta||meta.account!==key(uid)||pending||await hash(raw)!==meta.hash))throw Error('Tiến trình chưa đồng bộ xong. Hãy thử đăng xuất lại khi Firebase đã lưu.');
      await (await open()).signOut();
    });
  }

  async function redeemGift(code){
    if(!ready||!user||blocked||!navigator.onLine)throw Error('Đăng nhập và đồng bộ Firebase trước.');
    await flush();
    return exclusive(async()=>{
      const uid=account(),before=local(),meta=link();
      if(!ready||pending||blocked||meta?.account!==key(uid)||await hash(before)!==meta.hash)throw Error('Chưa lưu xong tiến trình. Thử lại sau.');
      hold();
      try{
        const remote=await api.redeem(uid,code,meta.revision,(raw,items)=>{
          const next=verified(raw);for(const {id,amount} of items){if(mdhFrozenPieceR4(id)||!DB.item_base[id]||!Number.isSafeInteger(amount)||amount<1)throw Error('Vật phẩm chưa hỗ trợ hoặc võ hiệp đang đóng băng.');}
          next.profile.bag=offlineRewardBag(next.profile.bag,items);
          return MdhFirebase.encode(verified(MdhFirebase.encode(next)));
        });
        const next=verified(remote.json),digest=await hash(MdhFirebase.encode(next)),coreHash=await hash(MdhDelivery.core(remote.json));
        if(account()!==uid)throw Error('Phiên đăng nhập đổi.');
        storeRemote(before,remote,next,digest,coreHash,uid);enter(next);return remote.items;
      }catch(e){await loadAccount();throw e;}
    });
  }
  return {start,open,flush,redeemGift,validateSnapshot:verified,uid:()=>user?.uid,signOut,
    message:()=>message,report:setStatus};
})();

async function mdhV33ServerStatus(target){
  const endpoint='https://game-full-server.loitn1811tv.workers.dev';
  const ctrl=new AbortController(),timer=setTimeout(()=>ctrl.abort(),8000);
  const request=(path,token)=>fetch(endpoint+path,{method:'GET',cache:'no-store',credentials:'omit',redirect:'error',signal:ctrl.signal,...(token?{headers:{Authorization:'Bearer '+token}}:{})});
  try{
    const res=await request('/health');
    if(!res.ok)throw Error('HEALTH');
    const h=await res.json();if(h.ok!==true)throw Error('HEALTH');
    target.textContent='Cloudflare: đã kết nối. Game vẫn dùng Firebase hiện tại; giao dịch V33 chưa chuyển sang server mới.';
    const uid=gameCloud.uid();if(!uid)return;
    const api=await MdhFirebase.connect();const user=api.currentUser();
    if(!user||user.uid!==uid)return;
    const token=await user.getIdToken();
    if(api.currentUser()!==user||gameCloud.uid()!==uid)return;
    const wallet=await request('/v1/wallet',token);
    if(api.currentUser()!==user||gameCloud.uid()!==uid)return;
    if(wallet.ok)target.textContent='Cloudflare: kết nối và xác thực tài khoản thành công. Game vẫn dùng Firebase hiện tại; chưa chuyển giao dịch V33.';
    else target.textContent='Cloudflare: kết nối thành công, chưa xác thực được kho V33. Không ảnh hưởng game hiện tại.';
  }catch(e){target.textContent='Cloudflare: chưa kiểm tra được kết nối. Không ảnh hưởng game hiện tại.';}
  finally{clearTimeout(timer);}
}

function gameFirebaseDialog(){
  const body=popup16('Tài khoản');
  if(!MdhFirebase.configured()){el('p','Chưa có cấu hình Firebase để mở game online.',body);return;}
  if(location.protocol==='file:'){el('p','Dùng HTTP localhost hoặc HTTPS để đăng nhập Firebase.',body);return;}
  const status=el('p',gameCloud.message(),body);status.setAttribute('role','status');
  el('p','Tiến trình tự lưu mỗi 10 giây khi có thay đổi.',body);
  const serverStatus=el('p','Đang kiểm tra Cloudflare…',body);serverStatus.setAttribute('role','status');void mdhV33ServerStatus(serverStatus);
  const update=()=>{status.textContent=gameCloud.message();};
  document.addEventListener('mdh-firebase-status',update);
  const observer=new MutationObserver(()=>{
    if(!status.isConnected||!modal16.open){
      observer.disconnect();
      document.removeEventListener('mdh-firebase-status',update);
    }
  });
  observer.observe(modal16,{childList:true,attributes:true,attributeFilter:['open']});
  const act=operation=>async (...args)=>{
    try{await operation(...args);}catch(error){gameCloud.report(error.message);}
  };
  if(gameCloud.uid())btn('Đăng xuất',act(gameCloud.signOut),body);
  else MdhFirebase.loginForm(body,act(async(email,password)=>(await gameCloud.open()).signIn(email,password)),
    'Đăng nhập',act(async(email,password)=>(await gameCloud.open()).register(email,password)));
}
