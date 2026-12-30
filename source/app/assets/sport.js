/* Game days. On the day a team you follow plays, the game is the first suggestion. Settings: Suggestions, Sport.
   Schedules: the NHL's own site, ESPN's public scoreboard for NFL, MLB and NBA, and HockeyTech, the stats service of the PWHL and the LHJMQ.
   HockeyTech's keys are the public ones that the leagues' own websites use. None of these services is promised to stay the same, so a league that stops answering just shows nothing. */
const LG={nhl:['NHL','Hockey'],lhjmq:['LHJMQ','Junior hockey, Québec and Maritimes'],pwhl:['PWHL','Women’s hockey'],nfl:['NFL','Football'],mlb:['MLB','Baseball'],nba:['NBA','Basketball']};
const ESPN={nfl:'football/nfl',mlb:'baseball/mlb',nba:'basketball/nba'},HT={pwhl:'446521baf8c38984',lhjmq:'f1aa699db3d81487'};
/* Only ESPN sends team colours. A team that isn't here gets a neutral one. */
const TINT={nhl:{ANA:'f47a38',BOS:'c98a06',BUF:'003087',CAR:'cc0000',CBJ:'002654',CGY:'c8102e',CHI:'cf0a2c',COL:'6f263d',DAL:'006847',DET:'ce1126',EDM:'041e42',FLA:'c8102e',LAK:'3a3d40',MIN:'154734',MTL:'af1e2d',NJD:'ce1126',NSH:'c98a06',NYI:'00539b',NYR:'0038a8',OTT:'c52032',PHI:'f74902',PIT:'a87b00',SEA:'1c6f7c',SJS:'006d75',STL:'002f87',TBL:'002868',TOR:'00205b',UTA:'3f6f96',VAN:'00205b',VGK:'8a6f3e',WPG:'041e42',WSH:'c8102e'},
 pwhl:{1:'173f35',2:'3b2a7a',3:'862633',4:'00797c',5:'a6192e',6:'0067b9',8:'0c5256',9:'0f4777'},
 lhjmq:{1:'00205b',3:'8a6d1d',5:'00563f',8:'0b2545',9:'c8102e',10:'0b3c8c',11:'9d1c24',13:'0b3b8c',14:'b5121b',15:'0f5132',16:'b5121b',17:'9a7400',18:'003a70',60:'0a3a82'}};
/* A game that runs past midnight still belongs to the evening before. */
const sportDay=()=>{const d=new Date(Date.now()-3*36e5);return`${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`};
const teamKey=t=>t.lg+':'+t.id,follows=(lg,id)=>S.teams.some(t=>t.lg===lg&&t.id===String(id));
const getJson=async(u,ms=12000)=>{const r=await http('GET',u,{},'',ms);return r.status===200?r.json():null};
const htUrl=(lg,view)=>`https://lscluster.hockeytech.com/feed/?feed=modulekit&key=${HT[lg]}&view=${view}&client_code=${lg}&fmt=json&lang=${LANG}`;
/* ESPN has a second version of each logo, for dark backgrounds. HockeyTech's scoreboard links to small logos, and the big ones are one folder up. */
const espnLogos=u=>u?[u.replace('/500/scoreboard/','/500-dark/').replace(/\/500\//,'/500-dark/'),u]:[],htLogos=u=>u?[...new Set([u.replace('/50x50/','/'),u])]:[];
const tidy=s=>String(s||'').trim();

/* ---- the teams of a league, for the settings ---- */
async function leagueTeams(lg){
 let l=null;
 if(lg==='nhl'){const j=await getJson('https://api-web.nhle.com/v1/standings/now');l=j&&j.standings&&j.standings.map(t=>({id:t.teamAbbrev.default,name:LANG==='fr'&&t.teamName.fr||t.teamName.default,logo:[t.teamLogoDark,t.teamLogo].filter(Boolean)}))}
 else if(ESPN[lg]){const j=await getJson(`https://site.api.espn.com/apis/site/v2/sports/${ESPN[lg]}/teams?limit=60`);l=j&&j.sports?.[0]?.leagues?.[0]?.teams?.map(({team:t})=>({id:String(t.id),name:t.displayName,logo:espnLogos(t.logos?.[0]?.href)}))}
 else{const j=await getJson(htUrl(lg,'teamsbyseason'));l=j&&j.SiteKit?.Teamsbyseason?.map(t=>({id:String(t.id),name:[tidy(t.nickname),tidy(t.city)].every(Boolean)?`${tidy(t.city)} ${tidy(t.nickname)}`:tidy(t.name),logo:htLogos(t.team_logo_url)}))}
 return l&&l.length?l.sort((a,b)=>a.name.localeCompare(b.name)):null}

/* ---- live scores: {a, h: goals or points, n: period, k: kind of period, c: time left, brk: true between two periods} ----
   k is '' for a normal period, or OT, SO (shootout), HALF, and Top, Mid, Bot or End for baseball. c is '' when the league gives no time. */
const clockText=c=>/^0*:?0*[.:]?0+$/.test(c||'0')?'':String(c).replace(/^0(\d:)/,'$1');
async function nhlScores(day){
 const j=await getJson('https://api-web.nhle.com/v1/score/'+day,8000);if(!j||!j.games)return null;
 return Object.fromEntries(j.games.map(g=>{const p=g.periodDescriptor||{},c=g.clock||{},on=/LIVE|CRIT/.test(g.gameState);
  return['g:nhl:'+g.id,{state:/OFF|FINAL/.test(g.gameState)?'post':on?'in':'pre',live:on&&g.awayTeam.score!==undefined?{a:+g.awayTeam.score,h:+g.homeTeam.score,n:p.number||g.period||1,k:/OT|SO/.test(p.periodType)?p.periodType:'',c:clockText(c.timeRemaining),brk:!!c.inIntermission}:undefined}]}))}
function espnLive(lg,c){
 const s=c.status||{},t=s.type||{},v=w=>+(c.competitors.find(x=>x.homeAway===w)?.score||0),n=s.period||1,q=/^(Top|Mid|Middle|Bot|Bottom|End)\b/i.exec(t.shortDetail||t.detail||'');
 return{a:v('away'),h:v('home'),n,k:lg==='mlb'?(q?{t:'Top',m:'Mid',b:'Bot',e:'End'}[q[1][0].toLowerCase()]:''):/HALFTIME/.test(t.name)?'HALF':n>4?'OT':'',c:lg==='mlb'?'':clockText(s.displayClock),brk:/END_PERIOD/.test(t.name)}}
const htLive=g=>({a:+g.VisitorGoals||0,h:+g.HomeGoals||0,n:+g.Period||1,k:/SO|TB/i.test(g.PeriodNameShort)?'SO':/OT|PR/i.test(g.PeriodNameShort)||+g.Period>3?'OT':'',c:clockText(g.GameClock),brk:g.Intermission==='1'});
/* The period in words. short is for the pill next to the counter. */
function period(g,short){
 const{n,k,c,brk}=g.live,fr=LANG==='fr',nth=i=>fr?i+(i===1?'re':'e'):i+(i===1?'st':i===2?'nd':i===3?'rd':'th'),four=/nfl|nba/.test(g.lg),nf=four&&n===1?'1er':nth(n);
 if(g.lg==='mlb'){if(!k)return fr?nth(n)+' manche':nth(n)+' inning';return fr?({Top:'Début de la ',Mid:'Milieu de la ',Bot:'Fin de la ',End:'Après la '})[k]+nth(n)+(short?'':' manche'):`${k} ${nth(n)}`}
 if(k==='HALF')return fr?'Mi-temps':'Halftime';if(k==='SO')return fr?'Tirs de barrage':'Shootout';
 const name=k==='OT'?(fr?'Prolongation':short?'OT':'Overtime'):short?(fr?nf:nth(n)):(fr?nf:nth(n))+(four?(fr?' quart':' quarter'):(fr?' période':' period'));
 // Between periods the NHL counts down to the next one. The others stay at 0:00.
 if(brk&&!four)return(fr?'Entracte':'Intermission')+(c?(short?' • ':', ')+c+(short?'':fr?' avant la reprise':' to go'):'');
 if(!c)return k==='OT'?name:(fr?(four?'Fin du ':'Fin de la '):'End of ')+name;
 return name+(short?' • '+c:fr?`, ${c} à jouer`:`, ${c} left`)}

/* ---- today's games: {id, lg, at, venue, state, tv, a: visitors, h: home} ---- */
const record=(...n)=>n.every(x=>x!==undefined&&x!=='')?n.join('-'):'';
async function leagueGames(lg,day){
 if(lg==='nhl'){
  const j=await getJson('https://api-web.nhle.com/v1/schedule/'+day);if(!j||!j.gameWeek)return null;
  const l=(j.gameWeek.find(d=>d.date===day)?.games||[]).filter(g=>follows(lg,g.awayTeam.abbrev)||follows(lg,g.homeTeam.abbrev)),rec={};
  if(l.length)for(const t of(await getJson('https://api-web.nhle.com/v1/standings/now'))?.standings||[])rec[t.teamAbbrev.default]=record(t.wins,t.losses,t.otLosses);
  const live=l.some(g=>/LIVE|CRIT/.test(g.gameState))&&await nhlScores(day).catch(()=>null)||{};
  const side=t=>({id:t.abbrev,code:t.abbrev,name:t.commonName?.default||t.abbrev,city:t.placeName?.default||'',rec:rec[t.abbrev]||'',logo:[t.darkLogo,t.logo].filter(Boolean),tint:TINT.nhl[t.abbrev]});
  return l.map(g=>({id:`g:${lg}:${g.id}`,lg,at:g.gameScheduleState==='TBD'?0:Date.parse(g.startTimeUTC),venue:g.venue?.default||'',state:/PPD|CNCL|SUSP/.test(g.gameScheduleState)?'off':/OFF|FINAL/.test(g.gameState)?'post':/LIVE|CRIT/.test(g.gameState)?'in':'pre',
   tv:[...new Set((g.tvBroadcasts||[]).filter(b=>b.countryCode==='CA').map(b=>b.network))].sort((a,b)=>/RDS|TVA/.test(b)-/RDS|TVA/.test(a)),a:side(g.awayTeam),h:side(g.homeTeam),live:live['g:nhl:'+g.id]?.live}))}
 if(ESPN[lg]){
  const j=await getJson(`https://site.api.espn.com/apis/site/v2/sports/${ESPN[lg]}/scoreboard?dates=${day.replace(/-/g,'')}`);if(!j||!j.events)return null;
  const side=(c,w)=>{const q=c.competitors.find(x=>x.homeAway===w)||{},t=q.team||{};return{id:String(t.id),code:t.abbreviation||'',name:t.shortDisplayName||t.name||t.displayName||'',city:t.location||t.abbreviation||'',rec:(q.records||[]).find(r=>r.type==='total')?.summary||'',logo:espnLogos(t.logo),tint:t.color,tint2:t.alternateColor}};
  return j.events.filter(e=>e.competitions?.[0]?.competitors).map(e=>{const c=e.competitions[0],s=c.status?.type||e.status?.type||{};
   return{id:`g:${lg}:${e.id}`,lg,at:c.timeValid===false?0:Date.parse(e.date),venue:c.venue?.fullName||'',state:/POSTPONED|CANCELED|SUSPENDED/.test(s.name)?'off':s.state||'pre',tv:[],a:side(c,'away'),h:side(c,'home'),live:s.state==='in'?espnLive(lg,c):undefined}}).filter(g=>follows(lg,g.a.id)||follows(lg,g.h.id))}
 const j=await getJson(htUrl(lg,'scorebar'));if(!j||!Array.isArray(j.SiteKit?.Scorebar))return null;
 const side=(g,w)=>({id:String(g[w+'ID']),code:g[w+'Code'],name:tidy(g[w+'Nickname'])||tidy(g[w+'City']),city:tidy(g[w+'City']),rec:g[w+'Wins']===undefined?'':record(g[w+'Wins'],g[w+'RegulationLosses'],(+g[w+'OTLosses']||0)+(+g[w+'ShootoutLosses']||0)),logo:htLogos(g[w+'Logo']),tint:TINT[lg][g[w+'ID']]});
 return j.SiteKit.Scorebar.filter(g=>g.Date===day&&(follows(lg,g.VisitorID)||follows(lg,g.HomeID))).map(g=>({id:`g:${lg}:${g.ID}`,lg,at:g.TimeTbd==='1'?0:Date.parse(g.GameDateISO8601),venue:g.venue_name||'',
  state:/ppd|postpon|cancel|suspend/i.test(g.GameStatusString+g.GameStatusStringLong)?'off':g.GameStatus==='4'||/final/i.test(g.GameStatusString)?'post':g.GameStatus==='1'?'pre':'in',tv:[],a:side(g,'Visitor'),h:side(g,'Home'),live:g.GameStatus==='1'?undefined:htLive(g)}))}

/* ---- the PWHL on YouTube ---- */
const PWHLTV='UCNKUkQV2R0JKakyE1vuC1lQ',TIZEN='io.gh.reisxd.tizentube.cobalt';
const plain=s=>s.normalize('NFD').replace(/[\u0300-\u036f]/g,'').toLowerCase();
/* The channel's own news feed names its streams, like "PWHL: Hamilton Havoc at Montréal Victoire". The newest one of the last ten days that names the visitors first and then the home team is this game. */
async function findStream(g){
 for(const q of['playlist_id=UULV'+PWHLTV.slice(2),'channel_id='+PWHLTV]){
  const r=await http('GET','https://www.youtube.com/feeds/videos.xml?'+q,{Accept:'application/xml'},'',8000);if(r.status!==200)continue;
  const hit=[...new DOMParser().parseFromString(r.body,'text/xml').getElementsByTagName('entry')].map(e=>{const t=n=>e.getElementsByTagName(n)[0]?.textContent||'';return{id:t('yt:videoId'),t:plain(t('title')),at:Date.parse(t('published'))}})
   .filter(v=>{const a=v.t.indexOf(plain(g.a.name)),h=v.t.indexOf(plain(g.h.name));return/^[\w-]{11}$/.test(v.id)&&a>=0&&h>a&&Date.now()-v.at<864e6&&!/highlight|recap|faits saillants/.test(v.t)}).sort((a,b)=>b.at-a.at)[0];
  if(hit)return hit.id}
 return''}
/* TizenTube when it is on the TV, and YouTube's own app otherwise. */
const tubeApps=()=>[APPS.find(a=>a.id===TIZEN||/tizentube/i.test(a.id+a.label)),...['com.google.android.youtube.tv','com.google.android.youtube'].map(i=>APPS.find(a=>a.id===i))].filter(Boolean).map(a=>a.id);
/* Tuesday games are only on Prime Video in Canada this season, so they get no YouTube button unless a stream shows up anyway. */
const primeDay=g=>g.lg==='pwhl'&&g.at&&new Date(g.at).getDay()===2&&!g.yt;
/* The Telus box is on HDMI 1. An input that isn't answering still counts, because the box may be asleep. */
function telus(){let l=[];try{l=JSON.parse(N.inputs())}catch{}return l.find(i=>/hdmi[\s_-]*1(?!\d)/i.test(i.label))}

/* ---- refresh ---- */
let sporting=null,sportAgain=false;
function refreshGames(force){
 if(sporting){if(force)sportAgain=true;return sporting}
 return sporting=(async()=>{
  const day=sportDay(),was=S.cache.sport||{},who=S.teams.map(teamKey).sort().join();
  if(!S.spOn||!S.sgOn||!S.teams.length||(!force&&was.day===day&&was.who===who&&Date.now()-was.at<5e5))return;
  let ok=true;const old=was.day===day?was.list:[];
  const list=(await Promise.all([...new Set(S.teams.map(t=>t.lg))].map(async lg=>{
   let l=null;try{l=await leagueGames(lg,day)}catch(e){N.log('sport '+lg+' '+e)}
   if(!l){ok=false;return old.filter(g=>g.lg===lg)}
   if(lg==='pwhl')for(const g of l)if(/pre|in/.test(g.state))g.yt=await findStream(g).catch(()=>'')||old.find(o=>o.id===g.id)?.yt||'';
   return l}))).flat().sort((a,b)=>(a.at||9e15)-(b.at||9e15));
  // After a failure it is tried again a minute later, or when the home screen comes back.
  const now=slide()?.id;S.cache.sport={day,who,at:ok?Date.now():Date.now()-44e4,list};save();
  N.log('sport: '+(list.map(g=>`${g.lg} ${g.a.code}@${g.h.code} ${g.state}${g.yt?' yt':''}`).join(', ')||'no games')+(ok?'':' (a league didn’t answer)'));
  const i=sgs().findIndex(x=>x.id===now);si=i<0||idle0()?0:i;heroSig='';hero()
 })().catch(e=>N.log('sport '+e)).finally(()=>{sporting=null;if(sportAgain){sportAgain=false;refreshGames(true)}})}
/* While a followed team is playing and the home screen is up, the score is fetched every 20 seconds. Behind another app nothing is fetched. */
let scoring=false;
const underway=()=>S.spOn&&S.sgOn&&S.cache.sport?.day===sportDay()?S.cache.sport.list.filter(g=>gameOn(g)&&(g.state==='in'||g.at&&g.at<=Date.now())):[];
async function scores(){
 const l=underway();if(scoring||sporting||!visible||stack.length||!l.length)return;scoring=true;
 try{const day=sportDay(),got=Object.assign({},...await Promise.all([...new Set(l.map(g=>g.lg))].map(lg=>(lg==='nhl'?nhlScores(day):leagueGames(lg,day).then(r=>r&&Object.fromEntries(r.map(g=>[g.id,g])))).catch(()=>null))));
  const id=slide()?.id;let over=false;
  for(const g of S.cache.sport.list){const q=got[g.id];if(!q)continue;if(q.state!==g.state){over=true;g.state=q.state}g.live=q.live}
  if(over){save();const i=sgs().findIndex(x=>x.id===id);si=i<0?0:i}
  hero()}finally{scoring=false}}
setInterval(()=>scores(),20000);
/* Nobody has touched the remote since the page opened, so the game can take the first place. */
const idle0=()=>pressedAt<0&&!stack.length;

/* ---- as a suggestion ---- */
const gameTime=t=>{const d=new Date(t),h=d.getHours(),m=String(d.getMinutes()).padStart(2,'0');return LANG==='fr'?(S.h24?`${String(h).padStart(2,'0')}:${m}`:`${h} h${m==='00'?'':' '+m}`):S.h24?`${String(h).padStart(2,'0')}:${m}`:`${h%12||12}:${m} ${h<12?'AM':'PM'}`};
const gameWhen=g=>g.state==='in'?T('On now'):!g.at?T('Time to be confirmed'):`${T(new Date(g.at).getHours()>=17?'Tonight':'Today')}${LANG==='fr'?' à':','} ${gameTime(g.at)}`;
const gameOn=g=>/pre|in/.test(g.state)&&(!g.at||Date.now()<g.at+216e5);
function games(){
 const c=S.cache.sport;if(!S.spOn||!c||c.day!==sportDay())return[];
 return c.list.filter(g=>gameOn(g)&&(follows(g.lg,g.a.id)||follows(g.lg,g.h.id))).map(g=>{
  const tv=primeDay(g)?['Prime Video']:g.tv,on=tv.length?T(`On ${tv.length>1?tv.slice(0,-1).join(', ')+' and '+tv[tv.length-1]:tv[0]}.`):'',rec=g.a.rec&&g.h.rec?`${g.a.city} ${g.a.rec}, ${g.h.city} ${g.h.rec}.`:'';
  const t2=`${LANG==='fr'?'vs':'at'} ${g.h.name}`,v=g.state==='in'&&g.live,same=g.a.city===g.h.city,nm=q=>same||!q.city?q.name:q.city;
  // s is the line of the small view, s2 the one of the opened view, where the score has its own place. mark leaves out the clock, for the kept picture of the home screen.
  return{id:g.id,game:g,label:v?'Live':'Game day',t:`${g.a.name} ${t2}`,t1:g.a.name,t2,live:!!v,
   s:v?`${nm(g.a)} ${v.a}, ${nm(g.h)} ${v.h} • ${period(g)}`:[T(LG[g.lg][0]),gameWhen(g),g.venue].filter(Boolean).join(' • '),s2:v?[T(LG[g.lg][0]),g.venue].filter(Boolean).join(' • '):'',
   mark:v?[v.a,v.h,v.n,v.k,v.brk].join():gameWhen(g),pill:v?`<span>${esc(g.a.code)} <b>${v.a}</b></span><span>–</span><span><b>${v.h}</b> ${esc(g.h.code)}</span><span>${esc(period(g,true))}</span>`:'',d:(v?[on||rec]:[rec,on]).filter(Boolean).join(' '),big:''}})}
/* The button per league. NFL, MLB, NBA and LHJMQ have none yet. */
const gameButton=g=>g.lg==='nhl'&&telus()?'Watch on Telus (HDMI1)':g.lg==='pwhl'&&tubeApps().length&&!primeDay(g)?'Watch on YouTube':'';
async function watchGame(g){
 const b=gameButton(g);if(!b)return;
 if(g.lg==='nhl'){const i=telus();return i?N.input(i.id):toast('This TV has no HDMI 1 input')}
 const yt=g.yt||await findStream(g).catch(()=>'');if(yt)g.yt=yt;else toast('The stream isn’t up yet. Opening the PWHL channel.');
 const u=yt?'https://www.youtube.com/watch?v='+yt:'https://www.youtube.com/channel/'+PWHLTV;
 if(!tubeApps().some(a=>X.open(a,u)))toast('YouTube couldn’t be opened')}

/* ---- the picture: both logos on their own colours ---- */
function shade(hex,hex2){
 const hsl=x=>{const[r,g,b]=[0,2,4].map(i=>parseInt(x.slice(i,i+2),16)/255),a=Math.max(r,g,b),i=Math.min(r,g,b),l=(a+i)/2,d=a-i;return[d?60*(a===r?((g-b)/d+6)%6:a===g?(b-r)/d+2:(r-g)/d+4):0,d?d/(1-Math.abs(2*l-1)):0,l]},ok=x=>/^[0-9a-f]{6}$/i.test(x||'');
 // White or black says little about a team, so its second colour goes first then.
 let c=ok(hex)?hsl(hex):null;if((!c||c[2]>.85||c[2]<.06)&&ok(hex2)){const q=hsl(hex2);if(q[2]<=.85&&q[2]>=.06)c=q}if(!c)c=[218,.3,.35];
 const l=Math.min(.42,Math.max(.31,c[2]));return[1,.6,.3].map(k=>`hsl(${c[0].toFixed()} ${(Math.min(c[1],.85)*100).toFixed()}% ${(l*k*100).toFixed()}%)`)}
/* Many logos come with a wide empty border, which made them look small on the TV. This cuts the border off.
   A page can only measure a picture it may read: an SVG is fetched as text for that, and other pictures need the server's permission. Without it, the logo is used as it came. */
const trimmed={};
const loadPic=(src,cors)=>new Promise((ok,no)=>{const i=new Image();if(cors)i.crossOrigin='anonymous';i.onload=()=>ok(i);i.onerror=no;i.src=src});
async function trim(u){
 if(trimmed[u])return trimmed[u];
 try{
  let i;if(/\.svg($|\?)/.test(u)){const r=await http('GET',u,{Accept:'image/svg+xml'},'',6000);if(r.status!==200||!/<svg/i.test(r.body))return u;i=await loadPic('data:image/svg+xml;charset=utf-8,'+encodeURIComponent(r.body))}else i=await loadPic(u,true);
  const w=i.naturalWidth||960,h=i.naturalHeight||640,box=(k)=>{const c=document.createElement('canvas');c.width=Math.max(1,Math.round(w*k));c.height=Math.max(1,Math.round(h*k));const x=c.getContext('2d',{willReadFrequently:true});x.drawImage(i,0,0,c.width,c.height);return[c,x]};
  const[c,x]=box(240/Math.max(w,h)),d=x.getImageData(0,0,c.width,c.height).data;let l=c.width,t=c.height,r=-1,b=-1;
  for(let q=0,y=0;y<c.height;y++)for(let v=0;v<c.width;v++,q+=4)if(d[q+3]>24){if(v<l)l=v;if(v>r)r=v;if(y<t)t=y;if(y>b)b=y}
  if(r<0)return u;l=Math.max(0,l-1);t=Math.max(0,t-1);r=Math.min(c.width,r+2);b=Math.min(c.height,b+2);
  // Drawn again from the original, large enough to stay sharp on a 4K screen.
  const sx=w/c.width,sy=h/c.height,cw=(r-l)*sx,ch=(b-t)*sy,k=720/Math.max(cw,ch),o=document.createElement('canvas');o.width=Math.round(cw*k);o.height=Math.round(ch*k);const oc=o.getContext('2d');oc.imageSmoothingQuality='high';oc.drawImage(i,-l*sx*k,-t*sy*k,w*k,h*k);
  return trimmed[u]=o.toDataURL('image/png')}
 catch(e){return u}}
let artN=0;
function gameArt(g){
 const e=document.createElement('div'),n=++artN,stops=c=>c.map((q,i)=>`<stop offset="${[0,.55,1][i]}" stop-color="${q}"/>`).join('');e.className='gm';
 e.innerHTML=`<svg viewBox="0 -60 1370 780" preserveAspectRatio="none"><defs><radialGradient id="ga${n}" gradientUnits="userSpaceOnUse" cx="799" cy="250" r="430">${stops(shade(g.a.tint,g.a.tint2))}</radialGradient><radialGradient id="gh${n}" gradientUnits="userSpaceOnUse" cx="1090" cy="250" r="430">${stops(shade(g.h.tint,g.h.tint2))}</radialGradient></defs><path d="M0-60h1370v780H0z" fill="url(#ga${n})"/><path d="M997.500-60H1370V720H835z" fill="url(#gh${n})"/><path d="M997.500-60h5L840 720h-5z" fill="#fff" opacity=".55"/></svg>`;
 // Each logo has a second address. If both fail, the team's letters take its place.
 const logo=(t,c)=>new Promise(ok=>{const l=[...t.logo],i=new Image();i.alt='';i.className=c;
  const next=async()=>{const u=l.shift();if(u)i.src=await trim(u);else{const b=document.createElement('b');b.className=c;b.textContent=t.code;i.replaceWith(b);ok()}};
  i.onload=()=>ok();i.onerror=next;e.append(i);next()});
 return[e,Promise.race([Promise.all([logo(g.a,'ga'),logo(g.h,'gh')]),new Promise(r=>setTimeout(r,4000))])]}

/* ---- settings ---- */
let lgOpen='nhl',tmOpen='',TEAMS=null;
const teamPic=t=>`<i class="ico tm${/assets\.nhle\.com/.test(t.logo?.[0])?' wide-edge':''}">${t.logo&&t.logo[0]?`<img src="${esc(t.logo[0])}" data-alt="${esc(t.logo[1]||'')}" alt="">`:''}</i>`;
document.addEventListener('error',e=>{const i=e.target;if(i.tagName!=='IMG'||!i.closest('.tm'))return;const a=i.dataset.alt;if(a&&i.src!==a){i.dataset.alt='';i.src=a}else i.style.visibility='hidden'},true);
const teamLine=t=>{const g=games().find(x=>x.game.lg===t.lg&&(x.game.a.id===t.id||x.game.h.id===t.id));return T(LG[t.lg][0])+' • '+(g?gameWhen(g.game):T('No game today'))};
const SPORT={
 sport:['Sport',()=>tog('t:spOn','Show on home screen','On the day your team plays',S.spOn)+(S.spOn?head('Your teams')+S.teams.map(t=>row('tmp:'+teamKey(t),t.name,teamLine(t),CHEV,teamPic(t))).join('')+row('pg:league','Add a team','',CHEV,'<i class="ico"><svg viewBox="0 0 24 24"><path d="M12 5v14M5 12h14"/></svg></i>'):'')],
 league:['Add a team',()=>head('Choose a league')+Object.entries(LG).map(([k,[n,s]])=>row('lgp:'+k,n,s,CHEV)).join('')],
 tms:[()=>LG[lgOpen][0],()=>TEAMS===null?note('Loading the teams…')+row('back','Back'):!TEAMS.length?note('The teams didn’t load. Go back and try again.')+row('back','Back'):TEAMS.map(t=>tog('tm:'+t.id,t.name,'',follows(lgOpen,t.id),teamPic(t))).join('')],
 tmd:[()=>S.teams.find(t=>teamKey(t)===tmOpen)?.name||'',()=>{const t=S.teams.find(t=>teamKey(t)===tmOpen);return t?note(teamLine(t))+row('tmx','Remove team'):row('back','Back')}]};
async function openLeague(lg){
 lgOpen=lg;const c=S.cache.teams||(S.cache.teams={}),k=lg+LANG,h=c[k];TEAMS=h?h.list:null;openPage('tms');if(h&&Date.now()-h.at<864e5)return;
 const l=await leagueTeams(lg).catch(e=>{N.log('teams '+e);return null});if(l){c[k]={at:Date.now(),list:l};save()}
 if(lgOpen!==lg||(h&&!l))return;const f=cur&&cur.dataset.a;TEAMS=l||[];if(page==='tms'&&stack[stack.length-1]==='set')settings(f)}
/* The NHL gives its team names in both languages. */
async function renameTeams(){
 const l=S.teams.some(t=>t.lg==='nhl')&&await leagueTeams('nhl').catch(()=>null);if(!l)return;
 for(const t of S.teams){const n=t.lg==='nhl'&&l.find(q=>q.id===t.id);if(n)t.name=n.name}save();if(stack[stack.length-1]==='set'&&/^(sg|sport|tmd)$/.test(page))settings(cur&&cur.dataset.a)}
/* Turning a team on or off changes the home screen behind the settings right away. */
function teamsChanged(){save();heroSig='';hero();if(S.teams.length)refreshGames(true)}
function flipTeam(id){
 const t=TEAMS.find(t=>t.id===id);if(!t)return;
 S.teams=follows(lgOpen,id)?S.teams.filter(q=>!(q.lg===lgOpen&&q.id===id)):[...S.teams,{lg:lgOpen,id,name:t.name,logo:t.logo}];
 settings('tm:'+id);teamsChanged()}
function dropTeam(){S.teams=S.teams.filter(t=>teamKey(t)!==tmOpen);page=trail.pop();settings.back=true;settings('pg:league');teamsChanged()}
