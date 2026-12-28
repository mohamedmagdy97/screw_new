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
