#!/usr/bin/env python3
"""Baut aus Praesentation/folien/*.html die klickbare Präsentation Praesentation/deck.html.
Aufruf (im Repo-Ordner):  python3 Praesentation/bauen.py        -> öffnet deck.html im Browser
Bedienung: Pfeiltasten/Klick = weiter/zurück, O = Übersicht, F = Vollbild, Drucken (Strg/Cmd+P) = PDF."""
import glob, os, sys, webbrowser, html
here = os.path.dirname(os.path.abspath(__file__))
def lies(*p): return open(os.path.join(here, *p), encoding='utf8').read()
slides = sorted(glob.glob(os.path.join(here, 'folien', '[0-9]*.html')))
body = []
for i, p in enumerate(slides, 1):
    s = open(p, encoding='utf8').read().strip()
    s = s.replace('</section>', f'<span class="nr">{i}</span></section>', 1) if s.endswith('</section>') else s
    body.append(f'<div class="wrap" data-file="{html.escape(os.path.basename(p))}">{s}</div>')
page = ('<!DOCTYPE html><html lang="de"><head><meta charset="utf-8"><title>Brand Management – Präsentation</title>'
        f"<style>{lies('folien', '_design.css')}\n{lies('praesentation.css')}</style></head>"
        f"<body><div id=\"stage\"><div id=\"world\">{''.join(body)}</div></div><div id=\"hilfe\">← → Klick · O Übersicht · F Vollbild</div>"
        f"<script>{lies('praesentation.js')}\nstarte();</script></body></html>")
out = os.path.join(here, 'deck.html')
open(out, 'w', encoding='utf8').write(page)
print(f'{len(slides)} Folien -> {out}')
if '--nobrowser' not in sys.argv: webbrowser.open('file://' + out)
