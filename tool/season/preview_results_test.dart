// معاينة السلايدر وصفحة النتايج لكل مناسبة في صور:
//   flutter test tool/season/preview_results_test.dart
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
import 'package:screw_calculator/core/widgets/app_header.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/active_game_repository.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/last_game_publisher.dart';
import 'package:screw_calculator/features/dashboard/domain/usecases/save_game_usecase.dart';
import 'package:screw_calculator/features/dashboard/domain/usecases/upload_screenshot_usecase.dart';
import 'package:screw_calculator/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:screw_calculator/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:screw_calculator/features/dashboard/presentation/widgets/result_share.dart';
import 'package:screw_calculator/features/home/data/datasources/home_local_data_source.dart';
import 'package:screw_calculator/features/home/domain/repositories/home_repository.dart';
import 'package:screw_calculator/features/home/presentation/controller/home_controller.dart';
import 'package:screw_calculator/features/home/presentation/widgets/classic_mode.dart';
import 'package:screw_calculator/features/live/domain/repositories/live_game_repository.dart';
import 'package:screw_calculator/features/more_apps/domain/entities/megtech_app.dart';
import 'package:screw_calculator/features/promo/domain/promo_slides.dart';
import 'package:screw_calculator/features/promo/presentation/promo_slider.dart';
import 'package:screw_calculator/core/season/season_mode.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';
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

class _Home implements HomeRepository {
  @override
  CachedUser getCachedUser() => const CachedUser();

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
    final flutter = File(Platform.resolvedExecutable).parent.path;
    final icons = File(
      '${flutter.split('/bin/cache').first}/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    );
    if (icons.existsSync()) await _font('MaterialIcons', icons.path);
  });

  Future<void> show(WidgetTester t, Widget home) async {
    t.view
      ..physicalSize = const Size(780, 1688)
      ..devicePixelRatio = 2
      ..padding = const FakeViewPadding(top: 94, bottom: 60);
    addTearDown(t.view.reset);
    await t.pumpWidget(
      RepaintBoundary(
        key: key,
        child: ScreenUtilInit(
          designSize: const Size(414, 896),
          minTextAdapt: true,
          builder: (_, _) => MaterialApp(
            debugShowCheckedModeBanner: false,
            theme: AppTheme.dark,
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
    final image = await box.toImage();
    final png = await image.toByteData(format: ui.ImageByteFormat.png);
    File('tool/season/out/$name.png')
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

  for (final style in PromoStyle.values) {
    testWidgets('slider ${style.name}', (t) async {
      sl.registerSingleton<HomeController>(
        HomeController(repository: _Home())..init(),
      );
      addTearDown(sl.reset);
      const app = MegTechApp(
        id: 'com.megtech.ramadanmkaml',
        name: 'رمضان مكمّل',
        tagline: 'رمضان يبدأ، وإنت تكمّل: خطوة صغيرة كل يوم',
        icon: '',
        playUrl: 'https://a',
      );
      const other = MegTechApp(
        id: 'com.megtech.mahkama',
        name: 'محكمة',
        tagline: 'لعبة تحقيق جماعية: مين المذنب؟',
        icon: '',
        playUrl: 'https://b',
      );
      await show(
        t,
        Scaffold(
          appBar: const AppHeader(title: 'سكرو حاسبة'),
          body: Column(
            children: [
              PromoSlider(
                load: (p) async => (
                  slides: PromoSlides.build('', const [app, other], p),
                  style: style,
                ),
              ),
              const Expanded(child: ClassicMode()),
            ],
          ),
        ),
      );
      await t.pump(const Duration(milliseconds: 800));
      await images(t);
      await save(t, 'slider_${style.name}');
      await t.pumpWidget(const SizedBox());
    });
  }

  for (final (season, dark) in [
    ('ramadan', true),
    ('eid', true),
    ('ramadan', false),
  ]) {
    final name = dark ? season : '${season}_light';
    testWidgets('results $name', (t) async {
      final fake = _Fake();
      sl
        ..registerSingleton<SeasonController>(
          SeasonController(saved: '{"preview":"$season"}'),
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
      Widget themed(Widget child) =>
          Theme(data: dark ? AppTheme.dark : AppTheme.light, child: child);
      await show(t, themed(DashboardScreen(players: _game())));
      t
          .element(find.byType(Scaffold).first)
          .read<DashboardCubit>()
          .hideMarquee();
      await t.pump(const Duration(seconds: 2));
      await images(t);
      await save(t, 'results_$name');
      if (!dark) {
        await t.pumpWidget(const SizedBox());
        await t.pump(const Duration(seconds: 6));
        return;
      }

      final cubit = sl<DashboardCubit>()
        ..start(
          players: _game(finished: true),
          showTeamsView: false,
          teamNames: const ['', '', '', ''],
        );
      await show(
        t,
        Scaffold(
          body: Center(
            child: Builder(builder: (c) => buildResultCard(c, cubit.state)),
          ),
        ),
      );
      await images(t);
      await save(t, 'share_$name');

      await show(
        t,
        DashboardScreen(key: UniqueKey(), players: _game(finished: true)),
      );
      t.element(find.byType(Scaffold).first).read<DashboardCubit>()
        ..finishAnnounced = false
        ..hideMarquee();
      await t.pump(const Duration(milliseconds: 100));
      await t.pump(const Duration(milliseconds: 700));
      await images(t);
      await t.pump(const Duration(seconds: 1));
      await save(t, 'dialog_$name');
      await t.pumpWidget(const SizedBox());
      await t.pump(const Duration(seconds: 6));
    });
  }
}
