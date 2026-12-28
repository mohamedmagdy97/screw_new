import 'dart:convert';

import 'package:equatable/equatable.dart';
import 'package:screw_calculator/features/more_apps/domain/entities/megtech_app.dart';

/// شكل عرض السلايدر (`style` في Remote Config).
enum PromoStyle {
  /// بانر كبير وطرف اللي بعده باين جنبه (الافتراضي).
  peek,

  /// بانر واحد بعرض الشاشة.
  banner,

  /// صف صغير: صورة البانر وجنبها الاسم وزرار التحميل.
  card,
}

/// شريحة في سلايدر الهوم.
class PromoSlide extends Equatable {
  const PromoSlide({
    required this.title,
    required this.subtitle,
    required this.image,
    required this.url,
    this.banner = '',
  });

  final String title;
  final String subtitle;

  /// مسار asset أو رابط https ('' = من غير صورة).
  final String image;
  final String url;

  /// صورة 1024×500 (asset أو https)، أو '' = كارت بالأيقونة والاسم.
  final String banner;

  @override
  List<Object?> get props => [title, subtitle, image, url, banner];
}

/// بيقرا `home_slider` من Remote Config ويحوّله لشرايح.
///
/// ```json
/// {"enabled": true, "style": "peek", "items": [
///   "com.megtech.mahkama",
///   {"app": "com.megtech.clenova", "banner": "https://…"},
///   {"title": "…", "subtitle": "…", "image": "https://…",
///    "banner": "https://…",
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

  /// بانرات جاهزة جوه التطبيق (تظهر من غير نت).
  static const Map<String, String> bundledBanners = {
    'com.megtech.ramadanmkaml': 'assets/megtech/banners/ramadan.webp',
    'com.megtech.mahkama': 'assets/megtech/banners/mahkama.webp',
  };

  static PromoStyle styleOf(String config) {
    try {
      final Object? json = jsonDecode(config);
      if (json is Map<String, dynamic>) {
        return PromoStyle.values.asNameMap()[json['style']] ?? PromoStyle.peek;
      }
    } on FormatException {
      // الافتراضي.
    }
    return PromoStyle.peek;
  }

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
        {'app': final String id} => _fromApp(
          byId[id.toLowerCase()],
          platform,
          banner: _https(item['banner']),
        ),
        final Map<String, dynamic> card => _fromCard(card, platform),
        _ => null,
      };
      if (slide != null) slides.add(slide);
      if (slides.length == maxSlides) break;
    }
    return List.unmodifiable(slides);
  }

  static PromoSlide? _fromApp(
    MegTechApp? app,
    AppPlatform platform, {
    String banner = '',
  }) {
    final url = app?.linkFor(platform);
    if (app == null || url == null) return null;
    return PromoSlide(
      title: app.name,
      subtitle: app.tagline,
      image: app.icon,
      url: url,
      banner: banner.isNotEmpty
          ? banner
          : bundledBanners[app.id.toLowerCase()] ?? '',
    );
  }

  static String _https(Object? value) =>
      value is String && value.startsWith('https://') ? value : '';

  static PromoSlide? _fromCard(Map<String, dynamic> c, AppPlatform platform) {
    String text(String key) => c[key] is String ? c[key] as String : '';
    final title = text('title');
    // على iPhone مفيش روابط غير appStore (مراجعة Apple 2.3.10).
    final url = text(platform == AppPlatform.ios ? 'appStore' : 'play');
    if (title.isEmpty || Uri.tryParse(url)?.scheme != 'https') return null;
    return PromoSlide(
      title: title,
      subtitle: text('subtitle'),
      image: _https(c['image']),
      url: url,
      banner: _https(c['banner']),
    );
  }
}
