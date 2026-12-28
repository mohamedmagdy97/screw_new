#!/usr/bin/env python3
"""Puts the season icons where the app reads them (needs Pillow):
  python3 tool/season/season_icons_install.py            all of them
  python3 tool/season/season_icons_install.py eid coast  only these
"""
import json
import sys
from pathlib import Path

from PIL import Image

ROOT = Path(__file__).resolve().parents[2]
SRC = ROOT / 'tool/season/out'
RES = ROOT / 'android/app/src/main/res'
XC = ROOT / 'ios/Runner/Assets.xcassets'
SEASONS = sys.argv[1:] or ['ramadan', 'eid', 'shamnesim', 'newyear', 'backtoschool', 'coast']
DPI = {'mdpi': 1, 'hdpi': 1.5, 'xhdpi': 2, 'xxhdpi': 3, 'xxxhdpi': 4}


def save(img, size, path, **kw):
    path.parent.mkdir(parents=True, exist_ok=True)
    img.resize((size, size), Image.LANCZOS).save(path, **kw)


for s in SEASONS:
    icon = Image.open(SRC / f'{s}_1024.png').convert('RGB')  # no alpha: Apple refuses it
    wide = Image.open(SRC / f'{s}_adaptive.png').convert('RGB')
    for d, k in DPI.items():
        save(icon, int(48 * k), RES / f'mipmap-{d}/ic_{s}.webp', quality=90)
        save(wide, int(108 * k), RES / f'drawable-{d}/ic_{s}_background.webp', quality=88)
    # The whole picture is the background layer; the front layer is empty.
    xml = RES / f'mipmap-anydpi-v26/ic_{s}.xml'
    xml.parent.mkdir(parents=True, exist_ok=True)
    xml.write_text(f'''<?xml version="1.0" encoding="utf-8"?>
<adaptive-icon xmlns:android="http://schemas.android.com/apk/res/android">
  <background android:drawable="@drawable/ic_{s}_background"/>
  <foreground android:drawable="@android:color/transparent"/>
</adaptive-icon>
''')
    out = XC / f'Icon{s.capitalize()}.appiconset'
    save(icon, 1024, out / 'icon.png', optimize=True)
    (out / 'Contents.json').write_text(json.dumps({
        'images': [{'filename': 'icon.png', 'idiom': 'universal', 'platform': 'ios', 'size': '1024x1024'}],
        'info': {'author': 'xcode', 'version': 1},
    }, indent=2) + '\n')
print('ok', *SEASONS)
