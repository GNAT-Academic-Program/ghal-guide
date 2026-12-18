const el=id=>document.getElementById(id);
const menu=el('menu'),nav=el('nav');
function toggleMenu(open){
  menu.setAttribute('aria-expanded',String(open));
  nav.classList.toggle('open',open);
}
menu.onclick=()=>toggleMenu(!nav.classList.contains('open'));
nav.onclick=()=>toggleMenu(false);
document.addEventListener('keydown',e=>{if(e.key==='Escape'){toggleMenu(false);menu.focus()}});
const links=[...nav.querySelectorAll('a[href^="#"]')];
const sections=links.map(a=>el(a.hash.slice(1)));
function current(){
 const chosen=sections.findLastIndex(s=>s.getBoundingClientRect().top<=115);
 const i=window.scrollY+innerHeight>=document.documentElement.scrollHeight-3 ? links.length-1:Math.max(0,chosen);
 links.forEach((a,j)=>{if(i===j)a.setAttribute('aria-current','location');else a.removeAttribute('aria-current')});
 if(innerWidth>940 && links[i]){const item=links[i].getBoundingClientRect();if(item.bottom>innerHeight-15 || item.top<10)nav.parentElement.scrollTop+=item.top-innerHeight/2;}
}
addEventListener('scroll',current,{passive:true});
addEventListener('resize',current);
current();
const modes=[...document.querySelectorAll('[data-mode]')];
for(const b of modes)b.onclick=()=>{for(const c of modes){
  c.setAttribute('aria-pressed',String(c===b));
  el(c.dataset.mode).hidden=c!==b;
}current()};
for(const button of document.querySelectorAll('.copy')){
 button.onclick=async()=>{
 const code=button.closest('.listing').querySelector('code');
 try{await navigator.clipboard.writeText(code.textContent);button.textContent='copied'}
 catch(e){const r=document.createRange();r.selectNodeContents(code);const sel=getSelection();sel.removeAllRanges();sel.addRange(r);button.textContent='selected'}
 setTimeout(()=>button.textContent='copy',1800);
 };
}
const theme=el('theme'),root=document.documentElement;
function setTheme(t,store){root.dataset.theme=t;if(store)localStorage.setItem('theme',t);theme.setAttribute('aria-label',`Switch to ${t==='dark'?'light':'dark'} theme`)}
setTheme(root.dataset.theme,false);
theme.onclick=()=>setTheme(root.dataset.theme==='dark'?'light':'dark',true);
matchMedia('(prefers-color-scheme: dark)').addEventListener('change',e=>{if(!localStorage.getItem('theme'))setTheme(e.matches?'dark':'light',false)});
