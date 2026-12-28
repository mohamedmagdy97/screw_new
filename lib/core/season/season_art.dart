import 'dart:math' as math;

import 'package:flutter/material.dart';

/// هوية المناسبات: **الكارت نفسه بيلبس المناسبة**. نفس الرسّام بيطلّع أيقونة
/// الموبايل وشكل السبلاش واللوجو جوه التطبيق، فالشكل واحد في كل مكان.
/// `null` = الشكل العادي.
class SeasonLook {
  const SeasonLook({
    required this.sky,
    required this.face,
    required this.frame,
    required this.head,
    required this.plus,
    required this.word,
    required this.wordEdge,
    required this.accent,
  });

  final List<Color> sky;
  final List<Color> face, frame, head, word;
  final Color plus, wordEdge, accent;
}

const _gold = [Color(0xFFFFF1C1), Color(0xFFF2B93B), Color(0xFFB87514)];
const _white = [Color(0xFFFFFFFF), Color(0xFFEDE8FF)];

const Map<String?, SeasonLook> _looks = {
  null: SeasonLook(
    sky: [Color(0xFF9B6CFF), Color(0xFF6D4AF0), Color(0xFF3B2A9E)],
    face: _white,
    frame: [Color(0xFFFFFFFF), Color(0xFFD9CCFF), Color(0xFFBBA6FF)],
    head: _white,
    plus: Color(0xFF4C1D95),
    word: [Color(0xFFFFFFFF), Color(0xFFE9E3FF)],
    wordEdge: Color(0xFF2A1463),
    accent: Color(0xFF22D3EE),
  ),
  'ramadan': SeasonLook(
    sky: [Color(0xFF2B2A72), Color(0xFF141444), Color(0xFF080820)],
    face: [Color(0xFF2F2A78), Color(0xFF15123F)],
    frame: _gold,
    head: _gold,
    plus: Color(0xFF2A1D5C),
    word: _gold,
    wordEdge: Color(0xFF1B0F3A),
    accent: Color(0xFFF7C65A),
  ),
  'eid': SeasonLook(
    sky: [Color(0xFF1FB892), Color(0xFF0B6B58), Color(0xFF042F2A)],
    face: [Color(0xFFFFFDF4), Color(0xFFFBEFCF)],
    frame: _gold,
    head: _gold,
    plus: Color(0xFF06483B),
    word: [Color(0xFFFFFFFF), Color(0xFFFFF0C2)],
    wordEdge: Color(0xFF043B30),
    accent: Color(0xFFFFD45E),
  ),
  'newyear': SeasonLook(
    sky: [Color(0xFF3A1C6E), Color(0xFF1A0D3B), Color(0xFF070416)],
    face: [Color(0xFF231654), Color(0xFF0E0828)],
    frame: _gold,
    head: _gold,
    plus: Color(0xFF231654),
    word: _gold,
    wordEdge: Color(0xFF12082E),
    accent: Color(0xFFFF7AB6),
  ),
  'shamnesim': SeasonLook(
    sky: [Color(0xFFBDF2D0), Color(0xFF55C58B), Color(0xFF1E8A63)],
    face: _white,
    frame: [Color(0xFFFFFFFF), Color(0xFFFFC4DA), Color(0xFFFF8FB8)],
    head: _white,
    plus: Color(0xFFD6336C),
    word: [Color(0xFFFFFFFF), Color(0xFFF1FFF6)],
    wordEdge: Color(0xFF0F5A40),
    accent: Color(0xFFFF6FA5),
  ),
  'backtoschool': SeasonLook(
    sky: [Color(0xFF4C8DF0), Color(0xFF2259B8), Color(0xFF12316B)],
    face: _white,
    frame: [Color(0xFFFFE08A), Color(0xFFFFC53D), Color(0xFFE29A0B)],
    head: _white,
    plus: Color(0xFF173E85),
    word: [Color(0xFFFFFFFF), Color(0xFFDDEBFF)],
    wordEdge: Color(0xFF0C2556),
    accent: Color(0xFFFFC53D),
  ),
  'coast': SeasonLook(
    sky: [Color(0xFFFFC27A), Color(0xFF38B6D8), Color(0xFF0B4F86)],
    face: _white,
    frame: [Color(0xFFFFFFFF), Color(0xFFBFF3FF), Color(0xFF72D6EE)],
    head: _white,
    plus: Color(0xFF0B4F86),
    word: [Color(0xFFFFFFFF), Color(0xFFE6FBFF)],
    wordEdge: Color(0xFF083B66),
    accent: Color(0xFFFFE27A),
  ),
};

SeasonLook lookOf(String? season) => _looks[season] ?? _looks[null]!;

Paint _fill(Color c) => Paint()..color = c;

Paint _grad(Rect r, List<Color> colors, {bool diagonal = false}) =>
    Paint()
      ..shader = LinearGradient(
        begin: diagonal ? Alignment.topLeft : Alignment.topCenter,
        end: diagonal ? Alignment.bottomRight : Alignment.bottomCenter,
        colors: colors,
      ).createShader(r);

Paint _soft(Color c, double blur) => Paint()
  ..color = c
  ..maskFilter = MaskFilter.blur(BlurStyle.normal, blur);

Path _star(Offset c, double r, {int points = 5, double inner = .45}) {
  final p = Path();
  for (var i = 0; i < points * 2; i++) {
    final a = -math.pi / 2 + i * math.pi / points;
    final d = i.isEven ? r : r * inner;
    final o = c + Offset(math.cos(a), math.sin(a)) * d;
    i == 0 ? p.moveTo(o.dx, o.dy) : p.lineTo(o.dx, o.dy);
  }
  return p..close();
}

/// فانوس معلّق؛ [top] نقطة التعليق و[h] طول جسمه، و[swing] زاوية المرجحة.
void paintLantern(
  Canvas canvas,
  Offset top,
  double chain,
  double h, {
  double swing = 0,
}) {
  canvas
    ..save()
    ..translate(top.dx, top.dy)
    ..rotate(swing);
  final gold = _grad(Rect.fromLTWH(-h / 2, chain, h, h), _gold, diagonal: true);
  canvas.drawLine(
    Offset.zero,
    Offset(0, chain),
    Paint()
      ..strokeWidth = h * .018
      ..color = const Color(0xCCF2B93B),
  );
  final c = Offset(0, chain + h * .55);
  canvas.drawCircle(c, h * .55, _soft(const Color(0x66FFC14D), h * .3));
  canvas.drawCircle(
    Offset(0, chain + h * .04),
    h * .06,
    Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = h * .03
      ..color = _gold[1],
  );
  Path poly(List<double> v) {
    final p = Path()..moveTo(v[0] * h, chain + v[1] * h);
    for (var i = 2; i < v.length; i += 2) {
      p.lineTo(v[i] * h, chain + v[i + 1] * h);
    }
    return p..close();
  }

  // القبة، الزجاج، القاعدة.
  canvas.drawPath(
    Path()
      ..moveTo(-h * .24, chain + h * .32)
      ..quadraticBezierTo(-h * .2, chain + h * .12, 0, chain + h * .09)
      ..quadraticBezierTo(h * .2, chain + h * .12, h * .24, chain + h * .32)
      ..close(),
    gold,
  );
  final glass = poly([
    -.2,
    .32,
    .2,
    .32,
    .29,
    .55,
    .18,
    .82,
    -.18,
    .82,
    -.29,
    .55,
  ]);
  canvas.drawPath(
    glass,
    Paint()
      ..shader = const RadialGradient(
        colors: [Color(0xFFFFFBE0), Color(0xFFFFB53D), Color(0xFFC4561A)],
      ).createShader(Rect.fromCircle(center: c, radius: h * .34)),
  );
  final rib = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = h * .028
    ..shader = gold.shader;
  canvas
    ..drawPath(glass, rib)
    ..drawPath(
      poly([-.07, .32, -.12, .55, -.07, .82, .07, .82, .12, .55, .07, .32]),
      rib,
    )
    ..drawPath(poly([-.24, .82, .24, .82, .15, .93, -.15, .93]), gold)
    ..drawPath(poly([-.06, .93, .06, .93, 0, 1.04]), gold)
    ..restore();
}

/// زينة العيد المعلّقة: نجمة أو هلال دهبي.
void paintEidOrnament(
  Canvas canvas,
  Offset top,
  double chain,
  double h, {
  required bool star,
  double swing = 0,
}) {
  final r = h * .36;
  final c = Offset(0, chain + r);
  final gold = _grad(Rect.fromCircle(center: c, radius: r), _gold);
  final shape = star
      ? _star(c, r, inner: .5)
      : Path.combine(
          PathOperation.difference,
          Path()..addOval(Rect.fromCircle(center: c, radius: r)),
          Path()..addOval(
            Rect.fromCircle(
              center: c + Offset(r * .42, -r * .2),
              radius: r * .8,
            ),
          ),
        );
  canvas
    ..save()
    ..translate(top.dx, top.dy)
    ..rotate(swing)
    ..drawLine(
      Offset.zero,
      Offset(0, chain + (star ? 0 : r * .08)),
      Paint()
        ..strokeWidth = h * .018
        ..color = const Color(0xCCFFD45E),
    )
    ..drawPath(shape, _soft(const Color(0x66FFE08A), r * .35))
    ..drawPath(shape, gold)
    ..restore();
}

/// خلفية المناسبة على مساحة [area] كاملة. [decor] = من غير الفوانيس والزينة
/// لما تكون متحركة لوحدها (السبلاش).
void paintSeasonScene(
  Canvas canvas,
  Rect area,
  String? season, {
  bool decor = true,
}) {
  final look = lookOf(season);
  final s = area.shortestSide;
  final c = area.center;
  canvas.drawRect(
    area,
    Paint()
      ..shader = RadialGradient(
        center: const Alignment(0, -.25),
        // الشاشة الطويلة محتاجة تدرّج أوسع عشان ميبانش حدّ الدايرة.
        radius: .95 * math.max(1, area.longestSide / s * .7),
        colors: look.sky,
      ).createShader(area),
  );
  final random = math.Random(7);
  Offset anywhere([double top = 0, double bottom = 1]) => Offset(
    area.left + random.nextDouble() * area.width,
    area.top + (top + random.nextDouble() * (bottom - top)) * area.height,
  );

  switch (season) {
    case 'ramadan' || 'newyear':
      // شبكة نجوم ثمانية هادية + نجوم السما.
      final lattice = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = s * .0025
        ..color = look.accent.withValues(alpha: .09);
      if (season == 'ramadan') {
        final step = s * .17;
        for (var y = area.top; y < area.bottom + step; y += step) {
          for (var x = area.left; x < area.right + step; x += step) {
            canvas.drawPath(
              _star(Offset(x, y), step * .5, points: 8, inner: .72),
              lattice,
            );
          }
        }
      }
      for (var i = 0; i < 60; i++) {
        canvas.drawCircle(
          anywhere(),
          s * (.0015 + random.nextDouble() * .004),
          _fill(Colors.white.withValues(alpha: .25 + random.nextDouble() * .5)),
        );
      }
      if (season == 'newyear') {
        for (final (dx, dy, r, color) in [
          (-.33, -.3, .2, const Color(0xFFFFD45E)),
          (.34, -.22, .17, const Color(0xFFFF7AB6)),
          (.3, .3, .13, const Color(0xFF6FE3FF)),
        ]) {
          final o = c + Offset(dx, dy) * s;
          for (var i = 0; i < 18; i++) {
            final a = i * math.pi / 9;
            final d = Offset(math.cos(a), math.sin(a)) * (r * s);
            canvas
              ..drawLine(
                o + d * .45,
                o + d * .85,
                Paint()
                  ..strokeWidth = s * .007
                  ..strokeCap = StrokeCap.round
                  ..color = color,
              )
              ..drawCircle(o + d, s * .008, _fill(color));
          }
        }
      }
    case 'eid':
      // أشعة دهبية وقصاقيص احتفال.
      final ray = _fill(const Color(0x14FFF3B0));
      final far = area.longestSide;
      for (var i = 0; i < 24; i += 2) {
        final a = i * math.pi / 12, b = (i + 1) * math.pi / 12;
        canvas.drawPath(
          Path()
            ..moveTo(c.dx, c.dy)
            ..lineTo(c.dx + math.cos(a) * far, c.dy + math.sin(a) * far)
            ..lineTo(c.dx + math.cos(b) * far, c.dy + math.sin(b) * far)
            ..close(),
          ray,
        );
      }
      const confetti = [
        Color(0xFFFFD45E),
        Color(0xFFFF7A8A),
        Color(0xFF7FE9FF),
        Color(0xFFFFFFFF),
      ];
      for (var i = 0; i < 46; i++) {
        final o = anywhere();
        canvas
          ..save()
          ..translate(o.dx, o.dy)
          ..rotate(random.nextDouble() * math.pi)
          ..drawRRect(
            RRect.fromRectAndRadius(
              Rect.fromCenter(
                center: Offset.zero,
                width: s * .026,
                height: s * .011,
              ),
              Radius.circular(s * .004),
            ),
            _fill(confetti[i % 4]),
          )
          ..restore();
      }
    case 'shamnesim':
      for (var i = 0; i < 34; i++) {
        final o = anywhere();
        canvas
          ..save()
          ..translate(o.dx, o.dy)
          ..rotate(random.nextDouble() * math.pi * 2)
          ..drawOval(
            Rect.fromCenter(
              center: Offset.zero,
              width: s * .045,
              height: s * .022,
            ),
            _fill(i.isEven ? const Color(0xFFFFC4DA) : const Color(0xFFFFFFFF)),
          )
          ..restore();
      }
    case 'backtoschool':
      final line = Paint()
        ..strokeWidth = s * .003
        ..color = Colors.white.withValues(alpha: .16);
      for (var y = area.top + s * .08; y < area.bottom; y += s * .08) {
        canvas.drawLine(Offset(area.left, y), Offset(area.right, y), line);
      }
      canvas.drawLine(
        Offset(area.right - s * .12, area.top),
        Offset(area.right - s * .12, area.bottom),
        Paint()
          ..strokeWidth = s * .005
          ..color = const Color(0x99FF7A8A),
      );
    case 'coast':
      canvas.drawCircle(
        c + Offset(s * .25, -s * .27),
        s * .12,
        _fill(look.accent),
      );
      for (final (dy, color) in [
        (.24, const Color(0xAA1C86C9)),
        (.34, const Color(0xCC0F65A8)),
      ]) {
        final y = c.dy + dy * s;
        final w = s * .2;
        final p = Path()..moveTo(area.left - w, y);
        for (var x = area.left - w; x < area.right; x += w) {
          p.relativeQuadraticBezierTo(w / 2, -s * .06, w, 0);
        }
        p
          ..lineTo(area.right + w, area.bottom)
          ..lineTo(area.left - w, area.bottom)
          ..close();
        canvas.drawPath(p, _fill(color));
      }
    default:
      canvas.drawCircle(
        c + Offset(-s * .28, -s * .34),
        s * .3,
        _soft(const Color(0x40FFFFFF), s * .15),
      );
  }

  if (decor && season == 'ramadan') {
    final top = Offset(c.dx, area.top);
    paintLantern(canvas, top + Offset(-s * .36, 0), s * .08, s * .24);
    paintLantern(canvas, top + Offset(s * .38, 0), s * .2, s * .17);
  }
}

void _card(
  Canvas canvas,
  double s,
  SeasonLook look, {
  required Offset center,
  required double angle,
  required double scale,
  required String? season,
  bool face = true,
  double screwTurn = 0,
}) {
  canvas
    ..save()
    ..translate(center.dx, center.dy)
    ..rotate(angle)
    ..scale(scale);
  final rect = Rect.fromCenter(
    center: Offset.zero,
    width: s * .41,
    height: s * .56,
  );
  final card = RRect.fromRectAndRadius(rect, Radius.circular(s * .052));
  canvas
    ..drawRRect(
      card.shift(Offset(0, s * .025)),
      _soft(const Color(0x70000000), s * .03),
    )
    ..drawRRect(card, _grad(rect, look.frame, diagonal: true))
    ..drawRRect(card.deflate(s * .018), _grad(rect, look.face));

  final dark = season == 'ramadan' || season == 'newyear';
  final line = Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = s * .006
    ..color = look.frame[1].withValues(alpha: dark ? .95 : .8);
  if (season == 'ramadan') {
    // محراب مدبّب جوه الكارت.
    final w = s * .135, b = s * .215, t = -s * .225;
    canvas.drawPath(
      Path()
        ..moveTo(-w, b)
        ..lineTo(-w, -s * .06)
        ..cubicTo(-w, -s * .15, -w * .35, -s * .16, 0, t)
        ..cubicTo(w * .35, -s * .16, w, -s * .15, w, -s * .06)
        ..lineTo(w, b)
        ..close(),
      line,
    );
  } else if (season != null) {
    canvas.drawRRect(card.deflate(s * .038), line);
  }
  if (season != null) {
    // رمز المناسبة في ركني الكارت زي ورق اللعب.
    for (final turn in [0.0, math.pi]) {
      canvas
        ..save()
        ..rotate(turn);
      final o = Offset(-s * .14, -s * .215);
      final mark = _fill(dark ? look.accent : look.plus);
      switch (season) {
        case 'ramadan':
          canvas.drawPath(
            Path.combine(
              PathOperation.difference,
              Path()..addOval(Rect.fromCircle(center: o, radius: s * .028)),
              Path()..addOval(
                Rect.fromCircle(
                  center: o + Offset(s * .014, -s * .008),
                  radius: s * .024,
                ),
              ),
            ),
            mark,
          );
        case 'shamnesim':
          for (var i = 0; i < 5; i++) {
            final a = i * math.pi * 2 / 5;
            canvas.drawCircle(
              o + Offset(math.cos(a), math.sin(a)) * (s * .016),
              s * .013,
              _fill(look.accent),
            );
          }
          canvas.drawCircle(o, s * .01, _fill(const Color(0xFFFFD45E)));
        case 'coast':
          canvas.drawCircle(o, s * .022, _fill(const Color(0xFFFFB02E)));
        default:
          canvas.drawPath(_star(o, s * .03), mark);
      }
      canvas.restore();
    }
  }

  if (face) {
    // رأس البرغي (+): هوية التطبيق، وبيلف في السبلاش.
    final r = s * .122;
    final head = Rect.fromCircle(center: Offset.zero, radius: r);
    canvas
      ..drawCircle(
        Offset(0, r * .14),
        r,
        _soft(const Color(0x59000000), r * .18),
      )
      ..drawCircle(Offset.zero, r, _grad(head, look.head, diagonal: true))
      ..drawCircle(
        Offset.zero,
        r * .83,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = r * .065
          ..color = look.plus.withValues(alpha: .25),
      )
      ..save()
      ..rotate(screwTurn);
    final arm = r * .31, len = r * 1.08;
    for (final (w, h) in [(len, arm), (arm, len)]) {
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: Offset.zero, width: w, height: h),
          Radius.circular(arm * .45),
        ),
        _fill(look.plus),
      );
    }
    canvas.restore();
  }
  canvas.restore();
}

/// كلمة «سكرو» بشكل ملصق.
void paintSeasonWord(
  Canvas canvas,
  Offset center,
  double size,
  String? season,
) {
  final look = lookOf(season);
  TextPainter text(Paint paint) => TextPainter(
    text: TextSpan(
      text: 'سكرو',
      style: TextStyle(
        fontFamily: 'JannaLT-Bold',
        fontSize: size,
        height: 1,
        foreground: paint,
      ),
    ),
    textDirection: TextDirection.rtl,
  )..layout();
  Paint edge(Color color) => Paint()
    ..style = PaintingStyle.stroke
    ..strokeWidth = size * .17
    ..strokeJoin = StrokeJoin.round
    ..color = color;
  final fill = text(Paint()..color = look.word.first);
  final o = center - Offset(fill.width / 2, fill.height / 2);
  text(
    edge(season == null ? look.accent : Colors.black38),
  ).paint(canvas, o + Offset(size * .04, size * .08));
  text(edge(look.wordEdge)).paint(canvas, o);
  text(_grad(o & Size(fill.width, fill.height), look.word)).paint(canvas, o);
}

/// اللوجو لابس المناسبة (شفاف) داخل مربع ضلعه [s].
void paintSeasonEmblem(
  Canvas canvas,
  double s,
  String? season, {
  double screwTurn = 0,
  bool word = true,
}) {
  final look = lookOf(season);
  final c = Offset(s * .5, word ? s * .42 : s * .5);
  const tilt = -math.pi / 17;

  switch (season) {
    case 'ramadan':
      // هلال دهبي كبير حاضن الكارت.
      final moon = c + Offset(-s * .02, -s * .005);
      final crescent = Path.combine(
        PathOperation.difference,
        Path()..addOval(Rect.fromCircle(center: moon, radius: s * .375)),
        Path()..addOval(
          Rect.fromCircle(
            center: moon + Offset(s * .085, -s * .07),
            radius: s * .345,
          ),
        ),
      );
      canvas
        ..drawPath(crescent, _soft(const Color(0x88F7C65A), s * .03))
        ..drawPath(
          crescent,
          _grad(Rect.fromCircle(center: moon, radius: s * .375), _gold),
        );
    case 'eid' || 'shamnesim':
      // الكارت بيتفرد زي إيد ورق: كارتين ورا.
      for (final side in [-1.0, 1.0]) {
        _card(
          canvas,
          s,
          look,
          center: c + Offset(side * s * .17, s * .035),
          angle: side * math.pi / 8,
          scale: .86,
          season: season,
          face: false,
        );
      }
    case 'backtoschool':
      canvas
        ..save()
        ..translate(c.dx + s * .23, c.dy - s * .02)
        ..rotate(math.pi / 6);
      final w = s * .09, h = s * .52;
      canvas
        ..drawRect(
          Rect.fromLTWH(-w / 2, -h / 2, w, h),
          _grad(
            Rect.fromLTWH(-w / 2, -h / 2, w, h),
            look.frame,
            diagonal: true,
          ),
        )
        ..drawRect(
          Rect.fromLTWH(-w / 2, -h / 2 - s * .05, w, s * .05),
          _fill(const Color(0xFFFF8FA3)),
        )
        ..drawPath(
          Path()
            ..moveTo(-w / 2, h / 2)
            ..lineTo(w / 2, h / 2)
            ..lineTo(0, h / 2 + s * .09)
            ..close(),
          _fill(const Color(0xFFFFE3B8)),
        )
        ..restore();
    default:
      break;
  }

  _card(
    canvas,
    s,
    look,
    center: c,
    angle: season == 'eid' || season == 'shamnesim' ? 0 : tilt,
    scale: 1,
    season: season,
    screwTurn: screwTurn,
  );

  if (season == 'ramadan') {
    for (final (dx, dy, r) in [(.33, -.27, .035), (.37, -.1, .018)]) {
      canvas.drawPath(
        _star(c + Offset(dx, dy) * s, r * s, points: 4, inner: .3),
        _fill(look.word.first),
      );
    }
  }
  if (word) {
    paintSeasonWord(canvas, Offset(s * .5, s * .815), s * .2, season);
  }
}

/// رمز المناسبة لوحده من غير خلفية (كارت الفايز).
class SeasonMark extends StatelessWidget {
  const SeasonMark({required this.size, required this.season, super.key});

  final double size;
  final String season;

  @override
  Widget build(BuildContext context) =>
      CustomPaint(size: Size.square(size), painter: _Mark(season));
}

class _Mark extends CustomPainter {
  const _Mark(this.season);

  final String season;

  @override
  void paint(Canvas canvas, Size size) =>
      paintSeasonEmblem(canvas, size.width, season, word: false);

  @override
  bool shouldRepaint(_Mark old) => old.season != season;
}

/// أفق مساجد (رمضان والعيد) على قاع المساحة.
void paintMosqueSkyline(Canvas canvas, Rect area, Color color) {
  final h = area.height, b = area.bottom;
  final path = Path();
  void dome(double x, double r, double base) {
    path
      ..addRect(Rect.fromLTRB(x - r, b - base, x + r, b))
      ..moveTo(x - r * .92, b - base)
      ..cubicTo(
        x - r * 1.15,
        b - base - r * .95,
        x - r * .25,
        b - base - r * 1.15,
        x,
        b - base - r * 1.65,
      )
      ..cubicTo(
        x + r * .25,
        b - base - r * 1.15,
        x + r * 1.15,
        b - base - r * .95,
        x + r * .92,
        b - base,
      )
      ..close();
  }

  void minaret(double x, double tall) {
    final w = h * .055;
    path
      ..addRect(Rect.fromLTRB(x - w, b - tall, x + w, b))
      ..addRect(
        Rect.fromLTRB(x - w * 1.7, b - tall * .72, x + w * 1.7, b - tall * .67),
      )
      ..addRect(
        Rect.fromLTRB(x - w * 1.7, b - tall, x + w * 1.7, b - tall * .96),
      )
      ..moveTo(x - w * 1.2, b - tall)
      ..lineTo(x, b - tall - h * .2)
      ..lineTo(x + w * 1.2, b - tall)
      ..close();
  }

  double at(double f) => area.left + area.width * f;
  path.addRect(Rect.fromLTRB(area.left, b - h * .14, area.right, b));
  dome(at(.24), h * .25, h * .26);
  dome(at(.1), h * .13, h * .2);
  dome(at(.39), h * .13, h * .2);
  dome(at(.76), h * .2, h * .22);
  dome(at(.9), h * .11, h * .18);
  minaret(at(.02), h * .56);
  minaret(at(.47), h * .74);
  minaret(at(.62), h * .6);
  minaret(at(.97), h * .52);
  canvas.drawPath(path, _fill(color));
}

/// شكل ورقة الكونفيتي في المناسبة: نجمة.
Path seasonConfetti(Size size) =>
    _star(size.center(Offset.zero), size.shortestSide * .7);

/// اللوجو جوه التطبيق: مربع مدوّر بخلفية المناسبة.
class SeasonLogo extends StatelessWidget {
  const SeasonLogo({required this.size, this.season, super.key});

  final double size;
  final String? season;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: ClipRRect(
      borderRadius: BorderRadius.circular(size * .26),
      child: CustomPaint(size: Size.square(size), painter: _Logo(season)),
    ),
  );
}

class _Logo extends CustomPainter {
  const _Logo(this.season);

  final String? season;

  @override
  void paint(Canvas canvas, Size size) {
    paintSeasonScene(canvas, Offset.zero & size, season, decor: false);
    paintSeasonEmblem(canvas, size.width, season);
  }

  @override
  bool shouldRepaint(_Logo old) => old.season != season;
}
