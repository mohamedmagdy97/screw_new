import 'dart:async';

import 'package:firebase_remote_config/firebase_remote_config.dart';
import 'package:flutter/material.dart';
import 'package:screw_calculator/app/di/service_locator.dart';
import 'package:screw_calculator/core/season/season_icon.dart';
import 'package:screw_calculator/core/season/season_mode.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// ربط وضع المناسبات بالتطبيق: التسجيل، Remote Config، وتبديل الأيقونة.
const _configKey = 'season.config.v1';
const _iconKey = 'season.icon.v1';

/// للتجربة: `flutter run --dart-define=SEASON=ramadan` (أو eid …).
const _preview = String.fromEnvironment('SEASON');

final GlobalKey<NavigatorState> seasonNavigatorKey =
    GlobalKey<NavigatorState>();

SeasonController? get _controller =>
    sl.isRegistered<SeasonController>() ? sl<SeasonController>() : null;

/// مفتاح Remote Config: `season_config` (JSON؛ فاضي = التواريخ الجاهزة).
Future<void> registerSeasons() async {
  final prefs = await SharedPreferences.getInstance();
  final controller = SeasonController(
    saved: _preview.isEmpty
        ? prefs.getString(_configKey) ?? ''
        : '{"preview":"$_preview"}',
  );
  sl
    ..registerSingleton<SeasonController>(controller)
    ..registerSingleton<SeasonIcon>(
      SeasonIcon(
        const ChannelAppIcon(),
        season: () => controller.icon,
        wanted: () => prefs.getBool(_iconKey) ?? true,
      ),
    );
  if (_preview.isEmpty) unawaited(_refresh(controller, prefs));
}

Future<void> _refresh(
  SeasonController controller,
  SharedPreferences prefs,
) async {
  try {
    final rc = FirebaseRemoteConfig.instance;
    await rc.fetchAndActivate();
    final raw = rc.getString('season_config');
    await prefs.setString(_configKey, raw);
    controller.read(raw);
  } catch (_) {
    // المحفوظ يفضل زي ما هو.
  }
}

Future<bool> seasonIconWanted() async =>
    (await SharedPreferences.getInstance()).getBool(_iconKey) ?? true;

Future<void> setSeasonIconWanted(bool value) async {
  await (await SharedPreferences.getInstance()).setBool(_iconKey, value);
  // أندرويد بيغيّرها وانت خارج من التطبيق.
  if (sl.isRegistered<SeasonIcon>() && !sl<SeasonIcon>().changesOnLeaving) {
    await sl<SeasonIcon>().sync();
  }
}

/// iOS بيغيّر الأيقونة والتطبيق مفتوح: بعد الافتتاحية.
void syncSeasonIconAfterIntro() {
  if (sl.isRegistered<SeasonIcon>() && !sl<SeasonIcon>().changesOnLeaving) {
    unawaited(sl<SeasonIcon>().sync());
  }
}

/// المناسبة دلوقتي، للي بيترسم بره شجرة الشاشة (كارت المشاركة).
({String? dress, String? greeting}) get seasonNow {
  final dress = _controller?.dress;
  return (
    dress: dress,
    greeting: dress == null ? null : _controller?.active?.greeting,
  );
}

/// بيعيد بناء الشكل لما المناسبة تتغير. [dress] = null يعني الشكل العادي.
class SeasonBuilder extends StatelessWidget {
  const SeasonBuilder({required this.builder, super.key});

  final Widget Function(
    BuildContext context,
    String? dress,
    ActiveSeason? active,
  )
  builder;

  @override
  Widget build(BuildContext context) {
    final controller = _controller;
    if (controller == null) return builder(context, null, null);
    return ValueListenableBuilder<SeasonConfig>(
      valueListenable: controller,
      builder: (context, _, _) =>
          builder(context, controller.dress, controller.active),
    );
  }
}

/// أندرويد: الأيقونة بتتبدل وانت خارج من الصفحة الأولى بس.
class SeasonHost extends StatefulWidget {
  const SeasonHost({required this.child, super.key});

  final Widget child;

  @override
  State<SeasonHost> createState() => _SeasonHostState();
}

class _SeasonHostState extends State<SeasonHost> with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state != AppLifecycleState.paused || !sl.isRegistered<SeasonIcon>()) {
      return;
    }
    final onHome = !(seasonNavigatorKey.currentState?.canPop() ?? false);
    if (onHome && sl<SeasonIcon>().changesOnLeaving) {
      unawaited(sl<SeasonIcon>().sync());
    }
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
