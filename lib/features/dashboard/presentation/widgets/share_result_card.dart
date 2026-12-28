import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:screw_calculator/core/season/season_decor.dart';
import 'package:screw_calculator/core/season/season_art.dart';
import 'package:screw_calculator/core/constants/developer_info.dart';
import 'package:screw_calculator/core/theme/app_palette.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';

/// صف في بطاقة المشاركة (لاعب أو فريق) مع مجموعه.
class ShareResultEntry {
  const ShareResultEntry({required this.name, required this.total});

  final String name;
  final int total;
}

/// قالب نتيجة اللعبة الجاهز للمشاركة كصورة (بدل لقطة الشاشة الخام).
///
/// مستقل عن ScreenUtil حتى يمكن تصييره خارج شجرة الواجهة عبر
/// `ScreenshotController.captureFromWidget`.
class ShareResultCard extends StatelessWidget {
  const ShareResultCard({
    super.key,
    required this.entries,
    required this.palette,
    required this.title,
    required this.footer,
    required this.downloadLabel,
    required this.downloadUrl,
    this.winnerBanner,
    this.madeByLabel,
    this.season,
    this.greeting,
  });

  /// ذهبي MegTech (الكارت دايمًا على خلفية بنفسجي غامق).
  static const Color gold = Color(DeveloperInfo.goldOnDark);

  /// مرتّبة تصاعديًا: الأقل مجموعًا (الفائز) أولًا.
  final List<ShareResultEntry> entries;
  final AppPalette palette;
  final String title;
  final String footer;

  /// نص "حمّل التطبيق" بجانب الـ QR، ورابط التحميل المرمّز فيه.
  final String downloadLabel;
  final String downloadUrl;

  /// «🏆 الفايز: ...» تحت العنوان، أو null لو تعادل.
  final String? winnerBanner;

  /// «من» قبل علامة MegTech في آخر الكارت، أو null لإخفائها.
  final String? madeByLabel;

  /// المناسبة وتهنئتها، أو null = شكل الهوية العادي.
  final String? season;
  final String? greeting;

  @override
  Widget build(BuildContext context) {
    final best = entries.isEmpty ? null : entries.first.total;
    return Container(
      width: 360,
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(
        gradient: season == null
            ? palette.brandGradient
            : LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: lookOf(season).sky,
              ),
        borderRadius: BorderRadius.circular(AppRadii.xl),
      ),
      child: Stack(
        children: [
          if (season case final dress?)
            Positioned(
              top: 0,
              left: 0,
              right: 0,
              height: 130,
              child: SeasonOrnaments(season: dress, lantern: 46),
            ),
          Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SeasonLogo(size: season == null ? 64 : 84, season: season),
                const SizedBox(height: 8),
                if (greeting case final text?)
                  Text(
                    text,
                    style: TextStyle(
                      color: lookOf(season).accent,
                      fontSize: 16,
                      fontFamily: AppFonts.bold,
                    ),
                  ),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 22,
                    fontFamily: AppFonts.bold,
                  ),
                ),
                if (winnerBanner case final banner?) ...[
                  const SizedBox(height: 10),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 6,
                    ),
                    decoration: BoxDecoration(
                      color: gold.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(AppRadii.pill),
                      border: Border.all(color: gold),
                    ),
                    child: Text(
                      banner,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: gold,
                        fontSize: 16,
                        fontFamily: AppFonts.bold,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                for (var i = 0; i < entries.length; i++)
                  _Row(
                    rank: i + 1,
                    entry: entries[i],
                    isWinner: entries[i].total == best,
                  ),
                const SizedBox(height: 16),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(AppRadii.md),
                  ),
                  child: Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(5),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: QrImageView(
                          data: downloadUrl,
                          size: 64,
                          padding: EdgeInsets.zero,
                          eyeStyle: const QrEyeStyle(
                            eyeShape: QrEyeShape.square,
                            color: Color(0xFF2E1065),
                          ),
                          dataModuleStyle: const QrDataModuleStyle(
                            dataModuleShape: QrDataModuleShape.square,
                            color: Color(0xFF2E1065),
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              downloadLabel,
                              style: const TextStyle(
                                color: Colors.white,
                                fontSize: 15,
                                fontFamily: AppFonts.bold,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              footer,
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.85),
                                fontSize: 13,
                                fontFamily: AppFonts.regular,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (madeByLabel case final madeBy?) ...[
                  const SizedBox(height: 12),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        madeBy,
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.8),
                          fontSize: 12,
                          fontFamily: AppFonts.regular,
                        ),
                      ),
                      const SizedBox(width: 6),
                      Row(
                        mainAxisSize: MainAxisSize.min,
                        textDirection: TextDirection.ltr,
                        children: [
                          Image.asset(
                            DeveloperInfo.mark,
                            width: 16,
                            height: 16,
                          ),
                          const SizedBox(width: 4),
                          const Text(
                            DeveloperInfo.brand,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                              fontFamily: AppFonts.bold,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Row extends StatelessWidget {
  const _Row({required this.rank, required this.entry, required this.isWinner});

  final int rank;
  final ShareResultEntry entry;
  final bool isWinner;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: isWinner ? 0.26 : 0.14),
        borderRadius: BorderRadius.circular(AppRadii.md),
        border: isWinner
            ? Border.all(color: ShareResultCard.gold, width: 1.5)
            : null,
      ),
      child: Row(
        children: [
          Text(
            isWinner ? '👑' : '$rank',
            style: const TextStyle(color: Colors.white, fontSize: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              entry.name,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 18,
                fontFamily: AppFonts.bold,
              ),
            ),
          ),
          Text(
            '${entry.total}',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 22,
              fontFamily: AppFonts.bold,
            ),
          ),
        ],
      ),
    );
  }
}
