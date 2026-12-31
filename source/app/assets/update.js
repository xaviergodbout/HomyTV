/* What Update.java says about new versions, in words. Used by quick settings, Launcher settings and About. */
const upState=o=>{try{return{v:'',st:'',err:'',...JSON.parse(o&&o.update?o.update():'{}')}}catch{return{v:'',st:'',err:''}}};
const UPERR={check:'GitHub didn’t answer. Try again later.',down:'The download didn’t finish. Try again.',space:'There isn’t enough space on the TV.',blocked:'The TV blocked this update.',install:'The TV didn’t accept this update.'};
/* The line under "Update to version …". rest is what it says when nothing is going on. */
const upLine=(u,rest)=>u.st==='down'?`Downloading… ${u.pct||0}%`:u.st==='install'?'Installing… Homy TV closes for a moment.':u.st==='confirm'?'Confirm it on the TV':u.st==='allow'?'Waiting for permission to install':u.err&&u.err!=='check'?UPERR[u.err]:rest;
/* The line under "Check for updates". */
const upChecked=u=>u.st==='check'?'Checking…':u.err==='check'?UPERR.check:u.at&&!u.v?'You have the latest version':'';
