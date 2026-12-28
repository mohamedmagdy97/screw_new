// صور المتجر (Google Play): بتصوّر شاشات التطبيق وتركّبها على خلفيات.
//   flutter test tool/store/store_test.dart
// الناتج: design/store/play/
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screw_calculator/app/di/service_locator.dart';
import 'package:screw_calculator/core/models/player_model.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/active_game_repository.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/last_game_publisher.dart';
import 'package:screw_calculator/features/dashboard/domain/usecases/save_game_usecase.dart';
import 'package:screw_calculator/features/dashboard/domain/usecases/upload_screenshot_usecase.dart';
import 'package:screw_calculator/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:screw_calculator/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:screw_calculator/features/dashboard/presentation/widgets/result_share.dart';
import 'package:screw_calculator/features/live/domain/repositories/live_game_repository.dart';
import 'package:screw_calculator/core/season/season_mode.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';
import 'package:screw_calculator/core/season/season_art.dart';
import 'package:shared_preferences/shared_preferences.dart';

class _Fake
    implements
        DashboardRepository,
        ActiveGameRepository,
        LastGamePublisher,
        LiveGameRepository {
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

PlayerModel _p(int id, String name, List<int> rounds) {
  final p = PlayerModel(id: id, name: name);
  rounds.forEach(p.addRoundScore);
  return p;
}

List<PlayerModel> _game({bool finished = false}) => [
  for (final (id, name, r) in [
    (1, 'سلمى', [0, 6, 3, 4, 2]),
    (2, 'علي', [12, 0, 8, 5, 10]),
    (3, 'عمر', [5, 14, 9, 20, 7]),
    (4, 'يوسف', [18, 10, 22, 12, 15]),
  ])
    _p(id, name, finished ? r : r.take(3).toList()),
];

Future<void> _font(String family, String path) async {
  final bytes = File(path).readAsBytesSync();
  await (FontLoader(
    family,
  )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
}

void main() {
  final key = GlobalKey();

  setUpAll(() async {
    // ignore: invalid_use_of_visible_for_testing_member
    SharedPreferences.setMockInitialValues(<String, Object>{});
    await _font('JannaLT-Bold', 'assets/fonts/JannaLT-Bold.ttf');
    await _font('JannaLT-Regular', 'assets/fonts/JannaLT-Regular.ttf');
    await _font('AppleEmoji', '/System/Library/Fonts/Apple Color Emoji.ttc');
    final flutter = File(Platform.resolvedExecutable).parent.path;
    final icons = File(
      '${flutter.split('/bin/cache').first}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) await _font('MaterialIcons', icons.path);
  });

  Future<void> show(WidgetTester t, Widget home) async {
    t.view
      ..physicalSize = const Size(1170, 2532)
      ..devicePixelRatio = 3
      ..padding = const FakeViewPadding(top: 141, bottom: 90);
    addTearDown(t.view.reset);
    await t.pumpWidget(
      RepaintBoundary(
        key: key,
        child: ScreenUtilInit(
          designSize: const Size(414, 896),
          minTextAdapt: true,
          builder: (_, _) => MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.dark.copyWith(
              textTheme: AppTheme.dark.textTheme.apply(
                fontFamilyFallback: const ['AppleEmoji'],
              ),
            ),
            locale: const Locale('ar'),
            supportedLocales: AppLocalizations.supportedLocales,
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            builder: (_, child) =>
                Directionality(textDirection: TextDirection.ltr, child: child!),
            home: home,
          ),
        ),
      ),
    );
  }

  Future<void> save(WidgetTester t, String name) => t.runAsync(() async {
    final box =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await box.toImage(pixelRatio: 3);
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('tool/season/out/store_$name.png')
      ..createSync(recursive: true)
      ..writeAsBytesSync(png!.buffer.asUint8List());
  });

  Future<void> images(WidgetTester t) async {
    await t.runAsync(() async {
      for (final e in find.byType(Image).evaluate()) {
        await precacheImage((e.widget as Image).image, e);
      }
    });
    await t.pump(const Duration(milliseconds: 100));
  }

  for (final season in <String?>['', 'ramadan', 'eid']) {
    final name = season!.isEmpty ? 'normal' : season;
    testWidgets('screens $name', (t) async {
      final fake = _Fake();
      sl
        ..registerSingleton<SeasonController>(
          SeasonController(
            saved: season.isEmpty
                ? '{"enabled":false}'
                : '{"preview":"$season"}',
          ),
        )
        ..registerSingleton<LiveGameRepository>(fake)
        ..registerFactory<DashboardCubit>(
          () => DashboardCubit(
            saveGameUseCase: SaveGameUseCase(fake),
            uploadScreenshotUseCase: UploadScreenshotUseCase(fake),
            activeGameRepository: fake,
            lastGamePublisher: fake,
          ),
        );
      addTearDown(sl.reset);
      await show(t, DashboardScreen(players: _game()));
      t
          .element(find.byType(Scaffold).first)
          .read<DashboardCubit>()
          .hideMarquee();
      await t.pump(const Duration(seconds: 2));
      await images(t);
      await save(t, 'results_$name');

      final cubit = sl<DashboardCubit>()
        ..start(
          players: _game(finished: true),
          showTeamsView: false,
          teamNames: const ['', '', '', ''],
        );
      // الكارت لوحده بخلفية شفافة.
      await show(
        t,
        Material(
          type: MaterialType.transparency,
          child: Center(
            child: DefaultTextStyle.merge(
              style: const TextStyle(fontFamilyFallback: ['AppleEmoji']),
              child: Builder(builder: (c) => buildResultCard(c, cubit.state)),
            ),
          ),
        ),
      );
      await images(t);
      await save(t, 'card_$name');
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 6));
    });
  }

  test('compose', () async {
    const raw = 'design/store/raw', out = 'tool/season/out/store';
    for (final (name, title, sub, look, draw) in [
      (
        '1-score',
        'احسب سكرو\nمن غير ورقة وقلم',
        'النقط بتتجمع لوحدها، والفايز باين من أول جولة',
        null,
        (_Page p) async {
          await p.phone('$raw/1-gamemode.png', 250, 720, 560, -.13);
          await p.phone('${out}_results_normal.png', 640, 560, 690, .06);
        },
      ),
      (
        '2-cards',
        'دوس على كروتك\nوالمجموع يتحسب',
        'كل الكروت موجودة: الأرقام والباور و+20',
        null,
        (_Page p) => p.phone('$raw/2-scoresheet.png', 540, 540, 800, 0),
      ),
      (
        '3-share',
        'خلصتوا؟\nابعت النتيجة لصحابك',
        'كارت جاهز للواتساب بدوسة واحدة',
        'newyear',
        (_Page p) => p.card('${out}_card_normal.png', 540, 480, 900, -.04),
      ),
      (
        '4-live',
        'صحابك يتابعوا\nاللعبة لايف',
        'لينك أو QR يفتح في المتصفح، من غير تنزيل',
        'coast',
        (_Page p) => p.phone('${out}_live.png', 540, 540, 800, 0),
      ),
      (
        '5-seasons',
        'بيلبس رمضان والعيد',
        'الافتتاحية والنتايج والأيقونة بشكل المناسبة',
        'ramadan',
        (_Page p) async {
          await p.phone('${out}_results_eid.png', 285, 700, 590, -.09);
          await p.phone('${out}_results_ramadan.png', 745, 520, 640, .07);
        },
      ),
      (
        '6-teams',
        'العبوا فرق',
        'لحد 4 فرق، ومجموع كل فريق قدامك',
        null,
        (_Page p) => p.phone('$raw/5-teams.png', 540, 470, 830, 0),
      ),
      (
        '7-stats',
        'مين أشطر واحد؟',
        'نسبة الفوز ومتوسط النقط لكل لاعب',
        null,
        (_Page p) => p.phone('$raw/6-stats.png', 540, 470, 830, 0),
      ),
      (
        '8-rules',
        'اختلفتوا في قاعدة؟',
        'كل القواعد والكروت جوه التطبيق',
        null,
        (_Page p) => p.phone('$raw/7-rules.png', 540, 470, 830, 0),
      ),
    ]) {
      final p = _Page(const Size(1080, 1920), look);
      p.heading(title, sub);
      await draw(p);
      await p.save('design/store/play/phone-$name.png');
    }

    // البانر.
    final p = _Page(const Size(1024, 500), null);
    await p.phone('${out}_results_normal.png', 215, 70, 270, -.1);
    await p.phone('${out}_results_ramadan.png', 420, 130, 240, .09);
    p
      ..emblem(const Offset(690, 24), 200)
      ..word(const Offset(790, 268), 116)
      ..text('حاسبة النقط والجولات', const Offset(790, 330), 40, Colors.white)
      ..text(
        'احسب، شارك، وتابع لايف',
        const Offset(790, 390),
        28,
        const Color(0xE6FFFFFF),
      );
    await p.save('design/store/play/feature-graphic-1024x500.png');
  });
}

/// صفحة من صور المتجر.
class _Page {
  _Page(this.size, this.season) {
    canvas = Canvas(recorder, Offset.zero & size);
    paintSeasonScene(canvas, Offset.zero & size, season, decor: false);
    if (season == 'ramadan') {
      for (final (x, chain) in [(62.0, 6.0), (1018.0, 30.0)]) {
        paintLantern(canvas, Offset(x, 0), chain, 104);
      }
    }
  }

  final Size size;
  final String? season;
  final recorder = ui.PictureRecorder();
  late final Canvas canvas;

  Future<ui.Image> _load(String path) async {
    final codec = await ui.instantiateImageCodec(File(path).readAsBytesSync());
    return (await codec.getNextFrame()).image;
  }

  void _shot(ui.Image image, Rect to) => canvas.drawImageRect(
    image,
    Rect.fromLTWH(0, 0, image.width * 1.0, image.height * 1.0),
    to,
    Paint()..filterQuality = FilterQuality.high,
  );

  /// موبايل: [cx] نص العرض، [top] أعلى الشاشة، [w] عرضها.
  Future<void> phone(
    String path,
    double cx,
    double top,
    double w,
    double angle,
  ) async {
    final image = await _load(path);
    final h = w * image.height / image.width;
    final rect = Rect.fromLTWH(-w / 2, 0, w, h);
    final edge = w * .02;
    final body = RRect.fromRectAndRadius(
      rect.inflate(edge),
      Radius.circular(w * .14),
    );
    canvas
      ..save()
      ..translate(cx, top)
      ..rotate(angle)
      ..drawRRect(
        body.shift(Offset(0, w * .03)),
        Paint()
          ..color = const Color(0x73000000)
          ..maskFilter = MaskFilter.blur(BlurStyle.normal, w * .05),
      )
      ..drawRRect(body, Paint()..color = const Color(0xFF0B0813))
      ..drawRRect(
        body,
        Paint()
          ..style = PaintingStyle.stroke
          ..strokeWidth = w * .005
          ..color = const Color(0x80FFFFFF),
      )
      ..save()
      ..clipRRect(RRect.fromRectAndRadius(rect, Radius.circular(w * .12)));
    _shot(image, rect);
    canvas
      ..restore()
      ..drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(
            center: Offset(0, w * .055),
            width: w * .22,
            height: w * .055,
          ),
          Radius.circular(w * .03),
        ),
        Paint()..color = const Color(0xFF0B0813),
      )
      ..restore();
  }

  /// صورة شفافة بظل (كارت النتيجة). [w] عرض الشاشة كلها.
  Future<void> card(
    String path,
    double cx,
    double top,
    double w,
    double angle,
  ) async {
    final image = await _load(path);
    final h = w * image.height / image.width;
    final rect = Rect.fromCenter(center: Offset.zero, width: w, height: h);
    canvas
      ..save()
      ..translate(cx, top + 680)
      ..rotate(angle)
      ..saveLayer(
        rect.shift(const Offset(0, 24)).inflate(80),
        Paint()
          ..imageFilter = ui.ImageFilter.blur(sigmaX: 30, sigmaY: 30)
          ..colorFilter = const ColorFilter.mode(
            Color(0x80000000),
            BlendMode.srcIn,
          ),
      );
    _shot(image, rect.shift(const Offset(0, 24)));
    canvas.restore();
    _shot(image, rect);
    canvas.restore();
  }

  void emblem(Offset at, double s) {
    canvas
      ..save()
      ..translate(at.dx, at.dy);
    paintSeasonEmblem(canvas, s, season, word: false);
    canvas.restore();
  }

  void word(Offset center, double s) =>
      paintSeasonWord(canvas, center, s, season);

  double text(
    String value,
    Offset top,
    double fontSize,
    Color color, {
    String font = 'JannaLT-Bold',
  }) {
    final painter = TextPainter(
      text: TextSpan(
        text: value,
        style: TextStyle(
          fontFamily: font,
          fontSize: fontSize,
          color: color,
          height: 1.3,
          shadows: const [Shadow(color: Color(0x40000000), blurRadius: 16)],
        ),
      ),
      textAlign: TextAlign.center,
      textDirection: TextDirection.rtl,
    )..layout(maxWidth: size.width - 80);
    painter.paint(canvas, Offset(top.dx - painter.width / 2, top.dy));
    return painter.height;
  }

  void heading(String title, String sub) {
    final h = text(title, Offset(size.width / 2, 90), 92, Colors.white);
    text(
      sub,
      Offset(size.width / 2, 90 + h + 14),
      42,
      season == null || season == 'coast'
          ? const Color(0xF2FFFFFF)
          : lookOf(season).accent,
      font: 'JannaLT-Regular',
    );
  }

  Future<void> save(String path) async {
    final image = await recorder.endRecording().toImage(
      size.width.toInt(),
      size.height.toInt(),
    );
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File(path).writeAsBytesSync(png!.buffer.asUint8List());
  }
}
