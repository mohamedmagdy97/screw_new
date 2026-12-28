import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:screw_calculator/app/di/service_locator.dart';
import 'package:screw_calculator/core/helpers/url_launcher_data_source.dart';
import 'package:screw_calculator/core/l10n/content_direction.dart';
import 'package:screw_calculator/core/theme/app_palette.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';
import 'package:screw_calculator/core/widgets/custom_text.dart';
import 'package:screw_calculator/features/more_apps/domain/entities/megtech_app.dart';
import 'package:screw_calculator/features/more_apps/domain/usecases/get_more_apps_usecase.dart';
import 'package:screw_calculator/features/promo/domain/promo_slides.dart';

/// يحمّل شرايح الهوم: Remote Config + كتالوج التطبيقات. أي فشل = فاضي.
Future<List<PromoSlide>> loadPromoSlides(AppPlatform platform) async {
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
    return PromoSlides.build(config, apps, platform);
  } catch (_) {
    return const [];
  }
}

/// سلايدر صغير فوق خانات الأسماء؛ بيتقلب لوحده ويختفي لو مفيش حاجة.
class PromoSlider extends StatefulWidget {
  const PromoSlider({super.key, this.load = loadPromoSlides, this.open});

  final Future<List<PromoSlide>> Function(AppPlatform platform) load;
  final Future<void> Function(String url)? open;

  static const Duration interval = Duration(seconds: 5);

  @override
  State<PromoSlider> createState() => _PromoSliderState();
}

class _PromoSliderState extends State<PromoSlider> {
  final PageController _controller = PageController();
  List<PromoSlide> _slides = const [];
  Timer? _timer;
  int _page = 0;
  bool _loaded = false;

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
    final slides = await widget.load(platform);
    if (!mounted) return;
    setState(() => _slides = slides);
    if (slides.length < 2 || MediaQuery.disableAnimationsOf(context)) return;
    _timer = Timer.periodic(PromoSlider.interval, (_) {
      if (!_controller.hasClients) return;
      unawaited(
        _controller.animateToPage(
          (_page + 1) % _slides.length,
          duration: const Duration(milliseconds: 400),
          curve: Curves.easeInOut,
        ),
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_slides.isEmpty) return const SizedBox.shrink();
    final palette = context.palette;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            height: 76,
            child: PageView.builder(
              controller: _controller,
              itemCount: _slides.length,
              onPageChanged: (i) => setState(() => _page = i),
              itemBuilder: (context, i) => _Card(
                slide: _slides[i],
                onTap: () => (widget.open ?? _open)(_slides[i].url),
              ),
            ),
          ),
          if (_slides.length > 1)
            Padding(
              padding: const EdgeInsets.only(top: 6),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  for (var i = 0; i < _slides.length; i++)
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      margin: const EdgeInsets.symmetric(horizontal: 3),
                      width: i == _page ? 16 : 6,
                      height: 6,
                      decoration: BoxDecoration(
                        color: i == _page ? palette.brand : palette.border,
                        borderRadius: BorderRadius.circular(AppRadii.pill),
                      ),
                    ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Future<void> _open(String url) => UrlLauncherDataSourceImpl().launchUrl(url);
}

class _Card extends StatelessWidget {
  const _Card({required this.slide, required this.onTap});

  final PromoSlide slide;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    Widget fallback() =>
        Icon(Icons.apps_rounded, color: palette.brand, size: 30);
    final image = slide.image.startsWith('https://')
        ? Image.network(
            slide.image,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => fallback(),
          )
        : slide.image.isEmpty
        ? fallback()
        : Image.asset(
            slide.image,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => fallback(),
          );
    return Material(
      color: palette.surface,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppRadii.lg),
        side: BorderSide(color: palette.border),
      ),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            textDirection: context.contentDirection,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(AppRadii.md),
                child: SizedBox(width: 54, height: 54, child: image),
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
              Icon(Icons.open_in_new_rounded, color: palette.brand, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}
