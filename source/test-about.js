// Launcher settings > About Homy TV: logo, name, version and date.
const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();let bad=0;const R=(n,ok,q='')=>{if(!ok)bad++;console.log(ok?'ok ':'BAD',n,q)},errs=[];
const p=await b.newPage({viewport:{width:1280,height:720}});p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(()=>{const js=(i,o,s=200)=>setTimeout(()=>reply(i,s,JSON.stringify(o),''),5);window.Native={backup(){},restore:()=>'',load:()=>JSON.stringify({setup:true,token:'',users:[],sgOn:false}),save(){},device:()=>'d',homeOn:()=>true,inputs:()=>'[]',log(){},toast(){},apps:i=>js(i,[{id:'a',label:'Plex',color:'#245',icon:'x'}]),logo:i=>js(i,{},0),http:i=>js(i,{},404)}});
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(600);const k=async(...l)=>{for(const q of l){await p.evaluate(q=>press(q),q);await p.waitForTimeout(250)}};
await p.evaluate(()=>{page='main';trail=[];settings()});for(let i=0;i<13;i++)await k('ArrowDown');R('last in the list',await p.evaluate(()=>cur.dataset.a)==='pg:about');await p.screenshot({path:OUT+'a-main.png'});await k('OK');await p.waitForTimeout(200);
const t=await p.evaluate(()=>[document.querySelector('.abt').innerText,VERSION,document.querySelector('.abt img').naturalWidth]),v=require('fs').readFileSync(__dirname+'/app/apktool.yml','utf8').match(/versionName: (.*)/)[1];
R('name, version and date',t[0].includes('Homy TV')&&t[0].includes('Version '+v)&&/\w+ \d+, 20\d\d/.test(t[0]),JSON.stringify(t[0]));R('logo',t[2]>0,t[2]);await p.screenshot({path:OUT+'a-about.png'});
await k('OK');R('Back returns to its row',await p.evaluate(()=>cur.dataset.a)==='pg:about');console.log(bad,'bad; errors',errs);await b.close()})()
