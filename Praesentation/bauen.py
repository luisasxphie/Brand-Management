#!/usr/bin/env python3
"""Baut aus Praesentation/folien/*.html die klickbare Präsentation Praesentation/deck.html.
Aufruf (im Repo-Ordner):  python3 Praesentation/bauen.py        -> öffnet deck.html im Browser
Bedienung: Pfeiltasten/Klick = weiter/zurück, O = Übersicht, F = Vollbild, Drucken (Strg/Cmd+P) = PDF."""
import glob, os, sys, webbrowser, html
here = os.path.dirname(os.path.abspath(__file__))
css = open(os.path.join(here, 'folien', '_design.css'), encoding='utf8').read()
slides = sorted(glob.glob(os.path.join(here, 'folien', '[0-9]*.html')))
body = []
for i, p in enumerate(slides, 1):
    s = open(p, encoding='utf8').read().strip()
    s = s.replace('</section>', f'<span class="nr">{i}</span></section>', 1) if s.endswith('</section>') else s
    body.append(f'<div class="wrap" data-file="{html.escape(os.path.basename(p))}">{s}</div>')
page = f'''<!DOCTYPE html><html lang="de"><head><meta charset="utf-8"><title>Brand Management – Präsentation</title>
<style>{css}
html,body{{margin:0;height:100%;background:#222;overflow:hidden}}
.wrap{{display:none;position:absolute;left:0;top:0;transform-origin:0 0}}
.wrap.aktiv{{display:block}}
body.uebersicht{{overflow:auto}} body.uebersicht .wrap{{display:block;position:relative;transform:scale(.3);transform-origin:0 0;margin:0 0 -490px 0;cursor:pointer}}
body.uebersicht #stage{{display:grid;grid-template-columns:repeat(3,390px);gap:20px 20px;padding:20px}}
#stage{{width:100%;height:100%}}
#hilfe{{position:fixed;right:10px;bottom:6px;color:#999;font:12px sans-serif}}
@media print{{html,body{{overflow:visible;background:#fff}} .wrap{{display:block!important;position:relative;transform:none!important;page-break-after:always}} #hilfe{{display:none}} @page{{size:1280px 720px;margin:0}}}}
</style></head><body><div id="stage">{''.join(body)}</div><div id="hilfe">← → Klick · O Übersicht · F Vollbild</div>
<script>
const w=[...document.querySelectorAll('.wrap')];let i=Math.min(+(location.hash.slice(1)||1)-1,w.length-1);
function fit(){{const k=Math.min(innerWidth/1280,innerHeight/720);w.forEach(x=>{{if(!document.body.classList.contains('uebersicht'))x.style.transform='scale('+k+')',x.style.left=(innerWidth-1280*k)/2+'px',x.style.top=(innerHeight-720*k)/2+'px';else{{x.style.transform='';x.style.left=x.style.top=''}}}})}}
function show(n){{i=Math.max(0,Math.min(w.length-1,n));w.forEach((x,j)=>x.classList.toggle('aktiv',j===i));location.hash=i+1;fit()}}
addEventListener('keydown',e=>{{if(['ArrowRight','PageDown',' '].includes(e.key))show(i+1);else if(['ArrowLeft','PageUp'].includes(e.key))show(i-1);else if(e.key==='o'||e.key==='O'){{document.body.classList.toggle('uebersicht');fit()}}else if(e.key==='f'||e.key==='F')document.documentElement.requestFullscreen()}});
document.addEventListener('click',e=>{{const t=e.target.closest('.wrap');if(document.body.classList.contains('uebersicht')&&t){{document.body.classList.remove('uebersicht');show(w.indexOf(t))}}else if(!document.body.classList.contains('uebersicht'))show(e.clientX>innerWidth/3?i+1:i-1)}});
addEventListener('resize',fit);show(i);
</script></body></html>'''
out = os.path.join(here, 'deck.html')
open(out, 'w', encoding='utf8').write(page)
print(f'{len(slides)} Folien -> {out}')
if '--nobrowser' not in sys.argv: webbrowser.open('file://' + out)
