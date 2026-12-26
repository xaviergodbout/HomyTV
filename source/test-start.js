// Homy TV starts on the first app, even when the apps arrive after Continue watching.
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch(),p=await b.newPage();const errs=[];p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(()=>{const js=(i,o,ms)=>setTimeout(()=>reply(i,200,JSON.stringify(o),''),ms);window.Native={load:()=>JSON.stringify({setup:true,token:'T',users:[{id:'u1',name:'Me',mine:true,on:true,token:'T'}],cache:{v:15,cw:{u1:[1,2,3].map(n=>({id:'c:u1:s:'+n,lib:'s:1',guid:'g'+n,sid:'s',u:'u1',t:'Show '+n,s:'S1',d:'',at:0,len:20,pic:'',big:''}))},sgAt:Date.now(),sg:[{id:'s:tv:1',t:'T',s:'',d:'',big:''}]}}),save(){},backup(){},restore:()=>'',device:()=>'d',homeOn:()=>true,inputs:()=>'[]',log(){},toast(){},apps:i=>js(i,[1,2,3].map(n=>({id:'a'+n,label:'App '+n,color:'#245',icon:''})),1500),logo(){},http(){}}});
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(700);const a=await p.evaluate(()=>lastId);await p.waitForTimeout(1500);const z=await p.evaluate(()=>lastId+' '+$('#home').classList.contains('dn'));
console.log(z==='a1 false'&&!errs.length?'ok':'BAD','first',a,'then',z,errs);await b.close()})()
