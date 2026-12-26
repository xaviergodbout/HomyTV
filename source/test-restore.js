const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();
for(const pinned of[false,true]){const p=await(await b.newContext({viewport:{width:1280,height:720}})).newPage();const errs=[];p.on('pageerror',e=>errs.push(String(e)));p.on('console',m=>errs.push(m.text()));
await p.addInitScript(pinned=>{window.__b=null;const js=(i,o,s=200,c='')=>setTimeout(()=>reply(i,s,JSON.stringify(o),c),5);
 window.Native={load:()=>localStorage.t||'{}',save:s=>{localStorage.t=s},backup:s=>{window.__b=s},restore:()=>JSON.stringify({id:'x1',prefs:{seerr:'http://seerr',cwPoster:true,size:{app:2},every:8},profiles:['Me','Jess'],libsOff:{Me:['Films VF']},orderLabels:['Crave','Plex'],hideLabels:['Spotify','HDMI 3'],nameLabels:{'HDMI 1':'PC'}}),
  device:()=>'d',homeOn:()=>true,inputs:()=>JSON.stringify([{id:'h1',label:'HDMI 1',state:0},{id:'h3',label:'HDMI 3',state:0}]),log(){},toast(){},ask:(i)=>setTimeout(()=>reply(i,1,'1234',''),5),
  apps:i=>js(i,['Plex','Netflix','Crave','Spotify'].map((l,n)=>({id:'a'+n,label:l,color:'#245',icon:''}))),logo:i=>js(i,{},0),
  http:(i,m,u)=>{if(u.endsWith('/pins'))return js(i,{id:1,code:'ABCD'});if(u.includes('/pins/1'))return js(i,{authToken:'T'});
   if(u.endsWith('/user'))return js(i,{uuid:'u1'});if(u.endsWith('/home/users'))return js(i,{users:[{uuid:'u1',title:'Me',protected:true},{uuid:'u2',title:'Jess',protected:pinned},{uuid:'u3',title:'Kid'}]});
   if(u.includes('/switch'))return js(i,{authToken:'J'});if(u.includes('/auth/plex'))return js(i,{},200,'c=1');
   if(u.includes('/resources'))return js(i,[{provides:'server',owned:true,clientIdentifier:'s1',name:'S',accessToken:'x',connections:[{uri:'http://s',relay:false,local:true}]}]);if(u.includes('/identity'))return js(i,{});
   if(u.endsWith('/library/sections'))return js(i,{MediaContainer:{Directory:[{type:'movie',key:1,title:'Films'},{type:'movie',key:2,title:'Films VF'}]}});js(i,{},404)}}},pinned);
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(4000);
const st=()=>p.evaluate(()=>({setup:S.setup,step,on:S.users.filter(u=>u.on).map(u=>u.name),off:S.off,order:S.order,hide:S.hide,name:S.name,size:S.size,every:S.every,poster:S.cwPoster,seed:S.seed,toast:document.querySelector('#toast').textContent}));
console.log('pinned',pinned,JSON.stringify(await st()));
if(pinned){await p.evaluate(()=>{go([...document.querySelectorAll('.ppl button')][1]);press('OK')});await p.waitForTimeout(400);await p.evaluate(()=>{go(document.querySelector('[data-a="su:3"]'));press('OK')});await p.waitForTimeout(1500);console.log(JSON.stringify(await st()))}
await p.waitForTimeout(3200);const bk=await p.evaluate(()=>window.__b);console.log('backup has token:',/"T"|token/.test(bk),bk.slice(0,120));
await p.reload();await p.waitForTimeout(900);console.log('after restart',JSON.stringify(await st()));console.log('msgs',errs)}
await b.close()})()
