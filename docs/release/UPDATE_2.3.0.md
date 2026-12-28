# 2.3.0: المواسم، سبلاش جديدة، وسلايدر تطبيقاتنا

## قبل الرفع (على موبايل حقيقي)
1. نزّل النسخة **فوق نسخة المتجر**، واتأكد إن الأيقونة فضلت مكانها.
2. افتح التطبيق وادخل على أول شاشة، وبعدين اخرج منه: الأيقونة بتتغير (رأس السنة شغالة من 26 ديسمبر لـ 2 يناير). لازم تبقى أيقونة **واحدة**، وتفتح التطبيق.
3. افتح من إشعار بعد ما الأيقونة تتغير.
4. دوس على بانر في السلايدر: لازم يفتح صفحة التطبيق في المتجر.

**ممنوع** بعد النشر حذف أو تغيير اسم أي `activity-alias` في `AndroidManifest.xml`: اللي أيقونته متغيرة هتختفي من عنده.

## الملفات اللي بتترفع على Play Console
| الحاجة | الملف |
|---|---|
| النسخة | `build/app/outputs/bundle/release/app-release.aab` (2.3.0 / 18) |
| صور الموبايل (8، بالترتيب) | `design/store/play/phone-1-score.png` … `phone-8-rules.png` |
| البانر | `design/store/play/feature-graphic-1024x500.png` |
| الأيقونة | `design/store/play/icon-512.png` (زي ما هي) |

الصور من Main store listing، ولازم تمسح القديمة الأول (الحد الأقصى 8).

### الوصف القصير (80 حرف)
```
احسب نقط سكرو بسهولة: كروت، فرق، إحصائيات، ولعبة لايف لصحابك
```

## Remote Config (الاتنين اختياري)
`home_slider`: الشكل `peek` (الافتراضي) أو `banner` أو `card`
```json
{"enabled": true, "style": "peek", "items": [
  "com.megtech.ramadanmkaml",
  "com.megtech.mahkama",
  {"app": "com.megtech.clenova", "banner": "https://.../banner.png"},
  {"title": "عرض", "subtitle": "وصف", "banner": "https://.../b.png",
   "play": "https://play.google.com/...", "appStore": "https://apps.apple.com/..."}
]}
```
مقاس البانر 1024×500.

`season_config`: لإيقاف مناسبة أو تجربتها
```json
{"seasons": {"coast": {"enabled": false}}}
```

## «ما الجديد» في Google Play
```
<ar>
• التطبيق بيلبس المناسبة: شكل خاص لرمضان والعيد في الافتتاحية والنتايج والأيقونة
• شاشة افتتاحية جديدة
• كارت النتيجة بشكل المناسبة، ابعته لصحابك
• تابع اللعبة لايف من المتصفح بلينك أو QR
</ar>
<en-US>
• Seasonal looks for Ramadan, Eid and more: opening, results and app icon
• New opening animation
• Seasonal result card to share with friends
• Watch a live game in the browser with a link or QR
</en-US>
```

## ملاحظة لمراجعة App Store
The app icon changes for occasions such as Ramadan and Eid. Users can turn this off in the side menu > Settings > Seasonal icon.
