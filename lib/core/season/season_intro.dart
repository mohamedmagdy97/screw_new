import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:screw_calculator/core/season/season_art.dart';

/// لون السبلاش الأصلي (أندرويد و iOS) ومقاس الكارت فيه: أول فريم هنا نسخة منه.
const Color splashColor = Color(0xFF171035);
const double splashMarkSize = 240;

/// الافتتاحية: السما تنوّر، البرغي يتربط، الكارت يتقلب ويلبس المناسبة،
/// الفوانيس تنزل، وبعدين الاسم والتهنئة.
class SeasonIntro extends StatefulWidget {
  const SeasonIntro({
    required this.title,
    required this.subtitle,
    this.season,
    super.key,
  });

  final String? season;
  final String title, subtitle;

  static const Duration duration = Duration(milliseconds: 2200);

  @override
  State<SeasonIntro> createState() => _SeasonIntroState();
}

class _SeasonIntroState extends State<SeasonIntro>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: SeasonIntro.duration,
  );

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (MediaQuery.disableAnimationsOf(context)) {
      _c.value = 1;
    } else if (!_c.isAnimating && _c.value == 0) {
      _c.forward();
    }
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: _c,
    builder: (context, _) => CustomPaint(
      size: Size.infinite,
      painter: _Intro(_c.value, widget.season, widget.title, widget.subtitle),
    ),
  );
}

class _Intro extends CustomPainter {
  const _Intro(this.t, this.season, this.title, this.subtitle);

  final double t;
  final String? season;
  final String title, subtitle;

  double _at(double from, double to, [Curve curve = Curves.easeOutCubic]) =>
      curve.transform(((t - from) / (to - from)).clamp(0.0, 1.0));

  @override
  void paint(Canvas canvas, Size size) {
    final area = Offset.zero & size;
    final look = lookOf(season);
    final center = size.center(Offset.zero);
    canvas.drawRect(area, Paint()..color = splashColor);

    // السما بتفتح دايرة من ورا الكارت.
    final sky = _at(.05, .5);
    if (sky > 0) {
      canvas
        ..save()
        ..clipPath(
          Path()..addOval(
            Rect.fromCircle(center: center, radius: size.longestSide * sky),
          ),
        );
      paintSeasonScene(canvas, area, season, decor: false);
      canvas.restore();
    }

    // وميض ورا الكارت لحظة ما يلبس.
    final flash = _at(.38, .55) * (1 - _at(.55, .85));
    if (flash > 0) {
      canvas.drawCircle(
        center,
        splashMarkSize * (.3 + .4 * _at(.38, .85)),
        Paint()
          ..color = look.accent.withValues(alpha: .55 * flash)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 40),
      );
    }

    // قلبة الكارت: قبل النص شكله العادي، بعده لابس المناسبة.
    final flip = _at(.3, .58, Curves.easeInOutCubic);
    final dressed = flip < .5 ? null : season;
    final squeeze = math.max(.02, math.cos(flip * math.pi).abs());
    final lift = -splashMarkSize * .2 * _at(.45, .75);
    final pop = 1 + .12 * math.sin(math.pi * _at(.45, .8, Curves.linear));
    canvas
      ..save()
      ..translate(center.dx, center.dy + lift)
      ..scale(squeeze * pop, pop)
      ..translate(-splashMarkSize / 2, -splashMarkSize / 2);
    paintSeasonEmblem(
      canvas,
      splashMarkSize,
      dressed,
      word: false,
      screwTurn: math.pi * 4 * _at(.02, .5, Curves.easeInOutCubic),
    );
    canvas.restore();

    if (season == 'ramadan' || season == 'eid') {
      for (final (x, chain, h, delay) in [
        (.14, .11, 74.0, 0.0),
        (.86, .16, 62.0, .06),
        (.3, .04, 44.0, .12),
        (.72, .065, 40.0, .16),
      ]) {
        final drop = _at(.3 + delay, .72 + delay, Curves.easeOutBack);
        if (drop == 0) continue;
        final top = Offset(
          size.width * x,
          -(size.height * chain + h) * (1 - drop),
        );
        final swing = .12 * math.sin(t * math.pi * 6) * (1 - _at(.6, 1));
        final string = size.height * chain;
        if (season == 'ramadan') {
          paintLantern(canvas, top, string, h, swing: swing);
        } else {
          paintEidOrnament(canvas, top, string, h, star: h < 65, swing: swing);
        }
      }
    }

    // شرارات طالعة من الكارت.
    final burst = _at(.45, .95);
    if (burst > 0 && burst < 1) {
      for (var i = 0; i < 14; i++) {
        final a = i * math.pi / 7 + .3;
        canvas.drawCircle(
          center +
              Offset(0, lift) +
              Offset(math.cos(a), math.sin(a)) *
                  (splashMarkSize * (.28 + .42 * burst)),
          (i.isEven ? 4.5 : 3) * (1 - burst),
          Paint()..color = i.isEven ? look.accent : Colors.white,
        );
      }
    }

    void line(String text, double y, double fontSize, Color color, double p) {
      if (p == 0) return;
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: TextStyle(
            fontFamily: 'JannaLT-Bold',
            fontSize: fontSize,
            color: color.withValues(alpha: color.a * p),
            shadows: const [Shadow(blurRadius: 12, color: Color(0x66000000))],
          ),
        ),
        textAlign: TextAlign.center,
        textDirection: TextDirection.rtl,
      )..layout(maxWidth: size.width - 40);
      painter.paint(
        canvas,
        Offset(center.dx - painter.width / 2, y + 18 * (1 - p)),
      );
    }

    final word = _at(.52, .74, Curves.easeOutBack).clamp(0.0, 1.0);
    if (word > 0) {
      paintSeasonWord(
        canvas,
        Offset(center.dx, center.dy + 92 + 20 * (1 - word)),
        62 * (.7 + .3 * word),
        season,
      );
    }
    line(
      title,
      center.dy + 144,
      season == null ? 17 : 28,
      season == null ? Colors.white : look.accent,
      _at(.62, .84),
    );
    line(
      subtitle,
      size.height - 110,
      16,
      const Color(0xCCFFFFFF),
      _at(.7, .92),
    );
  }

  @override
  bool shouldRepaint(_Intro old) => old.t != t || old.season != season;
}
