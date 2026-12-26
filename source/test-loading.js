// Slow suggestions must not hold back the Continue watching rows, and switches flipped meanwhile must count.
const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();const c=await b.newContext({viewport:{width:1280,height:720}});const p=await c.newPage();const errs=[];p.on('pageerror',e=>errs.push(String(e)));p.on('console',m=>errs.push(m.text()));
await p.addInitScript(()=>{const js=(i,o,s=200,ms=5)=>setTimeout(()=>reply(i,s,JSON.stringify(o),''),ms);
 window.Native={load:()=>localStorage.t||JSON.stringify({setup:true,token:'T',users:[{id:'u1',name:'Me',mine:true,on:true,token:'T'},{id:'u2',name:'Jess',on:true,token:'J'}]}),save:s=>{localStorage.t=s},backup(){},restore:()=>'',device:()=>'d',homeOn:()=>true,inputs:()=>'[]',log(){},toast(){},apps:i=>js(i,['Plex','Netflix'].map((l,n)=>({id:'a'+n,label:l,color:'#245',icon:''}))),logo:i=>js(i,{},0),
 http:(i,m,u)=>{if(u.includes('/resources'))return js(i,[{provides:'server',owned:true,clientIdentifier:'s1',name:'S',accessToken:'x',connections:[{uri:'http://s',relay:false,local:true}]}]);if(u.includes('/identity'))return js(i,{});
  if(u.includes('continueWatching'))return js(i,{MediaContainer:{Metadata:[1,2,3].map(n=>({type:'episode',title:'E',grandparentTitle:'Show '+n,index:n,parentIndex:1,ratingKey:n,librarySectionID:1,guid:'g'+n}))}},200,300);js(i,{},404)}};});
await p.goto('file://'+__dirname+'/app/assets/home.html');
await p.waitForTimeout(1200);
await p.evaluate(()=>{window.runs=0;const mk=(k,n)=>[...Array(n)].map((_,i)=>({id:k+i,t:k+' '+i,s:'',d:'',big:'',plex:true,tv:false}));
 S.seerr='x';S.cache.sg=[];S.cache.sgAt=0;S.cache.cw={};picking=false;finding=false;busy=false;last=0;
 seerrRow=async()=>{runs++;await new Promise(r=>setTimeout(r,4000));return mk('seerr',5)};plexNew=async()=>{await new Promise(r=>setTimeout(r,1500));return mk('new',4)};plexHoliday=async()=>null;qcStreaming=async()=>{throw 'x'};qcPlex=async()=>{await new Promise(r=>setTimeout(r,2500));return mk('qc',2)};draw();refresh(true)});
const st=()=>p.evaluate(()=>({cards:document.querySelectorAll('button.card').length,wait:document.querySelectorAll('.wait').length,h:document.querySelector('#hero h1').textContent,sg:sgs().length,picking,runs,at:S.cache.sgAt>0}));
await p.waitForTimeout(100);console.log('0.1s',await st());await p.screenshot({path:OUT+'load.png'});
await p.waitForTimeout(900);console.log('1.0s',await st());await p.waitForTimeout(1000);console.log('2.0s',await st());await p.waitForTimeout(1000);console.log('3.0s',await st());await p.waitForTimeout(1500);console.log('4.5s',await st());
await p.evaluate(()=>{S.cache.sgAt=0;refresh(true)});await p.waitForTimeout(300);await p.evaluate(()=>{S.cache.sgAt=0});await p.waitForTimeout(9000);console.log('changed while picking',await st());
await p.reload();await p.waitForTimeout(60);console.log('restart, at once',await p.evaluate(()=>({cards:document.querySelectorAll('button.card').length,sg:sgs().length})));
console.log(errs);
// all sources fail: no endless retries
await p.evaluate(()=>{window.n=0;seerrRow=async()=>{n++;return null};plexNew=plexHoliday=qcStreaming=qcPlex=async()=>null;S.cache.sg=[];S.cache.sgAt=0;picking=false;busy=false;return refresh(true)});await p.waitForTimeout(800);console.log('nothing found, tries:',await p.evaluate(()=>n),'heading hidden:',await p.evaluate(()=>document.querySelector('#hero').style.visibility));
await b.close()})()
