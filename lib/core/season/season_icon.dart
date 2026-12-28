import 'dart:io';

import 'package:flutter/services.dart';

/// The phone, as [SeasonIcon] sees it (a fake in tests).
abstract interface class AppIcon {
  /// Null = the normal icon.
  Future<String?> current();
  Future<void> show(String? season);
}

/// `HomeActivity.kt` / `AppDelegate.swift`.
class ChannelAppIcon implements AppIcon {
  const ChannelAppIcon();

  static const _channel = MethodChannel('app/season_icon');

  @override
  Future<String?> current() => _channel.invokeMethod<String>('current');

  @override
  Future<void> show(String? season) =>
      _channel.invokeMethod<void>('show', season);
}

/// Keeps the icon in step with the season, without asking: dressed while a
/// season is on, normal after it. The switch in Settings stops it.
class SeasonIcon {
  SeasonIcon(
    this._icon, {
    required String? Function() season,
    required bool Function() wanted,
    bool? changesOnLeaving,
  }) : _season = season,
       _wanted = wanted,
       changesOnLeaving = changesOnLeaving ?? Platform.isAndroid;

  final AppIcon _icon;
  final String? Function() _season;

  /// The saved switch; true when it was never touched.
  final bool Function() _wanted;

  /// Android may close the window while it swaps, so it waits until the user
  /// leaves. iOS only allows it while the app is open.
  final bool changesOnLeaving;

  /// Puts on the icon that fits now, if it isn't there already. A phone that
  /// refuses keeps the icon it has.
  Future<void> sync() async {
    final fits = _wanted() ? _season() : null;
    try {
      if (await _icon.current() != fits) await _icon.show(fits);
    } on PlatformException {
      return;
    } on MissingPluginException {
      return; // Tests, web, desktop.
    }
  }
}
