import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screw_calculator/features/live/domain/live_code.dart';
import 'package:screw_calculator/features/more_apps/domain/entities/megtech_app.dart';
import 'package:screw_calculator/features/promo/domain/promo_slides.dart';
import 'package:screw_calculator/features/promo/presentation/promo_slider.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';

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

  test('style and banners come from config, with safe defaults', () {
    expect(PromoSlides.styleOf(''), PromoStyle.peek);
    expect(PromoSlides.styleOf('{"style": "nope"}'), PromoStyle.peek);
    expect(PromoSlides.styleOf('{"style": "card"}'), PromoStyle.card);
    String banner(String config) =>
        PromoSlides.build(config, _apps, AppPlatform.android).single.banner;
    expect(File(banner('')).existsSync(), isTrue);
    expect(
      banner(
        '{"items": [{"app": "com.megtech.mahkama", "banner": "https://x/b.png"}]}',
      ),
      'https://x/b.png',
    );
  });

  for (final style in PromoStyle.values) {
    testWidgets('${style.name}: a tap opens the store', (tester) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      String? opened;
      await tester.pumpWidget(
        MaterialApp(
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: Scaffold(
            body: PromoSlider(
              load: (p) async => (
                slides: [
                  ...PromoSlides.build('', _apps, p),
                  const PromoSlide(
                    title: 'تاني',
                    subtitle: 's',
                    image: '',
                    url: 'https://two',
                  ),
                ],
                style: style,
              ),
              open: (url) async => opened = url,
            ),
          ),
        ),
      );
      await tester.pump();
      await tester.tap(find.byIcon(Icons.download_rounded).first);
      expect(opened, _apps.first.playUrl);
      // بيتقلب لوحده.
      await tester.pump(PromoSlider.interval);
      await tester.pump(const Duration(seconds: 1));
      expect(tester.takeException(), isNull);
      await tester.tap(find.byIcon(Icons.download_rounded).last);
      expect(opened, 'https://two');
    });
  }

  test('the live link is read back as a code', () {
    expect(LiveCode.parse(LiveCode.link('ABC234')), 'ABC234');
    expect(LiveCode.parse('screwlive:ABC234'), 'ABC234');
    expect(LiveCode.parse('https://screw-e662c.web.app/'), isNull);
  });
}
