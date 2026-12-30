// Makes the pictures of the README from the app's own pages, with invented titles and drawn artwork. Usage: node docs/make-screenshots.js [name of one picture]
// The game day picture has two real teams, whose logos come from the NHL's site, and an invented score.
const {chromium}=require('playwright'),fs=require('fs'),path=require('path');
const A='file://'+path.join(__dirname,'../source/app/assets/'),OUT=path.join(__dirname,'screenshots/');
// One drawn landscape: sky, a sun or moon, and three layers of hills, waves or roofs.
function scene(n,w,h,title){
 const[,sky,sun,hills,kind]=TITLES[n];let r=n*97+13;const R=()=>(r=(r*16807+7)%2147483647)/2147483647,X=w>h?w*.68:w*.6,U=Math.min(w,h);let o='';
 if(kind==='night'||kind==='space')for(let i=0;i<110;i++)o+=`<circle cx="${R()*w}" cy="${R()*h*.7}" r="${U*(.0008+R()*.0018)}" fill="#fff" opacity="${.3+R()*.6}"/>`;
 o+=`<circle cx="${X}" cy="${h*.4}" r="${U*.34}" fill="url(#g)"/><circle cx="${X}" cy="${h*.4}" r="${U*(kind==='space'?.2:.12)}" fill="${sun}"/>`;
 if(kind==='space')o+=`<ellipse cx="${X}" cy="${h*.4}" rx="${U*.36}" ry="${U*.06}" fill="none" stroke="${sun}" stroke-width="${U*.012}" opacity=".7" transform="rotate(-18 ${X} ${h*.4})"/>`;
 hills.forEach((c,k)=>{const y=h*(.56+k*.13);let d=`M0 ${h}V${y}`;
  if(kind==='city'){let x=0;while(x<w){const b=U*(.05+R()*.09),t=y-R()*h*.24+k*h*.04;d+=`L${x} ${t}H${x+b}`;x+=b}}
  else if(kind==='sea'){const s=w/14;for(let x=0;x<w;x+=s*2)d+=`q${s/2} ${-U*.02} ${s} 0t${s} 0`}
  else if(kind==='peaks'||kind==='space'){let x=0;while(x<w){const b=w*(.07+R()*.1);d+=`L${x+b/2} ${y-h*(.06+R()*.2)}L${x+b} ${y+h*.02*R()}`;x+=b}}
  else{const s=w/3;for(let x=-s*R();x<w;x+=s)d+=`Q${x+s/2} ${y-h*(.1+R()*.12)} ${x+s} ${y}`}
  o+=`<path d="${d}V${h}H0z" fill="${c}"/>`;
  if(kind==='night')for(let i=0;i<26;i++){const x=R()*w,q=U*(.05+R()*.06)*(1+k*.4),b=y+h*.05;o+=`<path d="M${x} ${b-q*2}l${q*.45} ${q*2}h${-q*.9}z" fill="${c}"/>`}});
 if(title){const W=title.split(' '),f=w*.13;o+=`<rect y="${h*.55}" width="${w}" height="${h*.45}" fill="url(#s)"/>`+W.map((t,i)=>`<text x="${w/2}" y="${h*.93-(W.length-1-i)*f*1.05}" fill="#fff" font-family="Inter Display,Inter,sans-serif" font-weight="700" font-size="${f}" text-anchor="middle">${t}</text>`).join('')}
 return'data:image/svg+xml,'+encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}" viewBox="0 0 ${w} ${h}"><defs><linearGradient id="b" x1="0" y1="0" x2="0" y2="1"><stop stop-color="${sky[0]}"/><stop offset=".75" stop-color="${sky[1]}"/></linearGradient><linearGradient id="s" x1="0" y1="0" x2="0" y2="1"><stop stop-color="#000" stop-opacity="0"/><stop offset="1" stop-color="#000" stop-opacity=".75"/></linearGradient><radialGradient id="g"><stop stop-color="${sun}" stop-opacity=".45"/><stop offset="1" stop-color="${sun}" stop-opacity="0"/></radialGradient></defs><rect width="${w}" height="${h}" fill="url(#b)"/>${o}</svg>`)}
const TITLES=[
 ['North of Sunrise',['#28406e','#f0a36b'],'#ffe3b0',['#8a5a6e','#543f5e','#241f38'],'peaks'],
 ['Harbour Lights',['#0f1f3d','#3b6a8f'],'#f4e9c8',['#2d5674','#1c3c57','#0d2136'],'sea'],
 ['The Last Orbit',['#0a0a1e','#3a2a5c'],'#e6a27c',['#3d2c57','#251b3b','#110d20'],'space'],
 ['Midnight Avenue',['#1a1238','#a8416f'],'#ffc3a0',['#5e2a5c','#3a1c45','#170e24'],'city'],
 ['Quiet Pines',['#0d1b2c','#2f5a64'],'#dfeef0',['#214750','#15323a','#0a1c22'],'night'],
 ['Red Dunes',['#7a3b4a','#f2b27a'],'#fff0cf',['#c56a48','#8f4238','#4d2227'],'hills'],
 ['Green Valley',['#4f8fb0','#d6ead0'],'#fffbe0',['#6fa57b','#3f7a5b','#1f4a3b'],'hills'],
 ['Glass Tower',['#20344f','#8fb4c4'],'#ffffff',['#54788f','#34526b','#172b3e'],'city']];
const APPS=[['plex','Plex'],['netflix','Netflix'],['youtube','YouTube'],['disney-plus','Disney+'],['spotify','Spotify'],['moonlight','Moonlight'],['twitch','Twitch'],['kodi','Kodi']];
const EP=['S2:E4 • The Crossing','S1:E3 • Low Tide','Film • 2024','S3:E1 • After Hours','S1:E6 • First Snow','Film • 2023'],AT=[22,31,64,8,40,95],LEN=[48,52,118,44,51,109],ORDER=[4,1,2,3,0,5];
const state=()=>({setup:true,token:'T',seerr:'http://seerr',icon:Object.fromEntries(APPS.map(a=>['a-'+a[0],{b:a[0]}])),order:APPS.map(a=>'a-'+a[0]),users:[{id:'u1',name:'Alex',mine:true,on:true,token:'T'}],name:{h2:'Game console'},
 cache:{v:17,sgAt:Date.now(),apps:APPS.map(a=>({id:'a-'+a[0],label:a[1],color:'#222',icon:''})),
  cw:{u1:ORDER.map((n,i)=>({id:'c:u1:s:'+i,lib:'s:1',guid:'g'+i,key:''+i,sid:'s',u:'u1',t:TITLES[n][0],s:EP[i],d:'',at:AT[i],len:LEN[i],pic:scene(n,480,270),poster:scene(n,400,600,TITLES[n][0]),big:scene(n,1280,720),when:99-i}))},
  sg:[[0,'Big release this month','Series • 2026','A mapmaker returns to the mountain village she left as a child, and finds that every road on her old map now leads somewhere else.'],[6,'Popular now','Film • 2026','Two sisters inherit a farm at the end of a valley.'],[7,'Popular now','Series • 2025','Life on forty floors.']].map(([n,label,s,d],i)=>({id:'s:tv:'+i,mid:i+1,tv:s.startsWith('Series'),label,why:'',t:TITLES[n][0],s,d,big:scene(n,1280,720)}))}});
(async()=>{fs.mkdirSync(OUT,{recursive:true});const b=await chromium.launch(),x=await b.newContext({viewport:{width:1280,height:720},deviceScaleFactor:1.5});
const home=async(more={},f)=>{const p=await x.newPage();
 await p.addInitScript(([S,L])=>{const js=(i,o,s=200)=>setTimeout(()=>reply(i,s,JSON.stringify(o),''),5);
  window.Extra={up(){},ready(){},shoot(){},clockAt(){},iconPageEnd(){},iconDir:()=>'',googleHome:()=>false,canOpen:()=>true};
  window.Native={load:()=>JSON.stringify(S),save(){},backup(){},restore:()=>'',device:()=>'d',homeOn:()=>true,inputs:()=>JSON.stringify([{id:'h1',label:'HDMI 1',state:0},{id:'h2',label:'HDMI 2',state:0}]),log(){},toast(){},logo(){},http(){},
   apps:i=>js(i,[...L.map(l=>({id:'a-'+l[0],label:l[1],color:'#222',icon:''})),{id:'app.seerrtv',label:'SeerrTV',color:'#222',icon:''}])};
  const D=Date;window.Date=class extends D{constructor(...a){a.length?super(...a):super(2026,11,26,20,30)}static now(){return D.now()}}},[{...state(),hide:['app.seerrtv'],...more},APPS]);
 await p.goto(A+'home.html');await p.waitForTimeout(1200);if(f)await f(p);await p.waitForTimeout(700);return p};
const ONLY=process.argv[2],press=(p,...l)=>l.reduce((q,k)=>q.then(()=>p.evaluate(k=>press(k),k)).then(()=>p.waitForTimeout(320)),Promise.resolve()),shot=async(p,n)=>(!ONLY||n===ONLY)&&p.screenshot({path:OUT+n+'.jpg',type:'jpeg',quality:90});
const page=(...l)=>p=>p.evaluate(l=>{page='main';trail=[];settings();l.forEach(q=>q.startsWith('pg:')?openPage(q.slice(3)):settings(q))},l);
await shot(await home(),'home');
if(!ONLY||ONLY==='game-day'){
 const logo=async k=>'data:image/svg+xml,'+encodeURIComponent(process.env.LOGOS?fs.readFileSync(path.join(process.env.LOGOS,k+'.svg'),'utf8'):await(await fetch(`https://assets.nhle.com/logos/nhl/svg/${k}_dark.svg`)).text());
 const team=async(id,name,city,rec,tint)=>({id,code:id,name,city,rec,tint,logo:[await logo(id)]}),s=state(),d=new Date(Date.now()-108e5),two=n=>String(n).padStart(2,'0');
 s.cache.sport={day:`${d.getFullYear()}-${two(d.getMonth()+1)}-${two(d.getDate())}`,who:'nhl:MTL',at:Date.now(),list:[{id:'g:nhl:1',lg:'nhl',at:Date.now()-54e5,venue:'Centre Bell',state:'in',tv:['RDS','TSN2'],a:await team('CBJ','Blue Jackets','Columbus','18-18-2','002654'),h:await team('MTL','Canadiens','Montréal','20-12-8','af1e2d'),live:{a:2,h:3,n:2,k:'',c:'12:34',brk:false}}]};
 await shot(await home({teams:[{lg:'nhl',id:'MTL',name:'Montréal Canadiens',logo:[]}],cache:s.cache},p=>press(p,'ArrowUp').then(()=>p.waitForTimeout(500))),'game-day')}
await shot(await home({cwPoster:true},p=>press(p,'ArrowDown')),'continue-watching');
await shot(await home({appLab:'show'},p=>press(p,'ArrowRight','ArrowRight')),'app-labels');
await shot(await home({},p=>p.evaluate(()=>{const e=document.querySelector('#slide');go(e);item=slide();detail()})),'request');
await shot(await home({},page()),'launcher-settings');
await shot(await home({},page('pg:about')),'about');
const h=await home(),bg=(await h.screenshot()).toString('base64'),q=await x.newPage();
await q.addInitScript(()=>{const D=Date;window.Date=class extends D{constructor(...a){a.length?super(...a):super(2026,11,26,20,30)}};window.P={saved:()=>'{}',network:()=>'cable',inputs:()=>'[]',notes:()=>JSON.stringify({on:true,dev:false,list:[{key:'k',app:'Google Play Store',title:'Apps updated',text:'3 apps are up to date',icon:''}]})}});
await q.goto(A+'panel.html');await q.evaluate(s=>{document.documentElement.style.background=`url(data:image/png;base64,${s}) 0 0/100% 100%`;show();enter()},bg);await q.waitForTimeout(700);await shot(q,'quick-settings');
await b.close()})()
