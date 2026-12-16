'use strict';
const repo='Veyshade/Mako6Launcher-Release';
const version=document.querySelector('#version'),status=document.querySelector('#download-status'),slot=document.querySelector('#install-slot');
function installerUrl(value,tag){
  try {
    const u=new URL(value),prefix='/'+repo+'/releases/download/'+encodeURIComponent(tag)+'/';
    if(u.protocol!=='https:'||u.host!=='github.com'||u.username||u.password||u.search||u.hash||!u.pathname.startsWith(prefix))return null;
    const name=decodeURIComponent(u.pathname.slice(prefix.length));
    return /^[a-zA-Z0-9._ -]+\.exe$/i.test(name)?u.href:null;
  } catch{return null}
}
function enable(url){
  const link=document.createElement('a');link.className='install';link.href=url;link.innerHTML=slot.querySelector('button').innerHTML;slot.replaceChildren(link);
}
async function init(){
  try{
    const response=await fetch('./catalog.json',{cache:'no-store'});
    if(!response.ok)throw Error('Catalog unavailable');
    const c=await response.json();
    if(c.schemaVersion!==1||!Array.isArray(c.builds)||c.builds.length!==1||!c.distribution)throw Error('Invalid catalog');
    const build=c.builds[0];
    version.textContent='Latest listed: v'+build.version;
    if(c.distribution.state!=='active'){status.textContent='Downloads are temporarily paused during package review.'+(c.candidateVersion?' Next release candidate: v'+c.candidateVersion+'.':'');return;}
    if(build.status!=='approved'){status.textContent='The latest package is awaiting review.';return;}
    const response2=await fetch('https://api.github.com/repos/'+repo+'/releases/latest',{headers:{Accept:'application/vnd.github+json'},signal:AbortSignal.timeout(8000),cache:'no-store'});
    if(!response2.ok)throw Error('Release verification unavailable');
    const latest=await response2.json();
    if(latest.tag_name!==build.tag||latest.draft||latest.prerelease||Date.parse(latest.published_at)!==Date.parse(build.publishedAt)){status.textContent='The release is being updated. Installation is temporarily unavailable.';return;}
    const approved=(build.downloads||[]).filter(d=>d.kind==='installer');
    const url=approved.length===1?installerUrl(approved[0].url,build.tag):null;
    if(!url||!Array.isArray(latest.assets)||!latest.assets.some(a=>a.state==='uploaded'&&a.browser_download_url===url&&a.name==='Mako6Launcher.exe'&&typeof a.digest==='string'&&/^sha256:[0-9a-f]{64}$/i.test(a.digest)&&a.digest.toLowerCase()===('sha256:'+approved[0].sha256).toLowerCase()&&a.size===approved[0].size)){status.textContent='No approved installer is available for this release.';return;}
    enable(url);
    version.textContent='Version '+build.version+' | Latest release';
    status.textContent='Download the latest Windows launcher.';
  }catch{status.textContent='Download verification is unavailable. Please try again later.';version.textContent='Version unavailable.';}
}
init();
