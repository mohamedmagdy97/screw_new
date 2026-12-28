import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:screw_calculator/core/season/season_art.dart';

/// خلفية الشريط العلوي: ألوان المناسبة وزينة هادية حوالين العنوان.
class SeasonHeaderBackground extends StatelessWidget {
  const SeasonHeaderBackground({
    required this.season,
    required this.normal,
    required this.radius,
    this.lantern = 36,
    super.key,
  });

  final String? season;
  final Gradient normal;
  final double radius, lantern;

  @override
  Widget build(BuildContext context) {
    final sky = lookOf(season).sky;
    return ClipRRect(
      borderRadius: BorderRadius.vertical(bottom: Radius.circular(radius)),
      child: DecoratedBox(
        decoration: BoxDecoration(
          gradient: season == null
              ? normal
              : LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [sky[0], sky[1]],
                ),
        ),
        child: season == null
            ? const SizedBox.expand()
            : CustomPaint(
                size: Size.infinite,
                painter: _Decor(season!, lantern),
              ),
      ),
    );
  }
}

class _Decor extends CustomPainter {
  const _Decor(this.season, this.lantern);

  final String season;
  final double lantern;

  @override
  void paint(Canvas canvas, Size size) {
    final look = lookOf(season);
    final random = math.Random(3);
    for (var i = 0; i < 26; i++) {
      final o = Offset(
        random.nextDouble() * size.width,
        random.nextDouble() * size.height,
      );
      final r = 1 + random.nextDouble() * 1.6;
      canvas.drawCircle(
        o,
        r,
        Paint()
          ..color = (i.isEven ? look.accent : Colors.white).withValues(
            alpha: .35,
          ),
      );
    }
    if (season == 'ramadan' || season == 'eid') {
      // فوانيس (رمضان) أو نجوم وأهلّة (العيد) معلّقة من فوق، بين الأزرار والعنوان.
      for (final (x, drop, scale) in [
        (.035, .22, .8),
        (.225, .08, 1.0),
        (.775, .16, .85),
        (.965, .3, .7),
      ]) {
        final top = Offset(size.width * x, 0);
        if (season == 'ramadan') {
          paintLantern(canvas, top, size.height * drop, lantern * scale);
        } else {
          paintEidOrnament(
            canvas,
            top,
            size.height * drop,
            lantern * scale,
            star: scale < .9,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(_Decor old) =>
      old.season != season || old.lantern != lantern;
}

/// الزينة المعلّقة لوحدها (فوانيس رمضان / نجوم وأهلّة العيد).
class SeasonOrnaments extends StatelessWidget {
  const SeasonOrnaments({required this.season, this.lantern = 36, super.key});

  final String season;
  final double lantern;

  @override
  Widget build(BuildContext context) => IgnorePointer(
    child: CustomPaint(size: Size.infinite, painter: _Decor(season, lantern)),
  );
}

/// خلفية صفحة النتايج: سما المناسبة ورا الكروت، ومساجد تحت في رمضان والعيد.
class SeasonBackdrop extends StatelessWidget {
  const SeasonBackdrop({required this.season, required this.child, super.key});

  final String? season;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final season = this.season;
    return Stack(
      children: [
        if (season != null)
          Positioned.fill(
            child: IgnorePointer(
              child: RepaintBoundary(
                child: CustomPaint(
                  painter: _Backdrop(
                    season,
                    dark: Theme.of(context).brightness == Brightness.dark,
                  ),
                ),
              ),
            ),
          ),
        Positioned.fill(child: child),
      ],
    );
  }
}

class _Backdrop extends CustomPainter {
  const _Backdrop(this.season, {required this.dark});

  final String season;
  final bool dark;

  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    final area = Offset.zero & size;
    final look = lookOf(season);
    canvas
      ..save()
      ..clipRect(area);
    if (dark) {
      paintSeasonScene(canvas, area, season, decor: false);
      // تهدية عشان الكلام يفضل مقروء.
      canvas.drawRect(area, Paint()..color = const Color(0x59000000));
    } else {
      canvas.drawRect(
        area,
        Paint()
          ..shader = LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              look.sky[0].withValues(alpha: .05),
              look.sky[0].withValues(alpha: .12),
            ],
          ).createShader(area),
      );
    }
    if (season == 'ramadan' || season == 'eid') {
      final h = math.min(150.0, size.height * .28);
      paintMosqueSkyline(
        canvas,
        Rect.fromLTWH(0, size.height - h, size.width, h),
        dark
            ? look.sky[2].withValues(alpha: .85)
            : look.sky[1].withValues(alpha: .1),
      );
    }
    canvas.restore();
  }

  @override
  bool shouldRepaint(_Backdrop old) => old.season != season || old.dark != dark;
}

/// كارت الفايز في المناسبة: إطار ولمعة بلون المناسبة.
BoxDecoration seasonWinnerDecoration(
  String season,
  Color surface,
  double radius,
) {
  final accent = lookOf(season).accent;
  return BoxDecoration(
    gradient: LinearGradient(
      begin: Alignment.topCenter,
      end: Alignment.bottomCenter,
      colors: [
        Color.alphaBlend(accent.withValues(alpha: .3), surface),
        Color.alphaBlend(accent.withValues(alpha: .08), surface),
      ],
    ),
    borderRadius: BorderRadius.circular(radius),
    border: Border.all(color: accent, width: 1.8),
    boxShadow: [
      BoxShadow(color: accent.withValues(alpha: .35), blurRadius: 18),
    ],
  );
}
