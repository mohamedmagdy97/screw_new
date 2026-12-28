import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';
import 'package:screw_calculator/app/di/service_locator.dart';
import 'package:screw_calculator/core/helpers/url_launcher_data_source.dart';
import 'package:screw_calculator/core/l10n/content_direction.dart';
import 'package:screw_calculator/core/theme/app_palette.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';
import 'package:screw_calculator/core/widgets/custom_text.dart';
import 'package:screw_calculator/features/more_apps/domain/entities/megtech_app.dart';
import 'package:screw_calculator/features/more_apps/domain/usecases/get_more_apps_usecase.dart';
import 'package:screw_calculator/features/promo/domain/promo_slides.dart';

typedef PromoDeck = ({List<PromoSlide> slides, PromoStyle style});

const PromoDeck _empty = (slides: [], style: PromoStyle.peek);

/// يحمّل شرايح الهوم: Remote Config + كتالوج التطبيقات. أي فشل = فاضي.
Future<PromoDeck> loadPromoSlides(AppPlatform platform) async {
  try {
    var config = '';
    try {
      final rc = FirebaseRemoteConfig.instance;
      config = rc.getString(PromoSlides.configKey);
      if (config.isEmpty) {
        await rc.fetchAndActivate().timeout(const Duration(seconds: 5));
        config = rc.getString(PromoSlides.configKey);
      } else {
        unawaited(rc.fetchAndActivate().catchError((Object _) => false));
      }
    } catch (_) {
      // من غير Remote Config نعرض الافتراضي.
    }
    final apps = await sl<GetMoreAppsUseCase>()(platform);
    return (
      slides: PromoSlides.build(config, apps, platform),
      style: PromoSlides.styleOf(config),
    );
  } catch (_) {
    return _empty;
  }
}

/// سلايدر تطبيقاتنا فوق خانات الأسماء؛ بيتقلب لوحده ويختفي لو مفيش حاجة.
/// الضغطة بتفتح صفحة التطبيق في المتجر.
class PromoSlider extends StatefulWidget {
  const PromoSlider({super.key, this.load = loadPromoSlides, this.open});

  final Future<PromoDeck> Function(AppPlatform platform) load;
  final Future<void> Function(String url)? open;

  static const Duration interval = Duration(seconds: 5);

  @override
  State<PromoSlider> createState() => _PromoSliderState();
}

class _PromoSliderState extends State<PromoSlider> {
  PageController? _controller;
  PromoDeck _deck = _empty;
  Timer? _timer;
  int _page = 0;
  bool _loaded = false;

  bool get _single => _deck.slides.length == 1;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_loaded) return;
    _loaded = true;
    final platform = Theme.of(context).platform == TargetPlatform.iOS
        ? AppPlatform.ios
        : AppPlatform.android;
    unawaited(_load(platform));
  }

  Future<void> _load(AppPlatform platform) async {
    final deck = await widget.load(platform);
    if (!mounted || deck.slides.isEmpty) return;
    setState(() {
      _deck = deck;
      _controller = PageController(
        viewportFraction: deck.style == PromoStyle.peek && !_single ? .86 : 1,
      );
    });
    if (_single || MediaQuery.disableAnimationsOf(context)) return;
    _timer = Timer.periodic(PromoSlider.interval, (_) {
      final controller = _controller;
      if (controller == null || !controller.hasClients) return;
      unawaited(
        controller.animateToPage(
          (_page + 1) % _deck.slides.length,
          duration: const Duration(milliseconds: 450),
          curve: Curves.easeInOutCubic,
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final slides = _deck.slides;
    if (slides.isEmpty) return const SizedBox.shrink();
    final palette = context.palette;
    final style = _deck.style;
    final peek = style == PromoStyle.peek && !_single;
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Center(
        heightFactor: 1,
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 480),
          child: LayoutBuilder(
            builder: (context, box) {
              final side = peek ? 6.0 : 16.0;
              final width = box.maxWidth * (peek ? .86 : 1) - side * 2;
              return Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  SizedBox(
                    height: style == PromoStyle.card ? 88 : width * 500 / 1024,
                    child: PageView.builder(
                      controller: _controller,
                      // العربي بيتقلب من اليمين للشمال.
                      reverse: context.isArabicLocale,
                      itemCount: slides.length,
                      onPageChanged: (i) => setState(() => _page = i),
                      itemBuilder: (context, i) => AnimatedScale(
                        scale: peek && i != _page ? .93 : 1,
                        duration: const Duration(milliseconds: 300),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: side),
                          child: _Slide(
                            slide: slides[i],
                            row: style == PromoStyle.card,
                            onTap: () => (widget.open ?? _open)(slides[i].url),
                          ),
                        ),
                      ),
                    ),
                  ),
                  if (!_single)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        textDirection: context.contentDirection,
                        children: [
                          for (var i = 0; i < slides.length; i++)
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 250),
                              margin: const EdgeInsets.symmetric(horizontal: 3),
                              width: i == _page ? 18 : 6,
                              height: 6,
                              decoration: BoxDecoration(
                                color: i == _page
                                    ? palette.brand
                                    : palette.border,
                                borderRadius: BorderRadius.circular(
                                  AppRadii.pill,
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Future<void> _open(String url) => UrlLauncherDataSourceImpl().launchUrl(url);
}

class _Slide extends StatelessWidget {
  const _Slide({required this.slide, required this.row, required this.onTap});

  final PromoSlide slide;
  final bool row;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final full = !row && slide.banner.isNotEmpty;
    return Semantics(
      button: true,
      label: slide.title,
      child: Material(
        color: palette.surface,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppRadii.lg),
          side: BorderSide(color: palette.border),
        ),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: full
              ? Stack(
                  fit: StackFit.expand,
                  children: [
                    Ink(child: _image(slide.banner, _Info(slide: slide))),
                    const Positioned(right: 10, bottom: 10, child: _Install()),
                  ],
                )
              : _Info(slide: slide),
        ),
      ),
    );
  }
}

Widget _image(String source, Widget fallback) => source.startsWith('https://')
    ? Image.network(
        source,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      )
    : source.isEmpty
    ? fallback
    : Image.asset(
        source,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => fallback,
      );

/// صورة وجنبها الاسم والوصف وزرار التحميل (وبديل البانر لو مش موجود).
class _Info extends StatelessWidget {
  const _Info({required this.slide});

  final PromoSlide slide;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    final wide = slide.banner.isNotEmpty;
    return Padding(
      padding: const EdgeInsets.all(10),
      child: Row(
        textDirection: context.contentDirection,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(AppRadii.md),
            child: SizedBox(
              width: wide ? 128 : 62,
              height: 62,
              child: _image(
                wide ? slide.banner : slide.image,
                Icon(Icons.apps_rounded, color: palette.brand, size: 30),
              ),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: context.readStartCross,
              children: [
                CustomText(
                  text: slide.title,
                  fontSize: 15,
                  fontFamily: AppFonts.bold,
                  textAlign: context.readStart,
                  maxLines: 1,
                  height: 1.3,
                ),
                if (slide.subtitle.isNotEmpty)
                  CustomText(
                    text: slide.subtitle,
                    fontSize: 12,
                    color: palette.textSecondary,
                    textAlign: context.readStart,
                    maxLines: 1,
                    height: 1.4,
                  ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          const _Install(),
        ],
      ),
    );
  }
}

class _Install extends StatelessWidget {
  const _Install();

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: context.palette.brandGradient,
        borderRadius: BorderRadius.circular(AppRadii.pill),
        boxShadow: const [BoxShadow(color: Color(0x55000000), blurRadius: 8)],
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(Icons.download_rounded, color: Colors.white, size: 15),
            const SizedBox(width: 4),
            CustomText(
              text: AppLocalizations.of(context).promoInstall,
              fontSize: 12,
              fontFamily: AppFonts.bold,
              color: Colors.white,
            ),
          ],
        ),
      ),
    );
  }
}
