const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();const c=await b.newContext({viewport:{width:1280,height:720}});const p=await c.newPage();
const errs=[];p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(()=>{
 const pic=(t,w,h,c)=>'data:image/svg+xml,'+encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}"><rect width="100%" height="100%" fill="${c}"/><text x="50%" y="50%" fill="#fff" font-size="40" text-anchor="middle">${t}</text></svg>`);
 const js=(i,o,s=200)=>setTimeout(()=>reply(i,s,JSON.stringify(o),''),5);
 const tr=JSON.parse(localStorage.t||'null')||{setup:true,token:'T',users:[{id:'u1',name:'Me',mine:true,on:true,token:'T'}],sgOn:false,plexFirst:location.hash==='#pf'};
 window.Native={backup(){},restore:()=>'',load:()=>JSON.stringify(tr),save:s=>{localStorage.t=s},device:()=>'d',homeOn:()=>true,inputs:()=>JSON.stringify([{id:'h1',label:'HDMI 1',state:0}]),log(){},toast(){},
  apps:i=>js(i,['Plex','Netflix','Crave','YouTube','Spotify'].map((l,n)=>({id:'a'+n,label:l,color:'#245',icon:pic(l,90,90,'#467')}))),logo:i=>js(i,{},0),
  http:(i,m,u)=>{ if(u.includes('/resources'))return js(i,[{provides:'server',owned:true,clientIdentifier:'s1',name:'S',accessToken:'x',connections:[{uri:'http://s',relay:false,local:true}]}]);
   if(u.includes('/identity'))return js(i,{});
   if(u.includes('continueWatching'))return js(i,{MediaContainer:{Metadata:[...Array(8)].map((_,n)=>n===2?{type:'movie',title:'A Film',year:2024,ratingKey:'k'+n,librarySectionID:1,guid:'g'+n,thumb:'/film',art:'/fa',viewOffset:6e5,duration:6e6,lastViewedAt:99-n}:{type:'episode',title:'Ep',grandparentTitle:'Show number '+n,parentIndex:1,index:n,ratingKey:'k'+n,librarySectionID:1,guid:'g'+n,thumb:'/ep',grandparentThumb:n===4?undefined:'/show'+n,grandparentArt:'/ga',viewOffset:6e5,duration:3e6,lastViewedAt:99-n})}});
   js(i,{},404)}};
 });
await p.route('http://s/photo/**',r=>{const u=new URL(r.request().url()),w=u.searchParams.get('width'),h=u.searchParams.get('height'),t=u.searchParams.get('url');r.fulfill({contentType:'image/svg+xml',body:`<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}"><rect width="100%" height="100%" fill="#653"/><text x="50%" y="50%" fill="#fff" font-size="50" text-anchor="middle">${t}</text></svg>`})});
const open=async h=>{await p.goto('file://'+__dirname+'/app/assets/home.html'+h);await p.reload();await p.waitForTimeout(700)};
const k=async(...a)=>{for(const x of a){await p.evaluate(x=>press(x),x);await p.waitForTimeout(350)}};
const st=()=>p.evaluate(()=>{const c=document.querySelector('.card .pic').getBoundingClientRect(),l=[...document.querySelectorAll('.card .lab')][0].getBoundingClientRect();return{poster:S.cwPoster,saved:JSON.parse(localStorage.t).cwPoster,ratio:(c.width/c.height).toFixed(2),labBottom:l.bottom|0,src:[...document.querySelectorAll('.card img')].slice(0,5).map(i=>new URL(i.src).searchParams.get('url'))}});
await open('');console.log('start',await st());
await p.evaluate(()=>{page='cw';trail=['main'];settings('t:cwPoster')});await k('OK');console.log('OK',await st());await p.waitForTimeout(300);await p.screenshot({path:OUT+'set.png'});
await k('ArrowLeft');console.log('left',await st());await k('ArrowRight');console.log('right',await st());
await k('Back','Back');await k('ArrowDown');await k('ArrowRight');await p.waitForTimeout(400);await p.screenshot({path:OUT+'dn.png'});console.log('down',await st());
for(let z=0;z<4;z++){await p.evaluate(z=>{S.size={...S.size,cw:z};sizes();go(cur,true)},z);console.log('size',z,'second row',await st())}
await p.reload();await p.waitForTimeout(700);console.log('after restart',await st());
await p.evaluate(()=>{S.plexFirst=true;S.sgOn=true;S.cache.sg=[{id:'s:tv:1',mid:1,t:'A long suggestion title that could wrap onto two whole lines here',s:'Series',d:'Text',big:'',tv:true}];S.size={...S.size,cw:3};sizes();draw();home()});await p.waitForTimeout(500);await p.screenshot({path:OUT+'first.png'});console.log('first row',await st());
await p.evaluate(()=>{const f=S.cache.cw.u1[0];f.t='A long show title that could wrap onto two whole lines here';heroSig='';hero()});await p.screenshot({path:OUT+'first.png'});console.log('errors',errs);await b.close()})()
