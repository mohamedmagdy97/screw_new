import 'package:flutter_test/flutter_test.dart';
import 'package:screw_calculator/features/live/domain/live_code.dart';
import 'package:screw_calculator/features/more_apps/domain/entities/megtech_app.dart';
import 'package:screw_calculator/features/promo/domain/promo_slides.dart';

const _apps = [
  MegTechApp(
    id: 'com.megtech.mahkama',
    name: 'محكمة',
    tagline: 't',
    icon: 'i.png',
    playUrl: 'https://play.google.com/store/apps/details?id=a',
  ),
];

void main() {
  List<String> titles(String config, [AppPlatform p = AppPlatform.android]) => [
    for (final s in PromoSlides.build(config, _apps, p)) s.title,
  ];

  test('empty or broken config shows the default apps', () {
    expect(titles(''), ['محكمة']);
    expect(titles('{oops'), ['محكمة']);
  });

  test('config picks apps, adds cards and can switch it off', () {
    const config =
        '{"items": [{"title": "عرض", "play": "https://x.com"}, '
        '"com.megtech.mahkama", "unknown", {"title": "bad", "play": "http://x"}]}';
    expect(titles(config), ['عرض', 'محكمة']);
    expect(titles(config, AppPlatform.ios), isEmpty);
    expect(titles('{"enabled": false}'), isEmpty);
  });

  test('the live link is read back as a code', () {
    expect(LiveCode.parse(LiveCode.link('ABC234')), 'ABC234');
    expect(LiveCode.parse('screwlive:ABC234'), 'ABC234');
    expect(LiveCode.parse('https://screw-e662c.web.app/'), isNull);
  });
}
