const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright'),jsQR=require('jsqr'),{PNG}=require('pngjs');
(async()=>{const b=await chromium.launch();for(const mode of['strong','short','nostrong']){const p=await(await b.newContext({viewport:{width:1920,height:1080}})).newPage();const errs=[];p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(mode=>{const js=(i,o,s=200)=>setTimeout(()=>reply(i,s,JSON.stringify(o),''),5);window.linked=false;
 window.Native={load:()=>'{}',save(){},backup(){},restore:()=>'',device:()=>'1b9d6bcd-bbfd-4b2d-9b5d-ab8dfbbd4bed',homeOn:()=>true,inputs:()=>'[]',log(){},toast(){},apps:i=>js(i,[]),logo:i=>js(i,{},0),
 http:(i,m,u)=>{if(m==='POST'&&u.endsWith('/pins'))return js(i,{id:1,code:'YHV7'});if(u.endsWith('strong=true'))return mode==='nostrong'?js(i,{},500):js(i,{id:2,code:'abcdefghij0123456789klmno'});
  if(u.endsWith('/pins/'+(mode==='strong'?2:1))&&linked)return js(i,{authToken:'T'});if(u.includes('/pins/'))return js(i,{authToken:null});if(u.endsWith('/user'))return js(i,{uuid:'u1'});if(u.endsWith('/home/users'))return js(i,{users:[{uuid:'u1',title:'Me'}]});js(i,{},404)}}},mode);
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(800);const f=OUT+`${mode}.png`;await p.screenshot({path:f});const i=PNG.sync.read(require('fs').readFileSync(f)),r=jsQR(new Uint8ClampedArray(i.data),i.width,i.height);
console.log(mode,'scans as',r&&r.data);await p.evaluate(()=>{linked=true});await p.waitForTimeout(3200);console.log('  linked, now on step',await p.evaluate(()=>step),errs)}
await b.close()})()
