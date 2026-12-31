'use strict';
const one = s => document.querySelector(s);
const all = s => Array.from(document.querySelectorAll(s));
const player = one('#viewer');
const light = one('#light');
const slides = [
 ['port0','First Light','Tune the radio twice. DotINI keeps track of the new channel.'],
 ['port1','Copper Mill','The mill multiplies huge numbers with BlaziumBigNum. Its first result has an exponent of 330.'],
 ['pilot-village','Pilot Village','Plan a delivery, then change the weather. The planner swaps the boat for a walk.'],
 ['port3','Signal Peak','Pack the channel from First Light into a small JSON signal.'],
 ['port4','The Crossing','Read a YAML manifest that pairs the 4.8 base with its 0.9.x releases.'],
 ['port5','Port Relay','Query the SQLite log to count the other beacons you’ve lit.'],
 ['starwatch','Starwatch','Build two messages from the route and check how much of a 96-token budget they use.'],
 ['free-harbor','Free Harbor','Light the last beacon to celebrate an independent repository on December 24, 2026.']
];
const gallery = slides.concat([
 ['storm','Change weather','Rain at Pilot Village. Walking now costs one point and the two-step boat trip costs two.'],
 ['notes7','Field notes','Free Harbor explains the December 24 defork and the two release lines.'],
 ['editor-harbor','Inside the editor','Harbor.tscn in the 3D workspace.'],
 ['blazium-menu','Blazium menu','Open a module’s tools directly from the editor.'],
 ['autowork','Test script','Three tests cover the planner, repeat visits and all eight activities.'],
 ['results','Autowork results','The editor reports 20 passing assertions and no failures.'],
 ['studio-split','Studio Split','Harbor and Starwatch open side by side, each with its own scene tree.'],
 ['editor-script','Logbook','YAML, SQLite, AI Context and the start of the courier’s route planner in logbook.gd.']
]);
const path = item => 'assets/' + item[0] + '.png';
let index=0, timer=null;
const thumbRow=one('.thumbs');
slides.forEach((slide,i)=>{
 const button=document.createElement('button');
 button.setAttribute('aria-label','View '+slide[1]);
 button.innerHTML='<img loading="lazy" alt="" src="'+path(slide)+'"><b>'+(i+1)+'</b>';
 button.addEventListener('click',()=>showPort(i));
 thumbRow.append(button);
});
function showPort(i){
 index=(i+slides.length)%slides.length;
 const slide=slides[index];
 const photo=one('.slide img');
 photo.src=path(slide);
 photo.alt=slide[1]+' in Beacon Run';
 one('#description').innerHTML='<strong>'+(index+1)+' / 8 &nbsp; '+slide[1]+'.</strong> '+slide[2];
 all('.thumbs button').forEach((b,n)=>n===index?b.setAttribute('aria-current','true'):b.removeAttribute('aria-current'));
}
showPort(2);
one('#back').onclick=()=>showPort(index-1);
one('#ahead').onclick=()=>showPort(index+1);
one('.slide').onclick=()=>openImage(index);
let current=0;
function display(i){
 current=(i+gallery.length)%gallery.length;
 const item=gallery[current];
 one('#large').src=path(item);
 one('#large').alt=item[1];
 one('#number').textContent=(current+1)+' / '+gallery.length;
 one('#legend').textContent=item[1]+'. '+item[2];
}
function openImage(i){
 display(i);
 light.showModal();
}
function stopShow(){
 clearInterval(timer);
 timer=null;
 one('#cycle').textContent='Slideshow';
}
function toggleShow(){
 if(timer) return stopShow();
 one('#cycle').textContent='Pause';
 timer=setInterval(()=>display(current+1),5500);
}
one('#cycle').onclick=toggleShow;
one('#prev').onclick=()=>display(current-1);
one('#next').onclick=()=>display(current+1);
one('#show').onclick=()=>{openImage(0);toggleShow()};
light.addEventListener('close',stopShow);
light.addEventListener('keydown',e=>{
 if(e.key==='ArrowLeft')display(current-1);
 if(e.key==='ArrowRight')display(current+1);
});
all('.zoom').forEach(b=>b.onclick=()=>openImage(gallery.findIndex(item=>path(item)===b.querySelector('img').getAttribute('src'))));
all('[data-tour]').forEach(b=>b.addEventListener('click',()=>{
 const pane=document.createElement('iframe');
 pane.src='play.html'+(b.dataset.tour==='auto'?'?auto':'');
 pane.title='Beacon Run, a playable Blazium Engine project';
 pane.setAttribute('allowfullscreen','');
 one('#frame').replaceChildren(pane);
 player.showModal();
 pane.focus();
}));
all('.exit').forEach(b=>b.onclick=()=>b.closest('dialog').close());
window.addEventListener('message',e=>{
 if(player.open && e.source===one('#frame iframe')?.contentWindow && e.data==='close-beacon') player.close();
});
player.addEventListener('close',()=>{
 if(document.fullscreenElement)document.exitFullscreen().catch(()=>{});
 one('#frame').replaceChildren();
});
const full=one('#fullscreen');
if(!document.fullscreenEnabled)full.hidden=true;
full.onclick=async()=>{
 try{
  if(document.fullscreenElement) await document.exitFullscreen();
  else await document.documentElement.requestFullscreen();
 }catch{full.hidden=true}
 one('#frame iframe')?.focus();
};
document.addEventListener('fullscreenchange',()=>full.textContent=document.fullscreenElement?'Exit full screen':'Full screen');
const sections=all('nav a').map(a=>[a,one(a.hash)]);
let pending=false;
function progress(){
 pending=false;
 const max=document.documentElement.scrollHeight-innerHeight;
 one('#read').style.width=Math.min(100,100*scrollY/Math.max(1,max))+'%';
 let active=sections[0][0];
 for(const [link,target] of sections) if(target.getBoundingClientRect().top<innerHeight*.35)active=link;
 if(scrollY>=max-10)active=sections.at(-1)[0];
 if(!active.hasAttribute('aria-current')){
  for(const [link] of sections)link.removeAttribute('aria-current');
  active.setAttribute('aria-current','location');
  const x=active.getBoundingClientRect();
  if(x.left<0||x.right>innerWidth)one('.toc').scrollLeft+=x.left-innerWidth/3;
 }
}
function update(){if(!pending){pending=true;requestAnimationFrame(progress)}}
window.addEventListener('scroll',update,{passive:true});
window.addEventListener('resize',update);
progress();
