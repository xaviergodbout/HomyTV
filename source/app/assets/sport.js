/* Game days. On the day a team you follow plays, the game is the first suggestion. Settings: Suggestions, Sport.
   Sports today: a row with the games of whole leagues or single teams, chosen apart from those. Settings: Sports today.
   Schedules: the NHL's own site, ESPN's public scoreboard for NFL, MLB and NBA, and HockeyTech, the stats service of the PWHL and the LHJMQ.
   HockeyTech's keys are the public ones that the leagues' own websites use. None of these services is promised to stay the same, so a league that stops answering just shows nothing. */
const LG={nhl:['NHL','Hockey'],iihf:['IIHF','World Juniors'],lhjmq:['LHJMQ','Junior hockey, Québec and Maritimes'],pwhl:['PWHL','Women’s hockey'],nfl:['NFL','Football'],mlb:['MLB','Baseball'],nba:['NBA','Basketball']};
/* IIHF: the tournaments by the number the IIHF gives them, with their first and last day. Only the World Juniors' numbers are known so far. Add the others here once they are. */
const IIHF=[[781,'World Juniors','2026-12-26','2027-01-05'],[786,'World Juniors','2027-12-26','2028-01-05']];
/* Country: English, French, flag. The flags are in the flags folder. */
const LAND={CAN:['Canada','Canada','ca'],USA:['United States','États-Unis','us'],CZE:['Czechia','Tchéquie','cz'],SWE:['Sweden','Suède','se'],FIN:['Finland','Finlande','fi'],SUI:['Switzerland','Suisse','ch'],SVK:['Slovakia','Slovaquie','sk'],GER:['Germany','Allemagne','de'],LAT:['Latvia','Lettonie','lv'],NOR:['Norway','Norvège','no'],DEN:['Denmark','Danemark','dk'],AUT:['Austria','Autriche','at'],SLO:['Slovenia','Slovénie','si'],KAZ:['Kazakhstan','Kazakhstan','kz'],HUN:['Hungary','Hongrie','hu'],UKR:['Ukraine','Ukraine','ua'],FRA:['France','France','fr'],GBR:['Great Britain','Grande-Bretagne','gb'],ITA:['Italy','Italie','it'],JPN:['Japan','Japon','jp']};
const landName=c=>LAND[c]?LAND[c][LANG==='fr'?1:0]:'',landFlag=c=>LAND[c]?[`flags/${LAND[c][2]}.svg`]:[];
const ESPN={nfl:'football/nfl',mlb:'baseball/mlb',nba:'basketball/nba'},HT={pwhl:'446521baf8c38984',lhjmq:'f1aa699db3d81487'};
/* Only ESPN sends team colours. A team that isn't here gets a neutral one. */
const TINT={nhl:{ANA:'f47a38',BOS:'c98a06',BUF:'003087',CAR:'cc0000',CBJ:'002654',CGY:'c8102e',CHI:'cf0a2c',COL:'6f263d',DAL:'006847',DET:'ce1126',EDM:'041e42',FLA:'c8102e',LAK:'3a3d40',MIN:'154734',MTL:'af1e2d',NJD:'ce1126',NSH:'c98a06',NYI:'00539b',NYR:'0038a8',OTT:'c52032',PHI:'f74902',PIT:'a87b00',SEA:'1c6f7c',SJS:'006d75',STL:'002f87',TBL:'002868',TOR:'00205b',UTA:'3f6f96',VAN:'00205b',VGK:'8a6f3e',WPG:'041e42',WSH:'c8102e'},
 pwhl:{1:'173f35',2:'3b2a7a',3:'862633',4:'00797c',5:'a6192e',6:'0067b9',8:'0c5256',9:'0f4777'},
 lhjmq:{1:'00205b',3:'8a6d1d',5:'00563f',8:'0b2545',9:'c8102e',10:'0b3c8c',11:'9d1c24',13:'0b3b8c',14:'b5121b',15:'0f5132',16:'b5121b',17:'9a7400',18:'003a70',60:'0a3a82'}};
/* A game that runs past midnight still belongs to the evening before. */
const sportDay=()=>{const d=new Date(Date.now()-3*36e5);return`${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`};
const dayAt=t=>{const d=new Date(t-3*36e5);return`${d.getFullYear()}-${String(d.getMonth()+1).padStart(2,'0')}-${String(d.getDate()).padStart(2,'0')}`};
/* The name of the league, or of the tournament. Two countries meet on neutral ice, so it is "vs" there. */
const eventName=g=>T(g.ev||LG[g.lg][0]),versus=g=>LANG==='fr'||g.lg==='iihf'?'vs':'at';
const teamKey=t=>t.lg+':'+t.id,follows=(lg,id)=>S.teams.some(t=>t.lg===lg&&t.id===String(id));
/* The row has its own choice: S.stAll holds the leagues that show every game, S.stTeams the single teams. A league in stAll keeps its teams for when that is switched off again. */
const inRow=(lg,id)=>S.stAll.includes(lg)||S.stTeams.some(t=>t.lg===lg&&t.id===String(id)),rowGame=g=>inRow(g.lg,g.a.id)||inRow(g.lg,g.h.id);
const rowLeagues=()=>Object.keys(LG).filter(k=>S.stAll.includes(k)||S.stTeams.some(t=>t.lg===k));
/* The games to fetch: those for the suggestions, those for the row, or both. */
const sugOn=()=>S.spOn&&S.sgOn,wants=(lg,id)=>(sugOn()&&follows(lg,id))||(S.stOn&&inRow(lg,id));
const wantedLeagues=()=>[...new Set([...(sugOn()?S.teams.map(t=>t.lg):[]),...(S.stOn?rowLeagues():[])])];
const getJson=async(u,ms=12000)=>{const r=await http('GET',u,{},'',ms);return r.status===200?r.json():null};
const htUrl=(lg,view)=>`https://lscluster.hockeytech.com/feed/?feed=modulekit&key=${HT[lg]}&view=${view}&client_code=${lg}&fmt=json&lang=${LANG}`;
/* ESPN has a second version of each logo, for dark backgrounds. HockeyTech's scoreboard links to small logos, and the big ones are one folder up. */
const espnLogos=u=>u?[u.replace('/500/scoreboard/','/500-dark/').replace(/\/500\//,'/500-dark/'),u]:[],htLogos=u=>u?[...new Set([u.replace('/50x50/','/'),u])]:[];
const tidy=s=>String(s||'').trim();

/* ---- games on TV in French, which the leagues' data doesn't say ----
   2026-27, by the day and the first letters of the home team. LHJMQ: the list on chl.ca of 23 October 2026. PWHL: the Victoire's own calendar, in a copy of 14 October 2026; its games on Prime Video are left out. A game that moves to another day loses its button. Next season needs a new list. */
const ONTV={
 lhjmq:{'2026-12-30':'queb','2027-01-13':'rimo','2027-01-20':'chic','2027-01-27':'queb','2027-02-03':'queb','2027-02-04':'rouy','2027-02-06':'queb','2027-02-07':'sher','2027-02-10':'vald','2027-02-17':'blai','2027-02-24':'queb','2027-03-03':'rouy','2027-03-10':'queb'},
 pwhl:{RDS:['2027-01-03','2027-01-06','2027-01-10','2027-01-16','2027-01-20','2027-01-31','2027-02-12','2027-02-17','2027-02-20','2027-02-28','2027-03-12','2027-04-03','2027-04-07','2027-04-09','2027-04-18'],'Radio-Canada':['2027-01-23','2027-02-06','2027-03-21','2027-03-27']}};
const bare=s=>plain(String(s||'')).replace(/[^a-z]/g,'');
function frenchTv(lg,day,a,h){
 if(lg==='lhjmq'){const k=ONTV.lhjmq[day];return k&&bare(h.city).startsWith(k)?['TVA Sports']:[]}
 if(![a,h].some(t=>bare(t.city).startsWith('montreal')||bare(t.name)==='victoire'))return[];
 return Object.keys(ONTV.pwhl).filter(c=>ONTV.pwhl[c].includes(day))}
/* These switch to the Telus box: the NHL, the IIHF, and the games above. */
const onTelus=g=>/nhl|iihf/.test(g.lg)||(/lhjmq|pwhl/.test(g.lg)&&g.tv.length>0);

/* ---- IIHF, from the service behind iihf.com. It isn't promised to anyone either. ---- */
const iihfGet=p=>getJson('https://game-center-api.iihf.com/game-center/tournaments/'+p);
/* The countries of the tournament that is on or comes next. Before its schedule is out, those of the one before it. */
async function iihfTeams(){
 const day=sportDay(),next=IIHF.findIndex(t=>day<=t[3]),i=next<0?IIHF.length-1:next;let ok=false;
 for(const t of[IIHF[i],IIHF[i-1]].filter(Boolean)){
  const j=await iihfGet(t[0]+'/schedule');if(!j||!Array.isArray(j.games))continue;ok=true;
  const l=[...new Set(j.games.flatMap(g=>[g.homeTeamCode,g.guestTeamCode]))].filter(c=>LAND[c]);if(l.length)return l.map(c=>({id:c,name:landName(c),logo:landFlag(c)}))}
 return ok?[]:null}
/* Minutes played, as a number or as "34:12", into the period and the time left in it. The IIHF counts up over the whole game. Without the seconds there is no time left to show. */
function iihfClock(v,over,so){
 if(so)return{n:5,k:'SO',c:'',brk:false};
 const m=/^(\d{1,3})(?::(\d\d))?$/.exec(String(v??''));if(!m)return{n:0,k:over?'OT':'',c:null,brk:false};
 const s=m[1]*60+(+m[2]||0),n=s?Math.ceil(s/1200):1,left=n*1200-s,ot=over||n>3;
 return{n,k:ot?'OT':'',c:ot||m[2]===undefined?null:left?Math.floor(left/60)+':'+String(left%60).padStart(2,'0'):'',brk:false}}
let iihfNoted='';
async function iihfGames(day){
 const on=IIHF.filter(t=>day>=t[2]&&day<=t[3]);let out=[];
 for(const[id,ev]of on){
  const j=await iihfGet(id+'/schedule');if(!j||!Array.isArray(j.games))return null;
  // The first team named is the home team, as the IIHF writes it.
  const side=c=>({id:String(c||''),code:LAND[c]?c:'?',name:landName(c)||T('To be decided'),city:'',rec:'',logo:landFlag(c)});
  const l=j.games.filter(g=>{const t=Date.parse(g.dateTime);return t&&dayAt(t)===day&&(wants('iihf',g.homeTeamCode)||wants('iihf',g.guestTeamCode))});
  out=out.concat(await Promise.all(l.map(async g=>{
   const state=/^complete/i.test(g.status)?'post':/^inPlay/i.test(g.status)?'in':/postpone|cancel/i.test(g.status)?'off':'pre',at=g.dateToBeDecided?0:Date.parse(g.dateTime);
   const q={id:`g:iihf:${id}-${g.number}`,lg:'iihf',ev,at,venue:tidy(g.venue),state,tv:[],a:side(g.homeTeamCode),h:side(g.guestTeamCode),fin:state==='post'?final(g.homeScore,g.guestScore):undefined};
   if(state==='in'){
    const d=await iihfGet(`${id}/games/${g.number}`).catch(()=>null)||{},s=d.state||g,c=iihfClock(d.playedMinutes??s.playedMinutes,s.overtime,s.shootout);
    q.live={a:+(s.homeScore??g.homeScore)||0,h:+(s.guestScore??g.guestScore)||0,...c};
    // What the service really sends during a game, once per period, to check against.
    const w=g.number+'/'+c.n;if(w!==iihfNoted){iihfNoted=w;N.log('iihf live '+JSON.stringify({played:d.playedMinutes,state:s,periods:d.periodScores}).slice(0,500))}}
   return q})))}
 return out}

/* ---- the teams of a league, for the settings ---- */
async function leagueTeams(lg){
 let l=null;
 if(lg==='nhl'){const j=await getJson('https://api-web.nhle.com/v1/standings/now');l=j&&j.standings&&j.standings.map(t=>({id:t.teamAbbrev.default,name:LANG==='fr'&&t.teamName.fr||t.teamName.default,logo:[t.teamLogoDark,t.teamLogo].filter(Boolean)}))}
 else if(lg==='iihf')l=await iihfTeams();
 else if(ESPN[lg]){const j=await getJson(`https://site.api.espn.com/apis/site/v2/sports/${ESPN[lg]}/teams?limit=60`);l=j&&j.sports?.[0]?.leagues?.[0]?.teams?.map(({team:t})=>({id:String(t.id),name:t.displayName,logo:espnLogos(t.logos?.[0]?.href)}))}
 else{const j=await getJson(htUrl(lg,'teamsbyseason'));l=j&&j.SiteKit?.Teamsbyseason?.map(t=>({id:String(t.id),name:[tidy(t.nickname),tidy(t.city)].every(Boolean)?`${tidy(t.city)} ${tidy(t.nickname)}`:tidy(t.name),logo:htLogos(t.team_logo_url)}))}
 return l&&l.length?l.sort((a,b)=>a.name.localeCompare(b.name)):null}

/* ---- live scores: {a, h: goals or points, n: period, k: kind of period, c: time left, brk: true between two periods} ----
   k is '' for a normal period, or OT, SO (shootout), HALF, and Top, Mid, Bot or End for baseball. c is '' when the league gives no time. */
/* The score of a game that is over. */
const final=(a,h)=>a===undefined||a===''||h===undefined||h===''?undefined:{a:+a,h:+h};
const clockText=c=>/^0*:?0*[.:]?0+$/.test(c||'0')?'':String(c).replace(/^0(\d:)/,'$1');
async function nhlScores(day){
 const j=await getJson('https://api-web.nhle.com/v1/score/'+day,8000);if(!j||!j.games)return null;
 return Object.fromEntries(j.games.map(g=>{const p=g.periodDescriptor||{},c=g.clock||{},on=/LIVE|CRIT/.test(g.gameState);
  return['g:nhl:'+g.id,{state:/OFF|FINAL/.test(g.gameState)?'post':on?'in':'pre',live:on&&g.awayTeam.score!==undefined?{a:+g.awayTeam.score,h:+g.homeTeam.score,n:p.number||g.period||1,k:/OT|SO/.test(p.periodType)?p.periodType:'',c:clockText(c.timeRemaining),brk:!!c.inIntermission}:undefined,fin:/OFF|FINAL/.test(g.gameState)?final(g.awayTeam.score,g.homeTeam.score):undefined}]}))}
function espnLive(lg,c){
 const s=c.status||{},t=s.type||{},v=w=>+(c.competitors.find(x=>x.homeAway===w)?.score||0),n=s.period||1,q=/^(Top|Mid|Middle|Bot|Bottom|End)\b/i.exec(t.shortDetail||t.detail||'');
 return{a:v('away'),h:v('home'),n,k:lg==='mlb'?(q?{t:'Top',m:'Mid',b:'Bot',e:'End'}[q[1][0].toLowerCase()]:''):/HALFTIME/.test(t.name)?'HALF':n>4?'OT':'',c:lg==='mlb'?'':clockText(s.displayClock),brk:/END_PERIOD/.test(t.name)}}
const htLive=g=>({a:+g.VisitorGoals||0,h:+g.HomeGoals||0,n:+g.Period||1,k:/SO|TB/i.test(g.PeriodNameShort)?'SO':/OT|PR/i.test(g.PeriodNameShort)||+g.Period>3?'OT':'',c:clockText(g.GameClock),brk:g.Intermission==='1'});
/* The period in words. short is for the pill next to the counter. */
function period(g,short){
 const{n,k,c,brk}=g.live;if(!n)return k==='OT'?(LANG==='fr'?'Prolongation':short?'OT':'Overtime'):'';const fr=LANG==='fr',nth=i=>fr?i+(i===1?'re':'e'):i+(i===1?'st':i===2?'nd':i===3?'rd':'th'),four=/nfl|nba/.test(g.lg),nf=four&&n===1?'1er':nth(n);
 if(g.lg==='mlb'){if(!k)return fr?nth(n)+' manche':nth(n)+' inning';return fr?({Top:'Début de la ',Mid:'Milieu de la ',Bot:'Fin de la ',End:'Après la '})[k]+nth(n)+(short?'':' manche'):`${k} ${nth(n)}`}
 if(k==='HALF')return fr?'Mi-temps':'Halftime';if(k==='SO')return fr?'Tirs de barrage':'Shootout';
 const name=k==='OT'?(fr?'Prolongation':short?'OT':'Overtime'):short?(fr?nf:nth(n)):(fr?nf:nth(n))+(four?(fr?' quart':' quarter'):(fr?' période':' period'));
 // Between periods the NHL counts down to the next one. The others stay at 0:00.
 if(brk&&!four)return(fr?'Entracte':'Intermission')+(c?(short?' • ':', ')+c+(short?'':fr?' avant la reprise':' to go'):'');
 if(!c)return k==='OT'||c===null?name:(fr?(four?'Fin du ':'Fin de la '):'End of ')+name;
 return name+(short?' • '+c:fr?`, ${c} à jouer`:`, ${c} left`)}

/* ---- today's games: {id, lg, at, venue, state, tv, a: visitors, h: home} ---- */
const record=(...n)=>n.every(x=>x!==undefined&&x!=='')?n.join('-'):'';
async function leagueGames(lg,day){
 if(lg==='iihf')return iihfGames(day);
 if(lg==='nhl'){
  const j=await getJson('https://api-web.nhle.com/v1/schedule/'+day);if(!j||!j.gameWeek)return null;
  const l=(j.gameWeek.find(d=>d.date===day)?.games||[]).filter(g=>wants(lg,g.awayTeam.abbrev)||wants(lg,g.homeTeam.abbrev)),rec={};
  if(l.length)for(const t of(await getJson('https://api-web.nhle.com/v1/standings/now'))?.standings||[])rec[t.teamAbbrev.default]=record(t.wins,t.losses,t.otLosses);
  const live=l.some(g=>/LIVE|CRIT/.test(g.gameState))&&await nhlScores(day).catch(()=>null)||{};
  const side=t=>({id:t.abbrev,code:t.abbrev,name:t.commonName?.default||t.abbrev,city:t.placeName?.default||'',rec:rec[t.abbrev]||'',logo:[t.darkLogo,t.logo].filter(Boolean),tint:TINT.nhl[t.abbrev]});
  return l.map(g=>({id:`g:${lg}:${g.id}`,lg,at:g.gameScheduleState==='TBD'?0:Date.parse(g.startTimeUTC),venue:g.venue?.default||'',state:/PPD|CNCL|SUSP/.test(g.gameScheduleState)?'off':/OFF|FINAL/.test(g.gameState)?'post':/LIVE|CRIT/.test(g.gameState)?'in':'pre',
   tv:[...new Set((g.tvBroadcasts||[]).filter(b=>b.countryCode==='CA').map(b=>b.network))].sort((a,b)=>/RDS|TVA/.test(b)-/RDS|TVA/.test(a)),a:side(g.awayTeam),h:side(g.homeTeam),live:live['g:nhl:'+g.id]?.live,fin:/OFF|FINAL/.test(g.gameState)?final(g.awayTeam.score,g.homeTeam.score):undefined}))}
 if(ESPN[lg]){
  const j=await getJson(`https://site.api.espn.com/apis/site/v2/sports/${ESPN[lg]}/scoreboard?dates=${day.replace(/-/g,'')}`);if(!j||!j.events)return null;
  const side=(c,w)=>{const q=c.competitors.find(x=>x.homeAway===w)||{},t=q.team||{};return{id:String(t.id),code:t.abbreviation||'',name:t.shortDisplayName||t.name||t.displayName||'',city:t.location||t.abbreviation||'',rec:(q.records||[]).find(r=>r.type==='total')?.summary||'',logo:espnLogos(t.logo),tint:t.color,tint2:t.alternateColor}};
  return j.events.filter(e=>e.competitions?.[0]?.competitors).map(e=>{const c=e.competitions[0],s=c.status?.type||e.status?.type||{};
   return{id:`g:${lg}:${e.id}`,lg,at:c.timeValid===false?0:Date.parse(e.date),venue:c.venue?.fullName||'',state:/POSTPONED|CANCELED|SUSPENDED/.test(s.name)?'off':s.state||'pre',tv:[],a:side(c,'away'),h:side(c,'home'),live:s.state==='in'?espnLive(lg,c):undefined,fin:s.state==='post'?final(...['away','home'].map(w=>c.competitors.find(x=>x.homeAway===w)?.score)):undefined}}).filter(g=>wants(lg,g.a.id)||wants(lg,g.h.id))}
 const j=await getJson(htUrl(lg,'scorebar'));if(!j||!Array.isArray(j.SiteKit?.Scorebar))return null;
 const side=(g,w)=>({id:String(g[w+'ID']),code:g[w+'Code'],name:tidy(g[w+'Nickname'])||tidy(g[w+'City']),city:tidy(g[w+'City']),rec:g[w+'Wins']===undefined?'':record(g[w+'Wins'],g[w+'RegulationLosses'],(+g[w+'OTLosses']||0)+(+g[w+'ShootoutLosses']||0)),logo:htLogos(g[w+'Logo']),tint:TINT[lg][g[w+'ID']]});
 return j.SiteKit.Scorebar.filter(g=>g.Date===day&&(wants(lg,g.VisitorID)||wants(lg,g.HomeID))).map(g=>({g,a:side(g,'Visitor'),h:side(g,'Home')})).map(({g,a,h})=>({id:`g:${lg}:${g.ID}`,lg,at:g.TimeTbd==='1'?0:Date.parse(g.GameDateISO8601),venue:g.venue_name||'',
  state:/ppd|postpon|cancel|suspend/i.test(g.GameStatusString+g.GameStatusStringLong)?'off':g.GameStatus==='4'||/final/i.test(g.GameStatusString)?'post':g.GameStatus==='1'?'pre':'in',tv:frenchTv(lg,day,a,h),a,h,live:g.GameStatus==='1'?undefined:htLive(g),fin:g.GameStatus==='4'||/final/i.test(g.GameStatusString)?final(g.VisitorGoals,g.HomeGoals):undefined}))}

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
const primeDay=g=>g.lg==='pwhl'&&g.at&&new Date(g.at).getDay()===2&&!g.yt&&!g.tv.length;
/* The Telus box is on HDMI 1. An input that isn't answering still counts, because the box may be asleep. */
function telus(){let l=[];try{l=JSON.parse(N.inputs())}catch{}return l.find(i=>/hdmi[\s_-]*1(?!\d)/i.test(i.label))}

/* ---- refresh ---- */
let sporting=null,sportAgain=false;
function refreshGames(force){
 if(sporting){if(force)sportAgain=true;return sporting}
 return sporting=(async()=>{
  const day=sportDay(),was=S.cache.sport||{},lgs=wantedLeagues(),who=[...(sugOn()?S.teams.map(teamKey):[]),...(S.stOn?[...S.stAll,...S.stTeams.map(teamKey)].map(k=>'+'+k):[])].sort().join();
  if(!lgs.length||(!force&&was.day===day&&was.who===who&&Date.now()-was.at<5e5))return;
  let ok=true;const old=was.day===day?was.list:[];
  const list=(await Promise.all(lgs.map(async lg=>{
   let l=null;try{l=await leagueGames(lg,day)}catch(e){N.log('sport '+lg+' '+e)}
   if(!l){ok=false;return old.filter(g=>g.lg===lg)}
   if(lg==='pwhl')for(const g of l)if(/pre|in/.test(g.state))g.yt=await findStream(g).catch(()=>'')||old.find(o=>o.id===g.id)?.yt||'';
   return l}))).flat().sort((a,b)=>(a.at||9e15)-(b.at||9e15));
  // After a failure it is tried again a minute later, or when the home screen comes back.
  const now=slide()?.id;S.cache.sport={day,who,at:ok?Date.now():Date.now()-44e4,list};save();
  N.log('sport: '+(list.map(g=>`${g.lg} ${g.a.code}@${g.h.code} ${g.state}${g.yt?' yt':''}`).join(', ')||'no games')+(ok?'':' (a league didn’t answer)'));
  const i=sgs().findIndex(x=>x.id===now);si=i<0||idle0()?0:i;heroSig='';hero();if(stack.length)draw();else redraw()
 })().catch(e=>N.log('sport '+e)).finally(()=>{sporting=null;if(sportAgain){sportAgain=false;refreshGames(true)}})}
/* While a followed team is playing and the home screen is up, the score is fetched every 20 seconds. Behind another app nothing is fetched. */
let scoring=false;
const underway=()=>wantedLeagues().length&&S.cache.sport?.day===sportDay()?S.cache.sport.list.filter(g=>gameOn(g)&&(g.state==='in'||g.at&&g.at<=Date.now())):[];
async function scores(){
 const l=underway();if(scoring||sporting||!visible||stack.length||!l.length)return;scoring=true;
 try{const day=sportDay(),got=Object.assign({},...await Promise.all([...new Set(l.map(g=>g.lg))].map(lg=>(lg==='nhl'?nhlScores(day):leagueGames(lg,day).then(r=>r&&Object.fromEntries(r.map(g=>[g.id,g])))).catch(()=>null))));
  const id=slide()?.id;let over=false;
  for(const g of S.cache.sport.list){const q=got[g.id];if(!q)continue;if(q.state!==g.state){over=true;g.state=q.state}g.live=q.live;g.fin=q.fin}
  if(over){save();redraw();const i=sgs().findIndex(x=>x.id===id);si=i<0?0:i}
  hero();gameTexts()}finally{scoring=false}}
setInterval(()=>scores(),20000);
/* Nobody has touched the remote since the page opened, so the game can take the first place. */
const idle0=()=>pressedAt<0&&!stack.length;

/* ---- as a suggestion ---- */
const gameTime=t=>{const d=new Date(t),h=d.getHours(),m=String(d.getMinutes()).padStart(2,'0');return LANG==='fr'?(S.h24?`${String(h).padStart(2,'0')}:${m}`:`${h} h${m==='00'?'':' '+m}`):S.h24?`${String(h).padStart(2,'0')}:${m}`:`${h%12||12}:${m} ${h<12?'AM':'PM'}`};
const gameWhen=g=>g.state==='in'?T('On now'):!g.at?T('Time to be confirmed'):`${T(new Date(g.at).getHours()>=17?'Tonight':'Today')}${LANG==='fr'?' à':','} ${gameTime(g.at)}`;
const gameOn=g=>/pre|in/.test(g.state)&&(!g.at||Date.now()<g.at+216e5);
function games(){
 const c=S.cache.sport;if(!S.spOn||!S.sgOn||!c||c.day!==sportDay())return[];
 return c.list.filter(g=>gameOn(g)&&(follows(g.lg,g.a.id)||follows(g.lg,g.h.id))).map(g=>{
  const tv=primeDay(g)?['Prime Video']:g.tv,on=tv.length?T(`On ${tv.length>1?tv.slice(0,-1).join(', ')+' and '+tv[tv.length-1]:tv[0]}.`):'',rec=g.a.rec&&g.h.rec?`${g.a.city} ${g.a.rec}, ${g.h.city} ${g.h.rec}.`:'';
  const t2=`${versus(g)} ${g.h.name}`,v=g.state==='in'&&g.live,same=g.a.city===g.h.city,nm=q=>same||!q.city?q.name:q.city;
  // s is the line of the small view, s2 the one of the opened view, where the score has its own place. mark leaves out the clock, for the kept picture of the home screen.
  return{id:g.id,game:g,label:v?'Live':'Game day',t:`${g.a.name} ${t2}`,t1:g.a.name,t2,live:!!v,
   s:v?`${nm(g.a)} ${v.a}, ${nm(g.h)} ${v.h}${period(g)?' • '+period(g):''}`:[eventName(g),gameWhen(g),g.venue].filter(Boolean).join(' • '),s2:v?[eventName(g),g.venue].filter(Boolean).join(' • '):'',
   mark:v?[v.a,v.h,v.n,v.k,v.brk].join():gameWhen(g),pill:v?`<span>${esc(g.a.code)} <b>${v.a}</b></span><span>–</span><span><b>${v.h}</b> ${esc(g.h.code)}</span>${period(g,true)?`<span>${esc(period(g,true))}</span>`:''}`:'',d:(v?[on||rec]:[rec,on]).filter(Boolean).join(' '),big:''}})}
/* The button per league. NFL, MLB, NBA and LHJMQ have none yet. */
const gameButton=g=>g.state==='post'||g.state==='off'?'':onTelus(g)&&telus()?'Watch on Telus (HDMI1)':g.lg==='pwhl'&&tubeApps().length&&!primeDay(g)?'Watch on YouTube':'';
async function watchGame(g){
 const b=gameButton(g);if(!b)return;
 if(onTelus(g)){const i=telus();if(i)return N.input(i.id);if(g.lg!=='pwhl')return toast('This TV has no HDMI 1 input')}
 const yt=g.yt||await findStream(g).catch(()=>'');if(yt)g.yt=yt;else toast('The stream isn’t up yet. Opening the PWHL channel.');
 const u=yt?'https://www.youtube.com/watch?v='+yt:'https://www.youtube.com/channel/'+PWHLTV;
 if(!tubeApps().some(a=>X.open(a,u)))toast('YouTube couldn’t be opened')}

/* ---- the Sports today row ----
   Games that are on come first, then the ones still to play, then the ones that are over. In each group, the teams chosen one by one lead. */
function todays(){
 const c=S.cache.sport;if(!S.stOn||!c||c.day!==sportDay())return[];
 const at=g=>g.state==='in'?0:g.state==='pre'?1:g.state==='post'?2:3,mine=g=>[g.a.id,g.h.id].some(i=>follows(g.lg,i)||S.stTeams.some(t=>t.lg===g.lg&&t.id===String(i)))?0:1;
 return c.list.filter(g=>rowGame(g)&&!S.no.includes('t:'+g.id)).sort((x,y)=>at(x)-at(y)||mine(x)-mine(y)||(x.at||9e15)-(y.at||9e15)).map(g=>({id:'t:'+g.id,game:g,t:`${g.a.name} ${versus(g)} ${g.h.name}`}))}
/* The two lines under a card. A live or final score stands between the names. */
function gameLines(g){
 const v=g.state==='in'?g.live:g.state==='post'?g.fin:null,l=eventName(g),dots=(...q)=>q.filter(Boolean).map(esc).join(' • ');
 return[v?`${esc(g.a.name)} <b>${v.a}</b> – <b>${v.h}</b> ${esc(g.h.name)}`:`${esc(g.a.name)} ${versus(g)} ${esc(g.h.name)}`,
  g.state==='in'?`<i class="lv">${esc(T('Live'))}</i>${g.live&&period(g,true)?' • '+esc(period(g,true)):''}`:g.state==='post'?dots(T('Final'),l,g.venue):g.state==='off'?dots(T('Postponed'),l):dots(l,g.at?gameTime(g.at):T('Time to be confirmed'),g.venue)]}
/* Countries: each flag covers its half of the card, with no colour behind it. Flags with their mark on the left keep that side, and the others keep their middle. A place that isn't decided yet stays dark, with a question mark. */
const GREY=['#24262b','#1a1c20'],leftFlag=/us|cz|se|fi|sk|no|dk|si|kz/;let flagN=0;
function flagCard(g){
 const n='fl'+ ++flagN,f=(t,x,mid,q)=>{const c=LAND[t.code]?.[2];return c?`<g clip-path="url(#${n}${q})"><image href="flags/full/${c}.svg" x="${leftFlag.test(c)?x:mid}" width="240" height="180"/></g>`:''},no=(t,q)=>LAND[t.code]?'':`<span class="${q} no"><b>?</b></span>`;
 return`<svg viewBox="0 0 320 180" preserveAspectRatio="none"><clipPath id="${n}a"><path d="M0 0h182L138 180H0z"/></clipPath><clipPath id="${n}h"><path d="M182 0H320V180H138z"/></clipPath><path d="M0 0h320v180H0z" fill="${GREY[0]}"/><path d="M182 0H320V180H138z" fill="${GREY[1]}"/>${f(g.a,0,-24,'a')}${f(g.h,138,110,'h')}<path d="M179.500 0h5L140.500 180h-5z" fill="#0b0c0f"/></svg>${no(g.a,'q1')}${no(g.h,'q2')}`}
const gameCard=x=>{const g=x.game,c=t=>shade(t.tint,t.tint2)[0],side=(t,q)=>`<span class="${q}"><b>${esc(t.code)}</b></span>`;
 return`<button class="card gc" data-id="${esc(x.id)}" data-a="gt"><span class="pic">${g.lg==='iihf'?flagCard(g):`<svg viewBox="0 0 320 180" preserveAspectRatio="none"><path d="M0 0h320v180H0z" fill="${c(g.a)}"/><path d="M182 0H320V180H138z" fill="${c(g.h)}"/><path d="M181 0h2.500L139.500 180H137z" fill="#fff" opacity=".55"/></svg>${side(g.a,'q1')}${side(g.h,'q2')}`}</span><span class="lab" data-u></span></button>`};
/* Scores change every 20 seconds. Only the text is written again, so the row itself stays as it is. */
function gameTexts(){
 const l=todays();for(const e of document.querySelectorAll('#pad .gc')){const x=l.find(x=>x.id===e.dataset.id);if(!x)continue;
  const[a,b]=gameLines(x.game),h=`${a}<small>${b}</small>`,q=e.querySelector('.lab');if(q._h!==h){q._h=h;q.innerHTML=h}
  if(x.game.lg!=='iihf')[['.q1',x.game.a],['.q2',x.game.h]].forEach(([s,t])=>rowLogo(e.querySelector(s),t))}}
/* Logos are prepared one after the other, because a whole league can be thirty of them. The team's letters show when none of its addresses work, and the next refresh tries again. */
const small={};let logoLine=Promise.resolve();
function rowLogo(e,t){
 const k=t.logo.join('|'),put=u=>{const i=new Image();i.alt='';i.src=u;e.replaceChildren(i)};if(e.firstChild.tagName==='IMG')return;
 if(small[k]&&small[k]!=='wait')return put(small[k]);if(!k)return e.classList.add('no');
 if(!small[k]){small[k]='wait';logoLine=logoLine.then(async()=>{
  let ok='';for(const u of t.logo){const r=await trim(u,300);if(await loadPic(r).then(()=>1,()=>0)){ok=r;break}}
  if(ok)small[k]=ok;else{delete small[k];rowLogo.bad[k]=Date.now()}
  for(const q of document.querySelectorAll('#pad .gc span[data-k]'))if(q.dataset.k===k){if(ok){const i=new Image();i.alt='';i.src=ok;q.replaceChildren(i)}else q.classList.add('no')}})}
 e.dataset.k=k}
rowLogo.bad={};
/* OK on a card does what the button of a game slide does. */
function openGame(g){
 if(gameButton(g))return watchGame(g);
 const tv=primeDay(g)?['Prime Video']:g.tv;toast(g.state==='post'?'This game is over':g.state==='off'?'This game is postponed':tv.length?`On ${tv.length>1?tv.slice(0,-1).join(', ')+' and '+tv[tv.length-1]:tv[0]}.`:'Homy TV can’t open this game yet')}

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
async function trim(u,max=720){
 if(!/^https?:/.test(u))return u;
 const key=max===720?u:max+u;if(trimmed[key])return trimmed[key];
 try{
  let i;if(/\.svg($|\?)/.test(u)){const r=await http('GET',u,{Accept:'image/svg+xml'},'',6000);if(r.status!==200||!/<svg/i.test(r.body))return u;i=await loadPic('data:image/svg+xml;charset=utf-8,'+encodeURIComponent(r.body))}else i=await loadPic(u,true);
  const w=i.naturalWidth||960,h=i.naturalHeight||640,box=(k)=>{const c=document.createElement('canvas');c.width=Math.max(1,Math.round(w*k));c.height=Math.max(1,Math.round(h*k));const x=c.getContext('2d',{willReadFrequently:true});x.drawImage(i,0,0,c.width,c.height);return[c,x]};
  const[c,x]=box(240/Math.max(w,h)),d=x.getImageData(0,0,c.width,c.height).data;let l=c.width,t=c.height,r=-1,b=-1;
  for(let q=0,y=0;y<c.height;y++)for(let v=0;v<c.width;v++,q+=4)if(d[q+3]>24){if(v<l)l=v;if(v>r)r=v;if(y<t)t=y;if(y>b)b=y}
  if(r<0)return u;l=Math.max(0,l-1);t=Math.max(0,t-1);r=Math.min(c.width,r+2);b=Math.min(c.height,b+2);
  // Drawn again from the original, large enough to stay sharp on a 4K screen.
  const sx=w/c.width,sy=h/c.height,cw=(r-l)*sx,ch=(b-t)*sy,k=max/Math.max(cw,ch),o=document.createElement('canvas');o.width=Math.round(cw*k);o.height=Math.round(ch*k);const oc=o.getContext('2d');oc.imageSmoothingQuality='high';oc.drawImage(i,-l*sx*k,-t*sy*k,w*k,h*k);
  return trimmed[key]=o.toDataURL('image/png')}
 catch(e){return u}}
let artN=0;
function gameArt(g){
 const e=document.createElement('div'),n=++artN,dark=g.lg==='iihf',stops=c=>c.map((q,i)=>`<stop offset="${[0,.55,1][i]}" stop-color="${q}"/>`).join('');e.className='gm';
 e.innerHTML=`<svg viewBox="0 -60 1370 780" preserveAspectRatio="none"><defs><radialGradient id="ga${n}" gradientUnits="userSpaceOnUse" cx="799" cy="250" r="430">${stops(shade(g.a.tint,g.a.tint2))}</radialGradient><radialGradient id="gh${n}" gradientUnits="userSpaceOnUse" cx="1090" cy="250" r="430">${stops(shade(g.h.tint,g.h.tint2))}</radialGradient></defs><path d="M0-60h1370v780H0z" fill="${dark?'#1d1f24':`url(#ga${n})`}"/><path d="M997.500-60H1370V720H835z" fill="${dark?'#121317':`url(#gh${n})`}"/><path d="M997.500-60h5L840 720h-5z" fill="#fff" opacity=".55"/></svg>`;
 // Each logo has a second address. If both fail, the team's letters take its place.
 const logo=(t,c)=>new Promise(ok=>{const l=t.logo.map(u=>u.replace(/^flags\//,'flags/round/')),i=new Image();i.alt='';i.className=c;
  const next=async()=>{const u=l.shift();if(u)i.src=await trim(u);else{const b=document.createElement('b');b.className=c;b.textContent=t.code;i.replaceWith(b);ok()}};
  i.onload=()=>ok();i.onerror=next;e.append(i);next()});
 return[e,Promise.race([Promise.all([logo(g.a,'ga'),logo(g.h,'gh')]),new Promise(r=>setTimeout(r,4000))])]}

/* ---- settings ---- */
let lgOpen='nhl',tmOpen='',TEAMS=null;
const teamPic=t=>`<i class="ico tm${/assets\.nhle\.com/.test(t.logo?.[0])?' wide-edge':''}">${t.logo&&t.logo[0]?`<img src="${esc(t.logo[0])}" data-alt="${esc(t.logo[1]||'')}" alt="">`:''}</i>`;
document.addEventListener('error',e=>{const i=e.target;if(i.tagName!=='IMG'||!i.closest('.tm'))return;const a=i.dataset.alt;if(a&&i.src!==a){i.dataset.alt='';i.src=a}else i.style.visibility='hidden'},true);
const teamLine=t=>{const g=games().find(x=>x.game.lg===t.lg&&(x.game.a.id===t.id||x.game.h.id===t.id));return T(LG[t.lg][0])+' • '+(g?gameWhen(g.game):T('No game today'))};
const rowCount=k=>{const n=S.stTeams.filter(t=>t.lg===k).length;return S.stAll.includes(k)?'All games':n?`${n} team${n>1?'s':''}`:'Off'};
const SPORT={
 sport:['Sport',()=>tog('t:spOn','Show on home screen','On the day your team plays',S.spOn)+(S.spOn?head('Your teams')+S.teams.map(t=>row('tmp:'+teamKey(t),t.name,teamLine(t),CHEV,teamPic(t))).join('')+row('pg:league','Add a team','',CHEV,'<i class="ico"><svg viewBox="0 0 24 24"><path d="M12 5v14M5 12h14"/></svg></i>'):'')],
 league:['Add a team',()=>head('Choose a league')+Object.entries(LG).map(([k,[n,s]])=>row('lgp:'+k,n,s,CHEV)).join('')],
 tms:[()=>LG[lgOpen][0],()=>TEAMS===null?note('Loading the teams…')+row('back','Back'):!TEAMS.length?note('The teams didn’t load. Go back and try again.')+row('back','Back'):TEAMS.map(t=>tog('tm:'+t.id,t.name,'',follows(lgOpen,t.id),teamPic(t))).join('')],
 today:['Sports today',()=>tog('t:stOn','Show on home screen','Hidden on days without games',S.stOn)+(S.stOn?size('game')+head('Leagues')+Object.entries(LG).map(([k,[n]])=>row('stl:'+k,n,rowCount(k),CHEV)).join(''):'')],
 stm:[()=>LG[lgOpen][0],()=>{const all=S.stAll.includes(lgOpen);return tog('sta','All games','Every game of the day',all)+(all?note('Turn this off to choose single teams.'):head('Or choose teams')+(TEAMS===null?note('Loading the teams…'):!TEAMS.length?note('The teams didn’t load. Go back and try again.'):TEAMS.map(t=>tog('stt:'+t.id,t.name,'',S.stTeams.some(q=>q.lg===lgOpen&&q.id===t.id),teamPic(t))).join('')))}],
 tmd:[()=>S.teams.find(t=>teamKey(t)===tmOpen)?.name||'',()=>{const t=S.teams.find(t=>teamKey(t)===tmOpen);return t?note(teamLine(t))+row('tmx','Remove team'):row('back','Back')}]};
async function openLeague(lg,pg='tms'){
 lgOpen=lg;const c=S.cache.teams||(S.cache.teams={}),k=lg+LANG,h=c[k];TEAMS=h?chosenFirst(h.list,pg):null;openPage(pg);if(h&&Date.now()-h.at<864e5)return;
 const l=await leagueTeams(lg).catch(e=>{N.log('teams '+e);return null});if(l){c[k]={at:Date.now(),list:l};save()}
 if(lgOpen!==lg||(h&&!l))return;const f=cur&&cur.dataset.a;TEAMS=l?chosenFirst(l,pg):[];if(page===pg&&stack[stack.length-1]==='set')settings(f)}
/* For the row, the teams that are already chosen stand on top when the page opens. */
const chosenFirst=(l,pg)=>pg==='stm'?[...l].sort((a,b)=>S.stTeams.some(t=>t.lg===lgOpen&&t.id===b.id)-S.stTeams.some(t=>t.lg===lgOpen&&t.id===a.id)):l;
function rowChanged(f){save();settings(f);draw();refreshGames(true)}
function flipLeague(){S.stAll=S.stAll.includes(lgOpen)?S.stAll.filter(k=>k!==lgOpen):[...S.stAll,lgOpen];rowChanged('sta')}
function flipRowTeam(id){
 const t=TEAMS.find(t=>t.id===id);if(!t)return;const on=q=>q.lg===lgOpen&&q.id===id;
 S.stTeams=S.stTeams.some(on)?S.stTeams.filter(q=>!on(q)):[...S.stTeams,{lg:lgOpen,id,name:t.name,logo:t.logo}];rowChanged('stt:'+id)}
/* The NHL gives its team names in both languages, and the countries have theirs here. */
async function renameTeams(){
 for(const t of[...S.teams,...S.stTeams])if(t.lg==='iihf')t.name=landName(t.id)||t.name;save();refreshGames(true);
 const l=S.teams.some(t=>t.lg==='nhl')&&await leagueTeams('nhl').catch(()=>null);if(!l)return;
 for(const t of S.teams){const n=t.lg==='nhl'&&l.find(q=>q.id===t.id);if(n)t.name=n.name}save();if(stack[stack.length-1]==='set'&&/^(sg|sport|tmd)$/.test(page))settings(cur&&cur.dataset.a)}
/* Turning a team on or off changes the home screen behind the settings right away. */
function teamsChanged(){save();heroSig='';hero();if(S.teams.length)refreshGames(true)}
function flipTeam(id){
 const t=TEAMS.find(t=>t.id===id);if(!t)return;
 S.teams=follows(lgOpen,id)?S.teams.filter(q=>!(q.lg===lgOpen&&q.id===id)):[...S.teams,{lg:lgOpen,id,name:t.name,logo:t.logo}];
 settings('tm:'+id);teamsChanged()}
function dropTeam(){S.teams=S.teams.filter(t=>teamKey(t)!==tmOpen);page=trail.pop();settings.back=true;settings('pg:league');teamsChanged()}
