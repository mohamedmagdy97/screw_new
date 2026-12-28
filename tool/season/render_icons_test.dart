// بيرسم أيقونات المناسبات وصورة السبلاش من نفس رسّام التطبيق:
//   flutter test tool/season/render_icons_test.dart
//   /usr/bin/python3 tool/season/season_icons_install.py
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:screw_calculator/core/season/season_art.dart';

const seasons = [
  'ramadan',
  'eid',
  'shamnesim',
  'newyear',
  'backtoschool',
  'coast',
];

Future<void> _save(String path, int px, void Function(Canvas) draw) async {
  final recorder = ui.PictureRecorder();
  draw(Canvas(recorder));
  final image = await recorder.endRecording().toImage(px, px);
  final png = await image.toByteData(format: ui.ImageByteFormat.png);
  File(path)
    ..createSync(recursive: true)
    ..writeAsBytesSync(png!.buffer.asUint8List());
}

void main() {
  testWidgets('render season icons', (t) async {
    await t.runAsync(() async {
      final font = File('assets/fonts/JannaLT-Bold.ttf').readAsBytesSync();
      await (FontLoader(
        'JannaLT-Bold',
      )..addFont(Future.value(ByteData.sublistView(font)))).load();

      for (final s in seasons) {
        await _save('tool/season/out/${s}_1024.png', 1024, (c) {
          paintSeasonScene(c, const Rect.fromLTWH(0, 0, 1024, 1024), s);
          paintSeasonEmblem(c, 1024, s);
        });
        // أندرويد بيعرض التلتين اللي في النص، وغالبًا مقصوصين دايرة.
        await _save('tool/season/out/${s}_adaptive.png', 1536, (c) {
          c.translate(256, 256);
          paintSeasonScene(
            c,
            const Rect.fromLTWH(0, 0, 1024, 1024).inflate(256),
            s,
            decor: false,
          );
          if (s == 'ramadan') {
            paintLantern(c, const Offset(150, -256), 330, 190);
          }
          c
            ..translate(46, 40)
            ..scale(.91);
          paintSeasonEmblem(c, 1024, s);
        });
      }
      // صورة السبلاش الأصلي: الكارت لوحده (بيلبس بعدها في الافتتاحية).
      await _save('tool/season/out/splash_mark.png', 768, (c) {
        paintSeasonEmblem(c, 768, null, word: false);
      });
    });
  });
}
