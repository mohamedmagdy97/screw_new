import 'dart:math';

/// أكواد اللعب لايف: 6 حروف/أرقام سهلة القراية (من غير O/0 و I/1/L).
abstract final class LiveCode {
  static const String alphabet = 'ABCDEFGHJKMNPQRSTUVWXYZ23456789';
  static const int length = 6;

  /// صيغة الـ QR القديمة (`screwlive:ABC123`)؛ لسه بنقراها.
  static const String qrPrefix = 'screwlive:';

  static String generate([Random? random]) {
    final r = random ?? Random.secure();
    return String.fromCharCodes(
      List.generate(
        length,
        (_) => alphabet.codeUnitAt(r.nextInt(alphabet.length)),
      ),
    );
  }

  /// صفحة المتابعة من المتصفح (Firebase Hosting، مجلد `hosting/`).
  static const String webUrl = 'https://screw-e662c.web.app/';

  /// رابط اللعبة: بيتكتب في الـ QR ورسالة المشاركة.
  static String link(String code) => '$webUrl?c=$code';

  /// ينضّف المدخل (كود مكتوب أو محتوى QR) ويرجّع الكود، أو null لو مش صالح.
  static String? parse(String? input) {
    if (input == null) return null;
    var s = input.trim();
    if (s.startsWith(webUrl)) {
      s = Uri.tryParse(s)?.queryParameters['c'] ?? '';
    } else if (s.toLowerCase().startsWith(qrPrefix)) {
      s = s.substring(qrPrefix.length);
    }
    s = s.toUpperCase().replaceAll(RegExp(r'[\s-]'), '');
    if (s.length != length) return null;
    for (final c in s.codeUnits) {
      if (!alphabet.codeUnits.contains(c)) return null;
    }
    return s;
  }
}
