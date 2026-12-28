# كل صور المتجر في صورة واحدة: /usr/bin/python3 tool/store/sheet.py
from PIL import Image
import glob
# Play بيقبل PNG من غير شفافية بس.
for f in glob.glob('design/store/play/phone-*.png') + ['design/store/play/feature-graphic-1024x500.png']:
    Image.open(f).convert('RGB').save(f, optimize=True)
s = Image.new('RGB', (4 * 370 + 10, 2 * 650 + 520), (245, 243, 250))
for i, f in enumerate(sorted(glob.glob('design/store/play/phone-*.png'))):
    s.paste(Image.open(f).convert('RGB').resize((360, 640), Image.LANCZOS), (10 + (i % 4) * 370, 10 + (i // 4) * 650))
s.paste(Image.open('design/store/play/feature-graphic-1024x500.png').convert('RGB'), (233, 1310))
s.save('design/store/check_design/store_all.png')
