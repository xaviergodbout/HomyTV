// The three biggest releases of the month come first, following the person's rules.
const {chromium}=require('playwright');
(async()=>{const b=await chromium.launch();let bad=0;
for(const streamOnly of[true,false]){const p=await b.newPage();const errs=[];p.on('pageerror',e=>errs.push(String(e)));
await p.addInitScript(streamOnly=>{const day=n=>new Date(Date.now()-n*864e5).toISOString().slice(0,10),js=(i,o,s=200)=>setTimeout(()=>reply(i,s,JSON.stringify(o),'c=1'),5);window.logs=[];
 const T=[// id,type,title,popularity,facts
 [1,'tv','Old Hit New Season',900,{seasons:[{seasonNumber:1,airDate:'2022-01-01'},{seasonNumber:3,airDate:day(9)}],st:1}],[2,'movie','Cinema Only',950,{releaseDate:day(6)}],[3,'movie','Now At Home',700,{releaseDate:day(100),releases:{results:[{iso_3166_1:'US',release_dates:[{type:4,release_date:day(5)+'T00:00:00.000Z'}]}]},st:1}],
 [4,'tv','Talk Show',2000,{g:[10767],seasons:[{seasonNumber:1,airDate:day(3)}],st:1}],[5,'tv','Anime',1500,{g:[16],l:'ja',seasons:[{seasonNumber:1,airDate:day(3)}],st:1}],[6,'tv','Popular But Old',1900,{seasons:[{seasonNumber:2,airDate:day(200)}],st:1}],[7,'tv','Brand New Show',600,{seasons:[{seasonNumber:1,airDate:day(12)}],st:1}],[8,'movie','Coming Soon',1800,{releaseDate:day(-9),st:1}],[9,'movie','Small Film',20,{releaseDate:day(4),st:1}]];
 const item=([id,ty,t,pop,f])=>({id,mediaType:ty,[ty==='tv'?'name':'title']:t,popularity:pop,genreIds:f.g||[],originalLanguage:f.l||'en',backdropPath:'/x',overview:'',releaseDate:f.releaseDate});
 window.Native={load:()=>JSON.stringify({setup:true,token:'T',seerr:'http://seerr',forMe:false,newOn:false,holOn:false,qcOn:false,streamOnly,users:[],cache:{cw:{},sg:[]}}),save(){},backup(){},restore:()=>'',device:()=>'d',homeOn:()=>true,inputs:()=>'[]',log(x){logs.push(x)},toast(){},apps:i=>js(i,[{id:'a',label:'A',color:'#245',icon:''}]),logo:i=>js(i,{},0),
 http:(i,m,u)=>{if(u.includes('/auth/plex'))return js(i,{});if(u.includes('trending'))return js(i,{results:u.endsWith('=1')?T.filter(x=>x[0]!==9).map(item):[]});if(u.includes('/discover/movies'))return js(i,{results:[item(T[8])]});if(u.includes('/discover/'))return js(i,{results:[]});
  const q=u.match(/\/(tv|movie)\/(\d+)$/),x=q&&T.find(x=>x[0]==q[2]);if(x)return js(i,{...x[4],popularity:x[3],voteCount:100,originalLanguage:x[4].l||'en',watchProviders:x[4].st?['CA','US'].map(c=>({iso_3166_1:c,flatrate:[{}]})):[]});js(i,{},404)}}},streamOnly);
await p.goto('file://'+__dirname+'/app/assets/home.html');await p.waitForTimeout(2500);const r=await p.evaluate(()=>[S.cache.sg.slice(0,5).map(x=>`${x.t} [${x.label||'-'}; ${x.s}]`),logs.filter(l=>/month|suggest/.test(l))]);
const w=streamOnly?['Old Hit New Season','Now At Home','Brand New Show']:['Old Hit New Season','Cinema Only','Now At Home'],ok=w.every(t=>r[0].slice(0,3).some(x=>x.startsWith(t)))&&!errs.length;if(!ok)bad++;console.log(ok?'ok ':'BAD','streaming only',streamOnly,r,errs)}
console.log(bad,'bad');await b.close()})()
