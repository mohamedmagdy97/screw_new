// معاينة السبلاش والرئيسية لكل مناسبة في صور:
//   flutter test tool/season/preview_test.dart
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screw_calculator/app/di/service_locator.dart';
import 'package:screw_calculator/core/season/season_intro.dart';
import 'package:screw_calculator/core/season/season_mode.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';
import 'package:screw_calculator/features/game_mode/presentation/cubit/game_mode_cubit.dart';
import 'package:screw_calculator/features/game_mode/presentation/screens/game_mode_screen.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';

Future<void> _font(String family, String path) async {
  final bytes = File(path).readAsBytesSync();
  await (FontLoader(
    family,
  )..addFont(Future.value(ByteData.sublistView(bytes)))).load();
}

void main() {
  final key = GlobalKey();

  setUpAll(() async {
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

  for (final season in <String?>[null, 'ramadan', 'eid']) {
    final name = season ?? 'normal';
    testWidgets('splash $name', (t) async {
      await show(
        t,
        SeasonIntro(
          season: season,
          title: seasonGreetings[season] ?? 'احسب نقاط لعبتك بسهولة وسرعة',
          subtitle: 'صلي على النبي',
        ),
      );
      var at = 0;
      for (final ms in [0, 700, 1150, 2200]) {
        await t.pump(Duration(milliseconds: ms - at));
        at = ms;
        await save(t, 'splash_${name}_$ms');
      }
    });

    testWidgets('mode $name', (t) async {
      if (season != null) {
        sl.registerSingleton<SeasonController>(
          SeasonController(saved: '{"preview":"$season"}'),
        );
        addTearDown(sl.reset);
      }
      await show(
        t,
        BlocProvider<GameModeCubit>(
          create: (_) => GameModeCubit(),
          child: const GameModeView(),
        ),
      );
      await t.pump(const Duration(seconds: 1));
      await save(t, 'mode_$name');
    });
  }
}
