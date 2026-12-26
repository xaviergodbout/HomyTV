// Moving up and down must never scroll a row, in any combination of rows and positions.
const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();const p=await(await b.newContext({viewport:{width:1280,height:720}})).newPage();const errs=[];p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(()=>{const js=(i,o,s=200)=>setTimeout(()=>reply(i,s,JSON.stringify(o),''),5),cw=u=>[...Array(12)].map((_,n)=>({id:`c:${u}:s:${n}`,lib:'s:1',guid:u+n,sid:'s',u,t:'Show '+n,s:'S1 E1 • x',d:'',at:0,len:20,pic:'',big:''}));
 window.Native={load:()=>JSON.stringify({setup:true,token:'T',users:[{id:'u1',name:'Me',mine:true,on:true,token:'T'},{id:'u2',name:'Jess',on:true,token:'J'}],cache:{v:15,cw:{u1:cw('u1'),u2:cw('u2')},sgAt:Date.now(),sg:[1,2].map(n=>({id:'s:tv:'+n,t:'T'+n,s:'',d:'',big:''}))}}),save(){},backup(){},restore:()=>'',device:()=>'d',homeOn:()=>true,inputs:()=>JSON.stringify([1,2,3].map(n=>({id:'h'+n,label:'HDMI '+n,state:0}))),log(){},toast(){},apps:i=>js(i,[...Array(14)].map((_,n)=>({id:'a'+n,label:'App '+String.fromCharCode(65+n),color:'#245',icon:''}))),logo:i=>js(i,{},0),http:(i)=>js(i,{},0)}});
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(500);
const k=async(x,n=1,w=20)=>{for(;n--;){await p.evaluate(x=>press(x),x);await p.waitForTimeout(w)}},st=()=>p.evaluate(()=>({pos:[...document.querySelectorAll('.r')].map(r=>Math.round(r.scrollLeft)),on:lastId,vis:(q=>q.left>=0&&q.right<=innerWidth)(cur.getBoundingClientRect())}));
let bad=0,n=0;const rowOf=id=>id[0]==='a'?0:id.startsWith('c:u1')?1:id.startsWith('c:u2')?2:id[0]==='h'?3:-1;
let seed=7;const rnd=m=>(seed=(seed*1103515245+12345)%2147483648)%m;const mem={};
for(let i=0;i<60;i++){let s=await st();if(rowOf(s.on)>=0){await k(rnd(3)?'ArrowRight':'ArrowLeft',rnd(7),15);await p.waitForTimeout(550)}
 const a=await st();if(rowOf(a.on)>=0)mem[rowOf(a.on)]=a.on;await k(rnd(2)?'ArrowDown':'ArrowUp',1,0);await p.waitForTimeout(350);const z=await st();n++;
 const r=rowOf(z.on);if(String(a.pos)!==String(z.pos)||(r>=0&&!z.vis)||(r>=0&&mem[r]&&mem[r]!==z.on)){bad++;console.log('BAD',a,z,mem[r])}}
console.log(n+' moves,',bad,'bad');
// quick presses while a row is still gliding
await p.evaluate(()=>home());await k('ArrowRight',6,10);await k('ArrowDown',1,10);await k('ArrowRight',4,10);await k('ArrowUp',1,10);await p.waitForTimeout(800);const q=await st();console.log('fast presses: back on',q.on,'visible',q.vis);
await p.evaluate(()=>go(byId('h1')));await p.waitForTimeout(500);console.log('space under inputs',await p.evaluate(()=>Math.round(innerHeight-document.querySelector('.inp').getBoundingClientRect().bottom)),'of 720; errors',errs);await p.screenshot({path:OUT+'inputs.png'});await b.close()})()
