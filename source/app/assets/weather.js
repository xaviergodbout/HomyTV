/* The weather beside the clock. Settings: Weather. The forecast and the city search come from open-meteo.com, which is free for personal use, needs no account and asks to be named.
   Only the place that was chosen is sent, rounded to about a kilometre. Without a city nothing is asked and nothing shows. */
const CLOUD='<path d="M7 15.500h9.500a3.700 3.700 0 0 0 .4-7.380A5.500 5.500 0 0 0 6.400 9.300 3.150 3.150 0 0 0 7 15.500z"/>',LOWER='<g transform="translate(0 1.500)">'+CLOUD+'</g>';
const SKY={sun:'<circle cx="12" cy="12" r="4"/><path d="M12 3v2M12 19v2M3 12h2M19 12h2M5.640 5.640l1.420 1.420M16.940 16.940l1.420 1.420M5.640 18.360l1.420-1.420M16.940 7.060l1.420-1.420"/>',
 moon:'<path d="M19.500 14.200A8 8 0 0 1 9.800 4.500a8 8 0 1 0 9.700 9.700z"/>',
 part:'<path d="M8.500 18.500h8a3.200 3.200 0 0 0 .3-6.380 4.700 4.700 0 0 0-9-.9A3.700 3.700 0 0 0 8.500 18.500z"/><path d="M4.300 11.600A4.300 4.300 0 0 1 11 6.700M8.300 2.300v1.400M2.200 5.300l1.100.9M14 5l-1 1M1 11.300h1.300"/>',
 cloud:LOWER,fog:CLOUD+'<path d="M6 19h12M8.500 22h7"/>',rain:CLOUD+'<path d="M8.700 18.800l-.8 2.200M12.400 18.800l-.8 2.200M16.100 18.800l-.8 2.200"/>',
 snow:CLOUD+'<path d="M8.500 19.500h.01M12 19.500h.01M15.500 19.500h.01M10.200 22h.01M13.800 22h.01" style="stroke-width:2.200"/>',storm:CLOUD+'<path d="M12.800 17.500l-2 2.800h2.800l-2 2.700"/>'};
/* The codes are the WMO's, the same for every weather service. */
const sky=(c,day)=>c<2?(day?'sun':'moon'):c===2?(day?'part':'cloud'):c===3?'cloud':c<50?'fog':c>94?'storm':(c>70&&c<78)||c===85||c===86?'snow':'rain';
const degrees=t=>{const n=Math.round(S.wxF?t*1.8+32:t);return(n<0?'−':'')+Math.abs(n)+'°'};
const wxKey=c=>c.la+','+c.lo,wxNow=()=>{const w=S.cache.wx;return S.wxOn&&S.wxCity&&w&&w.key===wxKey(S.wxCity)&&Date.now()-w.at<72e5?w:null};
const wxHtml=w=>`<svg viewBox="0 0 24 24">${SKY[sky(w.c,w.d)]}</svg>${degrees(w.t)}`;
const WXS={pill:'Own pill',join:'With the clock',bare:'No background'},wxStyle=()=>WXS[S.wxStyle]?S.wxStyle:'pill';
/* Weather older than two hours is taken away rather than shown as if it were now. */
function drawWeather(){
 const w=wxNow(),h=w?wxHtml(w):'',e=$('#wx');if(e._h!==h){e._h=h;e.innerHTML=h}e.className='wx';$('#cw').className=w?wxStyle():''}
let wxBusy=false,wxTry=0;
async function weather(force){
 const c=S.wxCity,w=S.cache.wx;if(wxBusy||!S.wxOn||!c||!visible||(!force&&((w&&w.key===wxKey(c)&&Date.now()-w.at<9e5)||Date.now()-wxTry<5e4)))return;
 wxBusy=true;wxTry=Date.now();
 try{const j=await getJson(`https://api.open-meteo.com/v1/forecast?latitude=${c.la}&longitude=${c.lo}&current=temperature_2m,weather_code,is_day`),q=j&&j.current;
  if(q&&Number.isFinite(q.temperature_2m)){S.cache.wx={key:wxKey(c),at:Date.now(),t:q.temperature_2m,c:q.weather_code|0,d:!!q.is_day};save()}else N.log('weather: no answer')}
 catch(e){N.log('weather '+e)}finally{wxBusy=false}
 drawWeather();if(page==='wx'&&stack[stack.length-1]==='set')settings(cur&&cur.dataset.a);
 if(S.wxCity&&wxKey(S.wxCity)!==wxKey(c))weather(true)}

/* ---- settings ---- */
let CITIES=[];
/* The clock is behind the settings, so the page has its own picture of it. Until there is weather to show, it uses an example. */
const WEATHER={
 wx:['Weather',()=>tog('t:wxOn','Show beside the clock','',S.wxOn)+(S.wxOn?`<div class="wpv ${wxStyle()}" data-u><span class="pv"><span class="wx">${wxHtml(wxNow()||{t:-8,c:71,d:true})}</span><span class="ck">${esc($('#clk').textContent)}</span></span></div>`+pick('ws','Style','',WXS[wxStyle()])+row('wc','City',S.wxCity?S.wxCity.n:'Choose your city',CHEV)+pick('wu','Temperature','',S.wxF?'Fahrenheit':'Celsius')+note('Weather by Open-Meteo.com'):'')],
 wcs:['City',()=>head('Choose the right one')+CITIES.map((c,i)=>row('wcp:'+i,c.n,c.w,CHEV)).join('')]};
async function findCity(){
 const v=await ask('Name of your city',S.wxCity?S.wxCity.n:'');if(!v)return;toast('Looking for the city…');
 const j=await getJson(`https://geocoding-api.open-meteo.com/v1/search?name=${encodeURIComponent(v)}&count=8&language=${LANG}&format=json`).catch(()=>null);
 if(page!=='wx'||stack[stack.length-1]!=='set')return;if(!j)return toast('The weather service can’t be reached');
 CITIES=(j.results||[]).map(r=>({n:r.name,w:[r.admin1,r.country].filter(q=>q&&q!==r.name).join(', '),la:+(+r.latitude).toFixed(2),lo:+(+r.longitude).toFixed(2)}));
 if(!CITIES.length)return toast('No city found with that name');$('#toast').classList.remove('show');if(CITIES.length===1)setCity(0);else openPage('wcs')}
function setCity(i){
 const{n,la,lo}=CITIES[i];S.wxCity={n,la,lo};save();if(page==='wcs'){page=trail.pop();settings.back=true}settings('wc');drawWeather();weather(true)}
async function weatherAct(a,v,dir){
 if(a==='ws'){const o=Object.keys(WXS),n=o.indexOf(wxStyle());S.wxStyle=o[dir?Math.max(0,Math.min(2,n+dir)):(n+1)%3];save();drawWeather();settings('ws')}
 else if(a==='wu'){S.wxF=dir?dir>0:!S.wxF;save();drawWeather();settings('wu')}
 else if(a==='wc')await findCity();else setCity(+v)}
