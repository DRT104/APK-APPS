(()=>{
 if(window.drtEmbedControls)return;
 let current=null,enabled=true;const original=new WeakMap();
 function video(){
  const list=[...document.querySelectorAll('video')];
  return list.filter(v=>v.getBoundingClientRect().width>0).sort((a,b)=>b.clientWidth*b.clientHeight-a.clientWidth*a.clientHeight)[0]||null;
 }
 function state(){
  const v=video();
  if(!v){document.documentElement.classList.remove("drt-native-video");return {available:false};}
  const ready=enabled&&!document.querySelector(".jw-flag-ads")&&Number.isFinite(v.duration)&&v.duration>0;
  if(ready&&current!==v){current=v;if(!original.has(v))original.set(v,v.controls);v.controls=false;}
  if(!ready&&current){current.controls=original.get(current)||false;current=null;}
  document.documentElement.classList.toggle('drt-native-video',ready);
  return {available:ready,paused:v.paused,ended:v.ended,position:Number.isFinite(v.currentTime)?v.currentTime:0,duration:ready?v.duration:0};
 }
 function features(){const v=video();if(!v)return {available:false};let audio=[],subtitles=[];try{audio=v.audioTracks?[...v.audioTracks].map((x,i)=>({index:i,label:x.label||x.language||'Audio '+(i+1),selected:!!x.enabled})):[];}catch{}try{subtitles=v.textTracks?[...v.textTracks].map((x,i)=>({index:i,label:x.label||x.language||'Subtitle '+(i+1),selected:x.mode==='showing'})):[];}catch{}return {available:true,speed:v.playbackRate,fit:v.style.objectFit==='cover'?'fill':'fit',audio,subtitles};}
 function frame(){const v=video();if(!v||v.mediaKeys||!v.videoWidth||!v.videoHeight)return '';try{const canvas=document.createElement('canvas');canvas.width=160;canvas.height=90;canvas.getContext('2d').drawImage(v,0,0,160,90);return canvas.toDataURL('image/jpeg',.55);}catch{return '';}}
 let previewVideo=null,previewSource='',previewTime=-1,previewData='',previewTimer=0;
 function previewAt(time){const v=video();if(!v||v.mediaKeys||!Number.isFinite(time)||!/^https:/.test(v.currentSrc||''))return '';if(Math.abs(time-previewTime)<.8)return previewData;previewTime=time;previewData='';clearTimeout(previewTimer);previewTimer=setTimeout(()=>{try{if(!previewVideo||previewSource!==v.currentSrc){if(previewVideo){previewVideo.pause();previewVideo.removeAttribute('src');previewVideo.load();}previewVideo=document.createElement('video');previewVideo.crossOrigin='anonymous';previewVideo.muted=true;previewVideo.preload='auto';previewSource=v.currentSrc;previewVideo.src=previewSource;}previewVideo.onseeked=()=>{try{const canvas=document.createElement('canvas');canvas.width=160;canvas.height=90;canvas.getContext('2d').drawImage(previewVideo,0,0,160,90);previewData=canvas.toDataURL('image/jpeg',.55);}catch{previewData='';}};previewVideo.currentTime=time;}catch{}},250);return '';}
 function command(action,value){
  if(action==='native'){enabled=!!value;document.documentElement.classList.remove('drt-native-video');if(current)current.controls=original.get(current)||false;current=null;return true;}
  const v=video();if(!v)return false;
  if(action==='speed'){if(!Number.isFinite(value)||value<.5||value>2)return false;v.playbackRate=value;}
  else if(action==='fit'){v.style.objectFit=value?'cover':'contain';v.style.width='100%';v.style.height='100%';}
  else if(action==='audio'&&v.audioTracks&&v.audioTracks[value]){for(let i=0;i<v.audioTracks.length;i++)v.audioTracks[i].enabled=i===value;}
  else if(action==='subtitle'&&v.textTracks){for(let i=0;i<v.textTracks.length;i++)v.textTracks[i].mode=i===value?'showing':'disabled';}
  else if(action==='play'){const p=v.play();if(p&&p.catch)p.catch(()=>{});}
  else if(action==='pause'){v.pause();}
  else if(action==='toggle'){if(v.paused||v.ended){const p=v.play();if(p&&p.catch)p.catch(()=>{});}else v.pause();}
  else if((action==='seek'||action==='skip')&&Number.isFinite(value)&&Number.isFinite(v.duration)&&v.duration>0){
   const target=Math.max(0,Math.min(v.duration,action==='skip'?v.currentTime+value:value));
   if(v.seekable&&v.seekable.length){let allowed=false;for(let i=0;i<v.seekable.length;i++)if(target>=v.seekable.start(i)&&target<=v.seekable.end(i))allowed=true;if(!allowed)return false;}
   v.currentTime=target;
  }else return false;
  return true;
 }
 const style=document.createElement('style');
 style.textContent='html.drt-native-video .jw-controlbar,html.drt-native-video .jw-display-controls,html.drt-native-video .plyr__controls,html.drt-native-video .plyr__control--overlaid,html.drt-native-video .vjs-control-bar,html.drt-native-video .vjs-big-play-button{visibility:hidden!important}';
 document.head.append(style);
 function download(){
  const v=video();if(!v||v.mediaKeys||document.querySelector('.jw-flag-ads'))return '';
  try{const u=new URL(v.currentSrc||'');return u.protocol==='https:'&&!u.username&&!u.password&&/\.(mp4|webm)$/i.test(u.pathname)?u.href:'';}catch{return '';}
 }
 window.drtEmbedControls={state,features,frame,previewAt,command,download};
})();
