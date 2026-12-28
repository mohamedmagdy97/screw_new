import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:screw_calculator/features/more_apps/domain/entities/megtech_app.dart';

/// شريحة في سلايدر الهوم.
class PromoSlide extends Equatable {
  const PromoSlide({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.url,
  });

  final String title;
  final String subtitle;

  /// مسار asset أو رابط https ('' = من غير صورة).
  final String image;
  final String url;

  @override
  List<Object?> get props => [title, subtitle, image, url];
}

/// بيقرا `home_slider` من Remote Config ويحوّله لشرايح.
///
/// ```json
/// {"enabled": true, "items": [
///   "com.megtech.mahkama",
///   {"title": "…", "subtitle": "…", "image": "https://…",
///    "play": "https://…", "appStore": "https://…"}
/// ]}
/// ```
/// النص = id تطبيق من كتالوج MegTech، والـ object = كارت من عندك.
/// فاضي أو تالف = [defaultApps].
abstract final class PromoSlides {
  static const String configKey = 'home_slider';
  static const List<String> defaultApps = [
    'com.megtech.ramadanmkaml',
    'com.megtech.mahkama',
  ];
  static const int maxSlides = 8;

  static List<PromoSlide> build(
    String config,
    List<MegTechApp> apps,
    AppPlatform platform,
  ) {
    var items = <Object?>[...defaultApps];
    try {
      final Object? json = jsonDecode(config);
      if (json is Map<String, dynamic>) {
        if (json['enabled'] == false) return const [];
        final Object? list = json['items'];
        if (list is List) items = list;
      }
    } on FormatException {
      // نكمل بالافتراضي.
    }
    final byId = {for (final a in apps) a.id.toLowerCase(): a};
    final slides = <PromoSlide>[];
    for (final item in items) {
      final slide = switch (item) {
        final String id => _fromApp(byId[id.toLowerCase()], platform),
        final Map<String, dynamic> card => _fromCard(card, platform),
        _ => null,
      };
      if (slide != null) slides.add(slide);
      if (slides.length == maxSlides) break;
    }
    return List.unmodifiable(slides);
  }

  static PromoSlide? _fromApp(MegTechApp? app, AppPlatform platform) {
    final url = app?.linkFor(platform);
    if (app == null || url == null) return null;
    return PromoSlide(
      title: app.name,
      subtitle: app.tagline,
      image: app.icon,
      url: url,
    );
  }

  static PromoSlide? _fromCard(Map<String, dynamic> c, AppPlatform platform) {
    String text(String key) => c[key] is String ? c[key] as String : '';
    final title = text('title');
    // على iPhone مفيش روابط غير appStore (مراجعة Apple 2.3.10).
    final url = text(platform == AppPlatform.ios ? 'appStore' : 'play');
    if (title.isEmpty || Uri.tryParse(url)?.scheme != 'https') return null;
    final image = text('image');
    return PromoSlide(
      title: title,
      subtitle: text('subtitle'),
      image: image.startsWith('https://') ? image : '',
      url: url,
    );
  }
}
