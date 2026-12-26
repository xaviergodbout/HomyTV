// App labels: hide, show on hover (only on the selected app), or show.
const OUT=require('fs').mkdtempSync(require('os').tmpdir()+'/homytv-')+'/';
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();let bad=0;const R=(n,ok,q='')=>{if(!ok)bad++;console.log(ok?'ok ':'BAD',n,q)},errs=[];
const p=await b.newPage({viewport:{width:1280,height:720}});p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(()=>{
 const pic=(t,w,h,c)=>'data:image/svg+xml,'+encodeURIComponent(`<svg xmlns="http://www.w3.org/2000/svg" width="${w}" height="${h}"><rect width="100%" height="100%" fill="${c}"/><text x="50%" y="55%" fill="#fff" font-size="40" text-anchor="middle">${t}</text></svg>`);
 const js=(i,o,s=200)=>setTimeout(()=>reply(i,s,JSON.stringify(o),''),5);
 window.Native={backup(){},restore:()=>'',load:()=>localStorage.t||JSON.stringify({setup:true,token:'',users:[],sgOn:false}),save:s=>{localStorage.t=s},device:()=>'d',homeOn:()=>true,inputs:()=>JSON.stringify([{id:'h1',label:'HDMI 1',state:0}]),log(){},toast(){},open(){},
  apps:i=>js(i,['Plex','Netflix','Crave','A very long application name','Spotify','Moonlight','YouTube'].map((l,n)=>({id:'a'+n,label:l,color:'#245',icon:pic(l[0],90,90,'#467'),banner:n%3?pic(l,320,180,'#734'):''}))),logo:i=>js(i,{},0),http:i=>js(i,{},404)};
});
const load=async()=>{await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(700)},k=async(...l)=>{for(const q of l){await p.evaluate(q=>press(q),q);await p.waitForTimeout(260)}};
const st=()=>p.evaluate(()=>{const a=[...document.querySelectorAll('#pad .app')];return{mode:S.appLab,saved:JSON.parse(localStorage.t||'{}').appLab,n:a.length,seen:a.filter(e=>{const l=e.querySelector('.lab');return l&&getComputedStyle(l).opacity==='1'}).map(e=>e.querySelector('.lab').textContent),on:cur.getAttribute('aria-label'),h:Math.round(a[0].closest('.sec').offsetHeight),low:Math.round(Math.max(...a.map(e=>e.getBoundingClientRect().bottom))),inputs:Math.round(document.querySelector('.inp').getBoundingClientRect().top)}});
await load();let q=await st();const h0=q.h;R('hidden to begin with, as before',q.seen.length===0&&q.mode==='hide');await p.screenshot({path:OUT+'l-hide.png'});
const set=async(...x)=>{await p.evaluate(()=>{drop();page='apps';trail=['main'];settings('lab')});await k(...x)},val=()=>p.textContent('[data-a=lab] em');
await set('ArrowLeft');R('left at the start stays',await val()==='Hide');await k('ArrowRight');R('right: on hover',await val()==='Show on hover');await p.screenshot({path:OUT+'l-set.png'});await k('Back','Back');
await p.evaluate(()=>go(document.querySelector('.app')));await k('ArrowRight');q=await st();R('only the selected app',q.seen.join()===q.on&&q.saved==='hover',q.seen);const h1=q.h;R('room for one line',h1>h0&&h1-h0<40,h1-h0);await p.screenshot({path:OUT+'l-hover.png'});
await k('ArrowRight');q=await st();R('follows the selection, nothing moves',q.seen.join()===q.on&&q.h===h1);
await p.evaluate(()=>go(document.querySelector('.inp')));await p.waitForTimeout(260);q=await st();R('none while another row is selected',q.seen.length===0);
await set('OK');R('OK: show',await val()==='Show');await k('ArrowRight');R('right at the end stays',await val()==='Show');await k('Back','Back');await p.evaluate(()=>go(document.querySelector('.app')));await k('ArrowRight');q=await st();R('all of them',q.seen.length===q.n&&q.h===h1);await p.screenshot({path:OUT+'l-show.png'});
for(let z=0;z<4;z++){await p.evaluate(z=>{S.size={...S.size,app:z};sizes();go(cur,true)},z);await p.waitForTimeout(350);q=await st();R('fits on screen, size '+z,q.low<720,q.low)}
await p.evaluate(()=>{S.size={...S.size,app:1};sizes();lift('a2')});await p.waitForTimeout(400);q=await st();R('moving: only the lifted app',q.seen.join()==='Crave',q.seen);
const c=await p.evaluate(()=>{const f=e=>{const r=e.getBoundingClientRect();return r.top+r.height/2},m=document.querySelector('.mv');return Math.abs(f(m.querySelector('.ch'))-f(m.querySelector('.pic')))});R('arrows at the middle of the picture',c<3,c);await p.screenshot({path:OUT+'l-move.png'});await k('Back');
await load();q=await st();R('kept after a restart',q.mode==='show'&&q.seen.length===q.n);await set('OK');R('and around to hide',await val()==='Hide');await k('Back','Back');q=await st();R('as it was',q.h===h0&&!q.seen.length);
console.log(bad,'bad; errors',errs);await b.close()})()
