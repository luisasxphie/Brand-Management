/* Zoom-Flug über alle Folien (wie Prezi). Liegen die .wrap-Elemente in #world, ruft man starte() auf. */
function starte(){
  const B=1280,H=720,GX=260,GY=320;
  const stage=document.getElementById('stage'),world=document.getElementById('world');
  const w=[...world.querySelectorAll('.wrap')];
  const balken=document.body.appendChild(document.createElement('div'));balken.id='balken';
  // Anordnung: je Kapitel eine Zeile, die Zeilen laufen abwechselnd nach rechts und links.
  const zeilen=[[]];
  w.forEach(x=>{const s=x.querySelector('.slide');if(s.matches('.kapitel,.trenner')&&zeilen.at(-1).length)zeilen.push([]);if(zeilen.at(-1).length>=6)zeilen.push([]);zeilen.at(-1).push(x)});
  const breit=Math.max(...zeilen.map(z=>z.length));
  zeilen.forEach((z,r)=>z.forEach((x,c)=>{const sp=r%2?breit-1-c:c;x.kx=sp*(B+GX);x.ky=r*(H+GY);x.zeile=r;x.style.left=x.kx+'px';x.style.top=x.ky+'px'}));
  const ruhig=matchMedia('(prefers-reduced-motion:reduce)').matches;
  let i=Math.max(0,Math.min(w.length-1,+(location.hash.slice(1)||1)-1)),cam=null,lauf=0,ueber=false;
  const ziel=n=>({x:w[n].kx+B/2,y:w[n].ky+H/2,s:Math.min(innerWidth/B,innerHeight/H)});
  const alles=()=>{const W=breit*(B+GX),Ho=zeilen.length*(H+GY);return{x:(W-GX)/2,y:(Ho-GY)/2,s:Math.min(innerWidth/W,innerHeight/Ho)*.94}};
  function setze(c){cam=c;world.style.transform=`translate(${innerWidth/2-c.x*c.s}px,${innerHeight/2-c.y*c.s}px) scale(${c.s})`}
  function flieg(z,dauer,tiefe,fertig){
    const a=cam||z,nr=++lauf,t0=performance.now();
    if(ruhig||!cam){setze(z);fertig&&fertig();return}
    document.body.classList.add('flug');
    const schritt=t=>{if(nr!==lauf)return;const p=Math.min(1,(t-t0)/dauer),e=p<.5?4*p*p*p:1-Math.pow(-2*p+2,3)/2;
      setze({x:a.x+(z.x-a.x)*e,y:a.y+(z.y-a.y)*e,s:Math.exp(Math.log(a.s)+(Math.log(z.s)-Math.log(a.s))*e)*(1-tiefe*Math.sin(Math.PI*p))});
      if(p<1)requestAnimationFrame(schritt);else{document.body.classList.remove('flug');fertig&&fertig()}};
    requestAnimationFrame(schritt);
  }
  function zeige(n){
    n=Math.max(0,Math.min(w.length-1,n));
    const wechsel=w[n].zeile!==w[i].zeile,weit=Math.abs(n-i)>1,start=!cam;
    i=n;ueber=false;document.body.classList.remove('uebersicht');
    w.forEach((x,j)=>{x.classList.remove('aktiv');x.classList.toggle('ziel',j===i)});
    location.hash=i+1;balken.style.width=(i+1)/w.length*100+'%';
    flieg(ziel(i),wechsel||weit?1300:850,wechsel?.62:weit?.5:.28,()=>w[i].classList.add('aktiv'));
    if(start)w[i].classList.add('aktiv');
  }
  function uebersicht(){if(ueber)return zeige(i);ueber=true;document.body.classList.add('uebersicht');w.forEach(x=>x.classList.remove('aktiv'));flieg(alles(),900,0)}
  addEventListener('keydown',e=>{if(['ArrowRight','PageDown',' ','Enter'].includes(e.key)){e.preventDefault();zeige(i+1)}else if(['ArrowLeft','PageUp'].includes(e.key))zeige(i-1);else if(e.key==='o'||e.key==='O'||e.key==='Escape')uebersicht();else if(e.key==='f'||e.key==='F')document.documentElement.requestFullscreen()});
  stage.addEventListener('click',e=>{const t=e.target.closest('.wrap');if(ueber){if(t)zeige(w.indexOf(t))}else zeige(e.clientX>innerWidth/3?i+1:i-1)});
  addEventListener('resize',()=>setze(ueber?alles():ziel(i)));
  addEventListener('hashchange',()=>{const n=+location.hash.slice(1)-1;if(n!==i&&n>=0)zeige(n)});
  zeige(i);
}
