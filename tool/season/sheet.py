# ورقة معاينة: كل الأيقونات بشكل iOS وبقصة أندرويد الدايرة.
from PIL import Image, ImageDraw
names = ['ramadan', 'eid', 'newyear', 'shamnesim', 'backtoschool', 'coast']
S = 300
sheet = Image.new('RGB', (S * 3 + 40, S * 4 + 100), (245, 243, 250))
for i, n in enumerate(names):
    for row, (f, circle) in enumerate(((f'{n}_1024', False), (f'{n}_adaptive', True))):
        im = Image.open(f'tool/season/out/{f}.png').convert('RGB')
        if circle:
            w = im.width
            im = im.crop((w // 6, w // 6, w - w // 6, w - w // 6))
        im = im.resize((S, S), Image.LANCZOS)
        m = Image.new('L', (S, S), 0)
        d = ImageDraw.Draw(m)
        d.ellipse((0, 0, S, S), fill=255) if circle else d.rounded_rectangle((0, 0, S, S), radius=66, fill=255)
        sheet.paste(im, (10 + (i % 3) * (S + 10), 10 + (i // 3) * (S + 10) + row * (2 * S + 60)), m)
sheet.save('design/store/check_design/season_icons.png')

# السبلاش (4 لحظات) والرئيسية: العادي، رمضان، العيد.
W, H = 260, 563
sheet = Image.new('RGB', (W * 5 + 60, H * 3 + 40), (245, 243, 250))
for y, n in enumerate(['normal', 'ramadan', 'eid']):
    for x, f in enumerate([f'splash_{n}_{ms}' for ms in (0, 700, 1150, 2200)] + [f'mode_{n}']):
        im = Image.open(f'tool/season/out/{f}.png').convert('RGB').resize((W, H), Image.LANCZOS)
        sheet.paste(im, (10 + x * (W + 10), 10 + y * (H + 10)))
sheet.save('design/store/check_design/season_app.png')
