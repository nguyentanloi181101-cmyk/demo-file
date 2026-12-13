'use strict';
const mdhSounds={"0": "mx01_slash1", "1": "mx03_shot1", "2": "mx05_critical", "3": "mx06_fire1", "4": "mx07_fire2", "5": "mx08_fire3", "6": "mx09_water1", "7": "mx10_water2", "8": "mx11_water3", "9": "mx12_tree1", "10": "mx13_tree2", "11": "mx14_tree3", "12": "mx15_thunder1", "13": "mx16_thunder2", "14": "mx17_thunder3", "15": "mx18_saint1", "16": "mx19_saint2", "17": "mx20_saint3", "18": "mx21_dark1", "19": "mx22_dark2", "20": "mx23_dark3", "21": "mx24_cure", "22": "mx25_buff", "23": "mx26_debuff", "24": "mx27_crystal_drop", "25": "mx28_heart_drop", "26": "mx29_zell_drop", "27": "mx30_item_drop", "28": "mx31_karma_drop", "29": "mx32_skill_max", "30": "mx33_skill_action", "31": "mx34_death", "32": "mx35_poison", "33": "mx36_debility", "34": "mx37_sickness", "35": "mx38_tired", "36": "mx39_curse", "37": "mx40_paralysis", "38": "mx44_treasure_open", "39": "mx45_death_boss", "40": "mx46_unit_get", "41": "mx47_town_get", "42": "mx48_skillhold", "43": "mx49_btldecide", "44": "mx50_progress", "45": "mx51_whiteout", "46": "mx52_gousei01", "47": "mx53_gousei02", "48": "mx54_exp_up", "49": "mx55_exp_down", "50": "mx56_count_up", "51": "mx57_unit_open", "52": "mx58_action", "53": "mx59_cancel", "54": "mx60_reel", "55": "mx61_magic", "56": "mx62_mix", "57": "mx63_create", "58": "mx64_karuma_in", "59": "mx65_quest_up", "60": "mx66_karuma_loop", "61": "mx67_rist_sc", "62": "mx68_union_act", "63": "mx69_battle_item", "64": "mx70_battle_attack", "65": "mx71_dia_get", "66": "mx72_cf_star", "67": "mx73_bianzi"};
const mdhMusic={"MainUIMusic": "audio/UIBg/MainUI1.mp3", "SelectBattle": "audio/battleBg/Battle1.mp3", "NormalBattle": "audio/battleBg/Battle2.mp3", "BossBattle": "audio/battleBg/Battle3.mp3", "ArenaBattle": "audio/battleBg/Battle2.mp3", "ArenaStart": "audio/battleBg/ArenaStart.mp3", "BattleEnd": "audio/UIBg/BattleEnd.mp3", "FairyLand": "audio/UIBg/FairyLand.mp3", "Qiyu": "audio/UIBg/qiyu1.mp3"};
const mdhAudioKey='mdh-audio-settings-v1';
let mdhAudioPrefs={music:true,sfx:true};try{const p=JSON.parse(localStorage.getItem(mdhAudioKey)||'null');if(p){mdhAudioPrefs.music=p.music!==false;mdhAudioPrefs.sfx=p.sfx!==false;}}catch{}
let mdhAudioState='',mdhAudioUnlocked=false,mdhAudioMusicPath='',mdhAudioPlaying=new Set();const mdhAudioMissing=new Set();
// MDH_TY_VO_AUDIO_R2: ArenaBattle.lua / NewArenaBattle.lua intro 4.5 s, then loop ArenaBattle.
let mdhArenaAudioR2=null;
function mdhMusicRoute(){
 if(fight53?.mdhTyVoNpcV32&&!fight53.mdhPvpMainActivity){
  const now=performance.now(),enabled=mdhAudioUnlocked&&mdhAudioPrefs.music&&!document.hidden&&!paused;
  if(mdhArenaAudioR2?.fight!==fight53)mdhArenaAudioR2={fight:fight53,elapsed:0,last:now,enabled:false};
  const state=mdhArenaAudioR2;
  if(enabled&&state.enabled)state.elapsed+=Math.max(0,now-state.last);
  state.last=now;state.enabled=enabled;
  // Original result panel retains arena music until leaving; a short match may skip remaining intro.
  return !result&&state.elapsed<4500&&!mdhAudioMissing.has(mdhMusic.ArenaStart)?'ArenaStart':'ArenaBattle';
 }
 mdhArenaAudioR2=null;
 if(fight53){if(result)return 'BattleEnd';return fight53.wave>0&&fight53.wave===fight53.enemies.length-1?'BossBattle':'NormalBattle';}if(page==='pve')return 'SelectBattle';if(page==='activities54')return 'Qiyu';return 'MainUIMusic';
}
// MDH_TY_VO_R7: record original audio cues, never capture microphone or device audio.
let mdhArenaReplayMuteR7=null;
function mdhArenaNoteR7(kind,src,offset,loop,volume,stamp=performance.now()){
 const f=fight53,s=f?.mdhArenaReplayR4;if(!f?.mdhTyVoNpcV32||f.mdhPvpMainActivity||!s?.note)return;
 try{s.note(kind,src,offset,loop,volume,stamp);}catch(e){console.warn('Ty Vo audio cue:',e);}
}
function mdhSyncAudio(){if(mdhArenaReplayMuteR7){audio.pause();return;}const path=mdhMusic[mdhMusicRoute()];if(!mdhAudioPrefs.music||!mdhAudioUnlocked||document.hidden||fight53&&paused||mdhAudioMissing.has(path)){if(!audio.paused)mdhArenaNoteR7('stop','',0,false,0);audio.pause();return;}if(path!==mdhAudioMusicPath){mdhAudioMusicPath=path;audio.src=path;}audio.loop=path!==mdhMusic.ArenaStart;audio.volume=.35;if(audio.paused){const stamp=performance.now(),offset=audio.currentTime||0,f=fight53;audio.play().then(()=>{if(f===fight53&&path===mdhAudioMusicPath&&!audio.paused)mdhArenaNoteR7('music',path,offset,audio.loop,audio.volume,stamp);}).catch(()=>{});}}
function mdhAudioPlay(path){if(!path||!mdhAudioPrefs.sfx||!mdhAudioUnlocked||document.hidden||mdhAudioMissing.has(path))return;if(mdhAudioPlaying.size>=12)return;const item=new Audio(path);item.volume=.65;mdhAudioPlaying.add(item);const clear=()=>mdhAudioPlaying.delete(item);item.onended=clear;item.onerror=()=>{mdhAudioMissing.add(path);clear();};const stamp=performance.now(),f=fight53;item.play().then(()=>{if(f===fight53)mdhArenaNoteR7('sfx',path,0,false,item.volume,stamp);}).catch(()=>{clear();});}
function mdhSoundEffect(id){const name=mdhSounds[id];if(name)mdhAudioPlay('audio/SoundEffect/'+name+'.ogg');}
function mdhActionAudio(a,frame){const sk=resolveSkill71(a.u,a.m);if(frame===1&&a.m==='burstattack'&&!(fight53?.mdhTyVoNpcV32&&!fight53.mdhPvpMainActivity&&a.mdhArenaCutVoiceR5)){mdhSoundEffect(22);const voice=sk?.skill_voice;if(voice&&/^[\w.\-]+\.(mp3|ogg|wav)$/i.test(voice))mdhAudioPlay('skillvoice/'+voice.replace(/\.mp3$/i,'.ogg'));}
 const timeline=(a.u.roleData||heroes[a.u.hero])?.t?.[a.m];for(const e of String(timeline?.Event?.[frame-1]||'').split(';')){const m=/^4:(\d+)/.exec(e);if(m)mdhSoundEffect(Number(m[1]));}}
// Play the original frame events once even if the web update skips across multiple frames (Ty Vo only).
const mdhArenaActionAudioBeforeR2=mdhActionAudio,mdhArenaActionFramesR2=new WeakMap();
mdhActionAudio=function(a,frame){
 if(!fight53?.mdhTyVoNpcV32||fight53.mdhPvpMainActivity)return mdhArenaActionAudioBeforeR2(a,frame);
 if(!a||!Number.isInteger(frame)||frame<1)return;
 const previous=mdhArenaActionFramesR2.get(a)||0;
 if(frame<=previous)return;
 mdhArenaActionFramesR2.set(a,frame);
 const timeline=(a.u.roleData||heroes[a.u.hero])?.t?.[a.m];
 const last=Math.min(frame,Math.max(1,timeline?.Event?.length||1));
 for(let i=previous+1;i<=last;i++)mdhArenaActionAudioBeforeR2(a,i);
};
function mdhSetAudio(type,value){mdhAudioPrefs[type]=value;try{localStorage.setItem(mdhAudioKey,JSON.stringify(mdhAudioPrefs));}catch{}if(type==='sfx'&&!value){for(const a of mdhAudioPlaying){a.pause();a.currentTime=0;}mdhAudioPlaying.clear();}mdhSyncAudio();}
function mdhUnlockAudio(){if(!mdhAudioUnlocked){mdhAudioUnlocked=true;document.removeEventListener('pointerdown',mdhUnlockAudio);document.removeEventListener('keydown',mdhUnlockAudio);mdhSyncAudio();}}
audio.addEventListener('error',()=>{if(mdhAudioMusicPath)mdhAudioMissing.add(mdhAudioMusicPath);});
document.addEventListener('pointerdown',mdhUnlockAudio,{passive:true});document.addEventListener('keydown',mdhUnlockAudio);
document.addEventListener('click',e=>{if(e.target.closest?.('button:not(:disabled)')&&!fight53)mdhAudioPlay('audio/SoundEffect/button_pressed.ogg');});
document.addEventListener('visibilitychange',()=>{if(document.hidden){for(const a of mdhAudioPlaying)a.pause();mdhAudioPlaying.clear();}mdhSyncAudio();});
sound.onclick=()=>mdhSetAudio('music',!mdhAudioPrefs.music);

function mdhSyncAudioIfChanged(){const key=[mdhMusicRoute(),paused,document.hidden,mdhAudioPrefs.music,mdhAudioUnlocked].join(':');if(key!==mdhAudioState){mdhAudioState=key;mdhSyncAudio();}}
