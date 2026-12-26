// Changing an app's icon: a built-in logo, another app's icon, your own picture from a phone, and back to the original.
const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright'),fs=require('fs'),http=require('http');
(async()=>{const b=await chromium.launch(),x=await b.newContext({viewport:{width:1280,height:720}});let bad=0;const R=(n,ok,q='')=>{if(!ok)bad++;console.log(ok?'ok ':'BAD',n,q)},errs=[];
const px='data:image/svg+xml,'+encodeURIComponent('<svg xmlns="http://www.w3.org/2000/svg" width="480" height="270"><rect width="480" height="270" fill="#264"/></svg>');
const p=await x.newPage();p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(px=>{const js=(i,o)=>setTimeout(()=>reply(i,200,JSON.stringify(o),''),5);window.calls=[];
 window.Extra={iconDir:()=>'file:///nowhere/',iconDrop:f=>calls.push('drop '+f),iconCopy:u=>'app-1.png',iconPage:l=>{calls.push('page '+l);return'http://192.168.1.20:41234/abcd2345'},iconPageEnd:()=>calls.push('end'),open:()=>true};
 window.Native={load:()=>localStorage.s||JSON.stringify({setup:true,sgOn:false,cwOn:false,inOn:false}),save:v=>localStorage.s=v,backup:v=>window.bk=v,restore:()=>'',device:()=>'d',homeOn:()=>true,inputs:()=>'[]',log(){},toast(){},launch:i=>calls.push('launch '+i),apps:i=>js(i,[...Array(9)].map((_,n)=>n%2?{id:'a'+n,label:'App '+n,color:'#245',icon:px}:{id:'a'+n,label:'App '+n,banner:px})),logo(){},http(){}}},px);
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(400);
const k=async(...l)=>{for(const q of l){await p.evaluate(q=>press(q),q);await p.waitForTimeout(60)}},open=async()=>{await p.evaluate(()=>{drop();go(byId('a1'));press('Menu')});await k('ArrowDown','ArrowDown','OK')},on=()=>p.evaluate(()=>cur.dataset.a||''),icon=()=>p.evaluate(()=>JSON.stringify(S.icon.a1||0));
await open();R('opens from the app menu',await p.evaluate(()=>stack.join())==='ico');await p.waitForTimeout(300);await p.screenshot({path:OUT+'i1.png'});
await k('ArrowDown');R('down reaches the first logo',await on()==='ib:youtube',await on());await k('ArrowDown','ArrowRight','ArrowRight');await p.screenshot({path:OUT+'i2.png'});
R('the selected one is on screen',await p.evaluate(()=>{const r=cur.getBoundingClientRect();return r.top>90&&r.bottom<innerHeight-26}));
let n=0;while(n++<40){const w=await on();await k('ArrowDown');if(await on()===w)break;if(!await p.evaluate(()=>{const r=cur.getBoundingClientRect();return r.top>90&&r.bottom<innerHeight-26})){R('off screen',false,await on());break}}
R('down goes through to the TV’s apps',(await on()).startsWith('ia:'),await on());await p.screenshot({path:OUT+'i3.png'});await k('OK');
R('another app’s icon is copied',(await icon()).includes('app-1.png'),await icon());await p.waitForTimeout(200);R('a missing file shows the original',await p.evaluate(()=>!byId('a1').innerHTML.includes('nowhere')));
await open();await k('ArrowDown','OK');R('YouTube logo saved',await icon()==='{"b":"youtube"}');R('the old file is removed',await p.evaluate(()=>calls.includes('drop app-1.png')));R('on the home screen',await p.evaluate(()=>!stack.length&&lastId==='a1'&&byId('a1').innerHTML.includes('icons/youtube.svg')));
await p.waitForTimeout(300);await p.screenshot({path:OUT+'i4.png'});await k('OK');R('still opens the same app',await p.evaluate(()=>calls.at(-1))==='launch a1');
await open();await k('OK');R('QR screen',await p.evaluate(()=>stack.join())==='ico,snd');await p.screenshot({path:OUT+'i5.png'});await p.evaluate(()=>calls.length=0);await k('Back');R('Back closes the phone page',await p.evaluate(()=>calls.join())==='end'&&await on()==='isend');
await k('OK');await p.evaluate(()=>{calls.length=0;onHide()});R('leaving closes the phone page',await p.evaluate(()=>calls.join())==='end');
await k('OK');await p.evaluate(()=>onIcon('own-5.png'));R('own picture saved',await icon()==='{"f":"own-5.png"}');R('closed again',await p.evaluate(()=>!stack.length));
await p.evaluate(()=>backup());R('in the backup',await p.evaluate(()=>JSON.parse(bk).prefs.icon.a1.f)==='own-5.png');
await open();await k('ArrowRight','OK');R('original back',await icon()==='0');
R('a stray picture is dropped',await p.evaluate(()=>{calls.length=0;onIcon('own-6.png');return calls.join()})==='drop own-6.png');
// every logo file is there and draws
R('all logos draw',await p.evaluate(async()=>{const r=await Promise.all(LOGOS.map(l=>new Promise(ok=>{const i=new Image;i.onload=()=>ok('');i.onerror=()=>ok(l[0]);i.src='icons/'+l[0]+'.svg'})));return r.filter(Boolean).join()})==='');
// phone page
let got=null;const sv=http.createServer((q,r)=>{if(q.method==='POST'){const l=[];q.on('data',d=>l.push(d)).on('end',()=>{got=Buffer.concat(l);r.end('ok')})}else{r.setHeader('content-type','text/html; charset=utf-8');r.end(fs.readFileSync(__dirname+'/app/assets/send.html','utf8').replace(/{{app}}/g,'SmartTube'))}}).listen(0);await new Promise(r=>setTimeout(r,100));
const f=await (await b.newContext({viewport:{width:390,height:844},deviceScaleFactor:2,hasTouch:true,isMobile:true})).newPage();f.on('pageerror',e=>errs.push(String(e)));await f.goto('http://127.0.0.1:'+sv.address().port+'/abc');await f.screenshot({path:OUT+'f1.png'});
await f.setInputFiles('#f',__dirname+'/app/res/mipmap-xhdpi-v4/icon.png');await f.waitForTimeout(300);await f.screenshot({path:OUT+'f2.png'});await f.click('#send');await f.waitForTimeout(500);await f.screenshot({path:OUT+'f3.png'});
R('phone sends a 640 x 360 PNG',got&&got.toString('latin1',1,4)==='PNG'&&got.readUInt32BE(16)===640&&got.readUInt32BE(20)===360,got&&got.length);sv.close();
console.log(bad,'bad; errors',errs);await b.close()})()
