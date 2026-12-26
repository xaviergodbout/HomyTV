// The gear and screensaver buttons, and catching up once the network is there.
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch(),x=await b.newContext({viewport:{width:1280,height:720}});let bad=0;const R=(n,ok,q='')=>{if(!ok)bad++;console.log(ok?'ok ':'BAD',n,q)},errs=[];
const p=await x.newPage();p.on('pageerror',e=>errs.push(String(e)));await p.addInitScript(()=>{window.calls=[];window.google=false;
 window.Extra={up:()=>calls.push('up'),iconPageEnd(){},googleHome:()=>google,panel:()=>calls.push('panel'),screensaver:()=>calls.push('saver')};
 window.Native={load:()=>JSON.stringify({setup:true,token:'T',users:[{id:'u1',name:'Me',mine:true,on:true,token:'T'}]}),save(){},backup(){},restore:()=>'',device:()=>'d',homeOn:()=>true,settings:()=>calls.push('google panel'),inputs:()=>'[]',log(){},toast(){},apps:i=>setTimeout(()=>reply(i,200,JSON.stringify([{id:'a0',label:'App',color:'#245',icon:''}]),''),5),logo(){},http(i){calls.push('http');setTimeout(()=>reply(i,0,'',''),5)}}});
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(600);const k=async(...l)=>{for(const q of l){await p.evaluate(q=>press(q),q);await p.waitForTimeout(60)}},c=()=>p.evaluate(()=>calls.splice(0).filter(x=>x!=='http').join()),on=()=>p.evaluate(()=>cur.dataset.a);
R('start picture is let go',(await c()).includes('up'));
await p.evaluate(()=>{google=true;act($('[data-a=tvset]'));google=false});R('Google’s panel while its home app is on',await c()==='google panel');
await p.evaluate(()=>{go($('#ic [data-a=tvset]'));press('OK')});R('and Homy TV’s once that is off',await c()==='panel');await p.evaluate(()=>{go($('#ic [data-a=saver]'));press('OK')});R('screensaver button',await c()==='saver');
await p.waitForTimeout(500);const n=await p.evaluate(async()=>{calls.length=0;dispatchEvent(new Event('online'));await new Promise(r=>setTimeout(r,1500));return calls.filter(x=>x==='http').length});R('fetches again when the network comes up',n>0,n);
await p.evaluate(()=>act({dataset:{a:'set'}}));R('Launcher settings still opens its own page',await p.evaluate(()=>$('#set h2').textContent)==='Launcher settings');
console.log(bad,'bad; errors',errs);await b.close()})()
