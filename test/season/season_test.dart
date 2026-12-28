import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:screw_calculator/app/di/service_locator.dart';
import 'package:screw_calculator/core/models/player_model.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/active_game_repository.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/dashboard_repository.dart';
import 'package:screw_calculator/features/dashboard/domain/repositories/last_game_publisher.dart';
import 'package:screw_calculator/features/dashboard/domain/usecases/save_game_usecase.dart';
import 'package:screw_calculator/features/dashboard/domain/usecases/upload_screenshot_usecase.dart';
import 'package:screw_calculator/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:screw_calculator/features/dashboard/presentation/screens/dashboard_screen.dart';
import 'package:screw_calculator/features/live/domain/repositories/live_game_repository.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';

import 'package:screw_calculator/core/season/season_art.dart';
import 'package:screw_calculator/core/season/season_decor.dart';
import 'package:screw_calculator/core/season/season_icon.dart';
import 'package:screw_calculator/core/season/season_intro.dart';
import 'package:screw_calculator/core/season/season_mode.dart';

class _Phone implements AppIcon {
  String? icon;
  int changes = 0;

  @override
  Future<String?> current() async => icon;

  @override
  Future<void> show(String? season) async {
    icon = season;
    changes++;
  }
}

class _Fake
    implements
        DashboardRepository,
        ActiveGameRepository,
        LastGamePublisher,
        LiveGameRepository {
  @override
  dynamic noSuchMethod(Invocation i) => Future<void>.value();
}

void main() {
  const all = SeasonConfig();
  String? on(DateTime d, [SeasonConfig c = all]) {
    final a = resolveSeason(d, c);
    return a == null || a.isUpcoming ? null : a.key;
  }

  test('dates: Ramadan, then Eid the day after, then nothing', () {
    expect(on(DateTime(2027, 2, 7)), isNull);
    expect(on(DateTime(2027, 2, 8)), 'ramadan');
    expect(on(DateTime(2027, 3, 9, 23, 59)), 'ramadan');
    expect(on(DateTime(2027, 3, 10)), 'eid');
    expect(on(DateTime(2027, 3, 14)), isNull);
    expect(on(DateTime(2026, 12, 31)), 'newyear');
    expect(on(DateTime(2027, 1, 2)), 'newyear');
    expect(on(DateTime(2027, 1, 3)), isNull);
    expect(on(DateTime(2027, 5, 3)), 'shamnesim');
  });

  test('a countdown shows on the card but never dresses the app', () {
    final c = SeasonController(now: () => DateTime(2027, 1, 20));
    expect(c.active?.startsIn, 19);
    expect(c.dress, isNull);
    expect(c.icon, isNull);
  });

  test('Remote Config: shift, own dates, switches, preview', () {
    final late = SeasonConfig.parse('{"seasons":{"ramadan":{"shift":1}}}');
    expect(on(DateTime(2027, 2, 8), late), isNull);
    expect(on(DateTime(2027, 3, 10), late), 'ramadan');
    final own = SeasonConfig.parse(
      '{"seasons":{"eid":{"from":"2027-03-12","to":"2027-03-13"}}}',
    );
    expect(on(DateTime(2027, 3, 10), own), isNull);
    expect(on(DateTime(2027, 3, 12), own), 'eid');
    final off = SeasonConfig.parse('{"enabled":false}');
    expect(on(DateTime(2027, 2, 20), off), isNull);
    final preview = SeasonConfig.parse('{"preview":"coast"}');
    expect(on(DateTime(2027, 2, 20), preview), 'coast');
    final noIcon = SeasonController(
      saved: '{"seasons":{"eid":{"icon":false}}}',
      now: () => DateTime(2027, 3, 10),
    );
    expect(noIcon.icon, isNull);
    expect(noIcon.dress, 'eid');
  });

  test('broken Remote Config text gives the defaults', () {
    for (final raw in ['', 'x', '[1]', '{"seasons":{"eid":5}}']) {
      expect(on(DateTime(2027, 3, 10), SeasonConfig.parse(raw)), 'eid');
    }
  });

  test('the icon dresses by itself, goes back, and obeys the switch', () async {
    final phone = _Phone();
    String? season = 'eid';
    var wanted = true;
    final icon = SeasonIcon(
      phone,
      season: () => season,
      wanted: () => wanted,
      changesOnLeaving: false,
    );
    await icon.sync();
    await icon.sync();
    expect((phone.icon, phone.changes), ('eid', 1));
    season = null;
    await icon.sync();
    expect(phone.icon, isNull);
    season = 'ramadan';
    wanted = false;
    await icon.sync();
    expect((phone.icon, phone.changes), (null, 2));
  });

  test('every season has its pictures and its Android and iOS entries', () {
    final manifest = File(
      'android/app/src/main/AndroidManifest.xml',
    ).readAsStringSync();
    expect(manifest, contains('android:name=".MainActivity"'));
    for (final s in seasonPriority) {
      final name = 'Icon${s[0].toUpperCase()}${s.substring(1)}';
      expect(manifest, contains('android:name=".$name"'));
      for (final f in [
        'ios/Runner/Assets.xcassets/$name.appiconset/icon.png',
        'android/app/src/main/res/mipmap-anydpi-v26/ic_$s.xml',
        'android/app/src/main/res/mipmap-xxxhdpi/ic_$s.webp',
      ]) {
        expect(File(f).existsSync(), isTrue, reason: f);
      }
    }
  });

  testWidgets('end-of-game dialog fits a small phone in a season', (t) async {
    t.view
      ..physicalSize = const Size(320, 568)
      ..devicePixelRatio = 1;
    addTearDown(t.view.reset);
    addTearDown(sl.reset);
    final fake = _Fake();
    sl
      ..registerSingleton<SeasonController>(
        SeasonController(saved: '{"preview":"ramadan"}'),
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
    PlayerModel player(int id, int score) {
      final p = PlayerModel(id: id, name: 'P$id');
      for (var i = 0; i < 5; i++) {
        p.addRoundScore(score);
      }
      return p;
    }

    await t.pumpWidget(
      ScreenUtilInit(
        designSize: const Size(414, 896),
        minTextAdapt: true,
        builder: (_, _) => MaterialApp(
          locale: const Locale('ar'),
          theme: AppTheme.dark,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: AppLocalizations.localizationsDelegates,
          home: DashboardScreen(players: [player(1, 2), player(2, 9)]),
        ),
      ),
    );
    await t.pump();
    t.element(find.byType(Scaffold).first).read<DashboardCubit>()
      ..finishAnnounced = false
      ..hideMarquee();
    await t.pump(const Duration(milliseconds: 100));
    await t.pump(const Duration(seconds: 1));
    expect(find.text('رمضان كريم'), findsOneWidget);
    expect(find.byKey(const ValueKey('result-share')), findsOneWidget);
    expect(t.takeException(), isNull);
    await t.pumpWidget(const SizedBox());
    await t.pump(const Duration(seconds: 6));
  });

  for (final season in [null, ...seasonPriority]) {
    testWidgets('$season: intro, header and logo draw', (tester) async {
      tester.view
        ..physicalSize = const Size(320, 568)
        ..devicePixelRatio = 1;
      addTearDown(tester.view.reset);
      await tester.pumpWidget(
        MaterialApp(
          home: SeasonIntro(season: season, title: 't', subtitle: 's'),
        ),
      );
      await tester.pump(const Duration(milliseconds: 900));
      expect(tester.takeException(), isNull);
      await tester.pumpAndSettle();
      await tester.pumpWidget(
        MaterialApp(
          home: Column(
            children: [
              SizedBox(
                height: 120,
                child: SeasonHeaderBackground(
                  season: season,
                  normal: const LinearGradient(
                    colors: [Colors.blue, Colors.red],
                  ),
                  radius: 28,
                ),
              ),
              SeasonLogo(size: 60, season: season),
            ],
          ),
        ),
      );
      expect(tester.takeException(), isNull);
    });
  }
}
