// Rows can be put in any order from Launcher settings, and every other setting stays as it was.
const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch(),x=await b.newContext({viewport:{width:1920,height:1080}});let bad=0;const R=(n,ok,q='')=>{if(!ok)bad++;console.log(ok?'ok ':'BAD',n,q)};const errs=[];
const open=async(extra={})=>{const p=await x.newPage();p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(extra=>{const js=(i,o)=>setTimeout(()=>reply(i,200,JSON.stringify(o),''),5),cw=u=>[...Array(8)].map((_,n)=>({id:`c:${u}:s:${n}`,lib:'s:1',guid:u+n,sid:'s',u,t:'Show '+n,s:'S1 E1 • x',d:'',at:0,len:20,pic:'',big:''}));
 const first=JSON.stringify({setup:true,token:'T',cwPoster:true,users:[{id:'u1',name:'Me',mine:true,on:true,token:'T'},{id:'u2',name:'Sam',on:true,token:'J'},{id:'u3',name:'Kid',on:false,token:'K'}],cache:{v:17,cw:{u1:cw('u1'),u2:cw('u2'),u3:cw('u3')},sgAt:Date.now(),sg:[1,2].map(n=>({id:'s:tv:'+n,t:'Suggestion '+n,s:'Series',d:'Text',big:''}))},...extra});
 window.Native={load:()=>localStorage.s||first,save:v=>localStorage.s=v,backup:v=>window.bk=v,restore:()=>'',device:()=>'d',homeOn:()=>true,inputs:()=>JSON.stringify([1,2].map(n=>({id:'h'+n,label:'HDMI '+n,state:0}))),log(){},toast(){},apps:i=>js(i,[...Array(9)].map((_,n)=>({id:'a'+n,label:'App '+n,color:'#245',icon:''}))),logo(){},http(){}}},extra);
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(500);return p};
let p=await open();const k=async(...l)=>{for(const q of l){await p.evaluate(q=>press(q),q);await p.waitForTimeout(230)}},rows=()=>p.evaluate(()=>[...document.querySelectorAll('.sec h2')].map(h=>h.innerText.replace(/\s+/g,' ').replace('Continue watching Plex • ','')).join()),lst=()=>p.evaluate(()=>[...document.querySelectorAll('#set [data-a^="ro:"]')].map(b=>b.dataset.a.slice(3)).join());
R('starts as before',await rows()==='Your apps,Me,Sam,Inputs',await rows());
await p.evaluate(()=>{act({dataset:{a:'set'}});});await p.waitForTimeout(300);await p.screenshot({path:OUT+'r-main.png'});await p.evaluate(()=>openPage('rows'));await p.waitForTimeout(300);
R('lists the rows on screen',await lst()==='apps,u1,u2,inp',await lst());
await k('ArrowDown','ArrowDown','OK');await p.screenshot({path:OUT+'r-up.png'});await k('ArrowUp','ArrowUp','ArrowUp');await p.screenshot({path:OUT+'r-top.png'});await k('OK');
R('Sam goes first',await rows()==='Sam,Your apps,Me,Inputs',await rows());R('still on the moved row',await p.evaluate(()=>cur.dataset.a)==='ro:u2');
await k('OK','ArrowDown','Back');R('Back puts it back',await lst()==='u2,apps,u1,inp'&&await rows()==='Sam,Your apps,Me,Inputs',await lst());
await k('ArrowDown','ArrowDown','ArrowDown','OK','ArrowUp','ArrowUp','OK');R('Inputs can move too',await rows()==='Sam,Inputs,Your apps,Me',await rows());
await k('Back','Back');await p.evaluate(()=>home());await p.waitForTimeout(500);await p.screenshot({path:OUT+'r-home.png'});R('Home starts on the first row',(await p.evaluate(()=>lastId)).startsWith('c:u2'));
R('nothing is cut off on the first row',await p.evaluate(()=>{const c=cur.getBoundingClientRect(),h=cur.closest('.sec').querySelector('h2').getBoundingClientRect(),g=document.querySelector('#hero').getBoundingClientRect();return c.bottom<=innerHeight&&h.top>g.top+80}));
const seen=[];for(let i=0;i<4;i++){seen.push(await p.evaluate(()=>rowKey(cur.closest('.r'))+(cur.getBoundingClientRect().bottom<=innerHeight?'':' CUT')));await k('ArrowDown');await p.waitForTimeout(250)}R('moves down through the new order',seen.join('|').replace(/Continue watching Plex • /g,'')==='Sam|Inputs|Your apps|Me',seen.join('|'));
await p.evaluate(()=>{S.users[2].on=true;save();draw()});R('a profile switched on later shows at its own place',await rows()==='Sam,Inputs,Your apps,Kid,Me',await rows());
await p.evaluate(()=>{S.users[1].on=false;draw();S.users[1].on=true;draw()});R('a profile switched off and on keeps its place',await rows()==='Sam,Inputs,Your apps,Kid,Me',await rows());
await p.evaluate(()=>{go(byId('c:u1:s:2'));press('Menu')});await p.waitForTimeout(250);R('hold OK offers it',await p.evaluate(()=>$('#menu').innerText.includes('Move this row')));await p.evaluate(()=>act({dataset:{a:'mrow'}}));await p.waitForTimeout(250);await k('ArrowUp','ArrowUp','ArrowUp','ArrowUp','OK','Back','Back');R('and moves that row',await rows()==='Me,Sam,Inputs,Your apps,Kid',await rows());
R('back on the home screen',await p.evaluate(()=>!stack.length));
await p.close();p=await open();R('kept after a restart',await rows()==='Me,Sam,Inputs,Your apps,Kid',await rows());R('other settings kept',await p.evaluate(()=>S.cwPoster&&S.token==='T'&&S.users.length===3));
await p.evaluate(()=>{backup()});R('in the backup',await p.evaluate(()=>JSON.parse(bk).prefs.rows?.join())==='u1,sport,u2,inp,apps,u3',await p.evaluate(()=>JSON.parse(bk).prefs.rows));
await p.evaluate(()=>localStorage.removeItem('s'));await p.close();p=await open({plexFirst:true});R('the old First row setting still counts',await rows()==='Me,Sam,Your apps,Inputs',await rows());
await p.evaluate(()=>{localStorage.removeItem('s')});await p.close();p=await open({users:[{id:'u1',name:'Me',mine:true,on:true,token:'T'}],rows:['inp','apps']});R('a new profile lands under the apps',await rows()==='Inputs,Your apps,Continue watching Plex',await rows());
console.log(bad,'bad; errors',errs);await b.close()})()
