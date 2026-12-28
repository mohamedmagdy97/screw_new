import 'dart:convert';

import 'package:flutter/foundation.dart';

/// The seasons this app dresses for, in this order when two overlap.
/// Delete the ones that don't suit the app; nothing else needs to change in
/// Dart (their pictures and Android/iOS entries simply go unused).
const seasonPriority = [
  'ramadan',
  'eid',
  'shamnesim',
  'newyear',
  'backtoschool',
  'coast',
];

/// Days before a season when a countdown may show (never the dress itself).
const seasonLeadDays = {'ramadan': 25};

/// The words under the logo in the intro and on the season card.
const seasonGreetings = {
  'ramadan': 'رمضان كريم',
  'eid': 'عيد سعيد',
  'shamnesim': 'شم نسيم سعيد',
  'newyear': 'سنة سعيدة',
  'backtoschool': 'سنة دراسية سعيدة',
  'coast': 'صيف سعيد',
};

/// One season's switches from Remote Config.
@immutable
class SeasonSettings {
  const SeasonSettings({
    this.enabled = true,
    this.from,
    this.to,
    this.shift = 0,
    this.decor = true,
    this.icon = true,
    this.card = true,
    this.title,
    this.body,
  });

  final bool enabled;

  /// Replace the bundled dates (both are needed).
  final DateTime? from, to;

  /// Moves the bundled dates by whole days (the moon was sighted a day off).
  final int shift;

  /// Intro, logo inside the app, backdrop and bottom bar.
  final bool decor;

  /// The icon on the phone.
  final bool icon;

  /// The season card, if the app has one.
  final bool card;

  /// Your own words instead of the bundled ones.
  final String? title, body;
}

/// The whole `season_config` value.
@immutable
class SeasonConfig {
  const SeasonConfig({
    this.enabled = true,
    this.preview,
    this.previewDay,
    this.seasons = const {},
  });

  /// Never throws: a bad field falls back to its default, and anything that
  /// is not a JSON object gives the defaults (every season on).
  factory SeasonConfig.parse(String raw) {
    Object? json;
    try {
      json = jsonDecode(raw);
    } on FormatException {
      return const SeasonConfig();
    }
    if (json is! Map<String, dynamic>) return const SeasonConfig();
    final seasons = <String, SeasonSettings>{};
    if (json['seasons'] case final Map<String, dynamic> list) {
      for (final MapEntry(:key, :value) in list.entries) {
        if (!seasonPriority.contains(key) || value is! Map<String, dynamic>) {
          continue;
        }
        final shift = value['shift'];
        seasons[key] = SeasonSettings(
          enabled: _bool(value['enabled']),
          from: _date(value['from']),
          to: _date(value['to']),
          shift: shift is num ? shift.toInt().clamp(-7, 7) : 0,
          decor: _bool(value['decor']),
          icon: _bool(value['icon']),
          card: _bool(value['card']),
          title: _text(value['title']),
          body: _text(value['body']),
        );
      }
    }
    final preview = json['preview'];
    return SeasonConfig(
      enabled: _bool(json['enabled']),
      preview: seasonPriority.contains(preview) ? preview as String : null,
      previewDay: _date(json['previewDay']),
      seasons: seasons,
    );
  }

  final bool enabled;

  /// A season forced on now (testers only, through a Remote Config condition).
  final String? preview;
  final DateTime? previewDay;
  final Map<String, SeasonSettings> seasons;

  SeasonSettings of(String season) => seasons[season] ?? const SeasonSettings();

  static bool _bool(Object? v) => v is bool ? v : true;

  static String? _text(Object? v) =>
      v is String && v.trim().isNotEmpty ? v.trim() : null;

  /// `2027-02-08` → a local date; anything else → null.
  static DateTime? _date(Object? v) {
    if (v is! String) return null;
    final m = RegExp(r'^(\d{4})-(\d{2})-(\d{2})$').firstMatch(v.trim());
    if (m == null) return null;
    final d = DateTime(
      int.parse(m.group(1)!),
      int.parse(m.group(2)!),
      int.parse(m.group(3)!),
    );
    return d.month == int.parse(m.group(2)!) ? d : null;
  }
}

/// A season on a given day: either [startsIn] days before it (> 0), or
/// [day] 1.. inside it with [daysLeft] days after today.
@immutable
class ActiveSeason {
  const ActiveSeason(
    this.key,
    this.settings, {
    this.startsIn = 0,
    this.day = 0,
    this.daysLeft = 0,
  });

  final String key;
  final SeasonSettings settings;
  final int startsIn, day, daysLeft;

  bool get isUpcoming => startsIn > 0;
  String get greeting => settings.title ?? seasonGreetings[key] ?? '';
}

/// The season on [day]; null on an ordinary day or when switched off.
ActiveSeason? resolveSeason(DateTime day, SeasonConfig config) {
  if (!config.enabled) return null;
  if (config.preview case final preview?) {
    final s = config.of(preview);
    return _at(preview, s, config.previewDay ?? day) ??
        ActiveSeason(preview, s, day: 1);
  }
  for (final season in seasonPriority) {
    final s = config.of(season);
    if (!s.enabled) continue;
    if (_at(season, s, day) case final active?) return active;
  }
  return null;
}

ActiveSeason? _at(String season, SeasonSettings s, DateTime day) {
  for (final w in _windows(season, s, day)) {
    final toStart = _days(day, w.from), toEnd = _days(day, w.to);
    if (toStart <= 0 && toEnd >= 0) {
      return ActiveSeason(season, s, day: 1 - toStart, daysLeft: toEnd);
    }
    if (toStart > 0 && toStart <= (seasonLeadDays[season] ?? 0)) {
      return ActiveSeason(season, s, startsIn: toStart);
    }
  }
  return null;
}

List<SeasonWindow> _windows(String season, SeasonSettings s, DateTime day) {
  final from = s.from, to = s.to;
  if (from != null && to != null && !to.isBefore(from)) {
    return [(from: from, to: to)];
  }
  DateTime move(DateTime d) => DateTime(d.year, d.month, d.day + s.shift);
  return [
    for (final w in bundledSeasonWindows(season, day))
      (from: move(w.from), to: move(w.to)),
  ];
}

/// Calendar days, through UTC: a clock change never makes a 23-hour day.
int _days(DateTime a, DateTime b) => DateTime.utc(
  b.year,
  b.month,
  b.day,
).difference(DateTime.utc(a.year, a.month, a.day)).inDays;

/// The season now, for every widget and for the icon.
class SeasonController extends ValueNotifier<SeasonConfig> {
  /// [saved]: the text the last launch read, so the first frame is right.
  SeasonController({String saved = '', DateTime Function()? now})
    : _now = now ?? DateTime.now,
      super(SeasonConfig.parse(saved));

  final DateTime Function() _now;

  /// Remote Config was read. Keep [raw] in preferences for the next launch.
  void read(String raw) => value = SeasonConfig.parse(raw);

  /// Counting down or on; for the season card.
  ActiveSeason? get active => resolveSeason(_now(), value);

  /// What the app wears (intro, logo, backdrop, bar); never in a countdown.
  String? get dress => _on((s) => s.decor);

  /// What the phone's icon wears; never in a countdown.
  String? get icon => _on((s) => s.icon);

  String? _on(bool Function(SeasonSettings) wanted) {
    final a = active;
    return a == null || a.isUpcoming || !wanted(a.settings) ? null : a.key;
  }
}

/// One stretch of a season, both ends included (local calendar dates).
typedef SeasonWindow = ({DateTime from, DateTime to});

/// Every bundled window of [season] near [around] (the year before, that
/// year and the next), oldest first. Empty for an unknown season.
List<SeasonWindow> bundledSeasonWindows(String season, DateTime around) {
  DateTime add(DateTime d, int days) => DateTime(d.year, d.month, d.day + days);
  final y = around.year;
  final years = [y - 1, y, y + 1];
  final List<SeasonWindow> list = switch (season) {
    'ramadan' => [for (final s in _ramadanStarts) (from: s, to: add(s, 29))],
    'eid' => [
      for (final s in [..._eidFitrStarts, ..._eidAdhaStarts])
        (from: s, to: add(s, 3)),
    ],
    'shamnesim' => [
      for (final s in _shamNesim) (from: add(s, -1), to: add(s, 1)),
    ],
    'newyear' => [
      for (final yy in years)
        (from: DateTime(yy - 1, 12, 26), to: DateTime(yy, 1, 2)),
    ],
    'coast' => [
      for (final yy in years)
        (from: DateTime(yy, 6, 15), to: DateTime(yy, 9, 14)),
    ],
    'backtoschool' => [
      for (final yy in years)
        (from: DateTime(yy, 9, 15), to: DateTime(yy, 10, 10)),
    ],
    _ => <SeasonWindow>[],
  };
  return list..sort((a, b) => a.from.compareTo(b.from));
}

// Approximate first day of Ramadan.
final _ramadanStarts = [
  DateTime(2026, 2, 18),
  DateTime(2027, 2, 8),
  DateTime(2028, 1, 28),
  DateTime(2029, 1, 16),
  DateTime(2030, 1, 5),
  DateTime(2030, 12, 26),
];

// Eid al-Fitr: first of Shawwal (day after Ramadan ends).
final _eidFitrStarts = [
  DateTime(2026, 3, 20),
  DateTime(2027, 3, 10),
  DateTime(2028, 2, 27),
  DateTime(2029, 2, 15),
  DateTime(2030, 2, 5),
];

// Eid al-Adha: 10 Dhu al-Hijjah.
final _eidAdhaStarts = [
  DateTime(2026, 5, 27),
  DateTime(2027, 5, 17),
  DateTime(2028, 5, 5),
  DateTime(2029, 4, 24),
  DateTime(2030, 4, 14),
];

// Sham el-Nessim: the Monday after Coptic (Orthodox) Easter.
final _shamNesim = [
  DateTime(2026, 4, 13),
  DateTime(2027, 5, 3),
  DateTime(2028, 4, 17),
  DateTime(2029, 4, 9),
  DateTime(2030, 4, 29),
];
