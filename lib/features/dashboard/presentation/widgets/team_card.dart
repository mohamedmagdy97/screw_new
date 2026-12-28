import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:screw_calculator/core/season/season_scope.dart';
import 'package:screw_calculator/core/season/season_decor.dart';
import 'package:screw_calculator/core/season/season_art.dart';
import 'package:screw_calculator/core/models/player_model.dart';
import 'package:screw_calculator/core/models/team_model_new.dart';
import 'package:screw_calculator/core/routing/fade_animation.dart';
import 'package:screw_calculator/core/theme/app_palette.dart';
import 'package:screw_calculator/core/theme/app_theme.dart';
import 'package:screw_calculator/core/widgets/custom_text.dart';
import 'package:screw_calculator/features/dashboard/presentation/cubit/dashboard_cubit.dart';
import 'package:screw_calculator/features/dashboard/presentation/widgets/player_scores_row.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';

/// بطاقة فريق في وضع الفرق: لاعبان ومجموع الفريق مع إبراز الفريق الفائز.
class TeamCard extends StatelessWidget {
  const TeamCard({
    super.key,
    required this.cubit,
    required this.team,
    required this.isWinning,
  });

  final DashboardCubit cubit;
  final Team team;
  final bool isWinning;

  @override
  Widget build(BuildContext context) {
    final palette = context.palette;
    return SeasonBuilder(
      builder: (context, dress, _) => FadeSlide(
        child: Container(
          padding: const EdgeInsets.all(14),
          margin: const EdgeInsets.symmetric(vertical: 6),
          decoration: isWinning && dress != null
              ? seasonWinnerDecoration(dress, palette.surface, AppRadii.lg)
              : BoxDecoration(
                  color: isWinning
                      ? Color.alphaBlend(
                          palette.brand.withValues(alpha: 0.16),
                          palette.screen,
                        )
                      : palette.surface,
                  borderRadius: BorderRadius.circular(AppRadii.lg),
                  border: Border.all(
                    color: isWinning ? palette.brand : palette.border,
                    width: 1.4,
                  ),
                ),
          child: Column(
            children: [
              if (isWinning && dress != null)
                SeasonMark(size: 44, season: dress),
              CustomText(
                text: '${isWinning ? '👑 ' : ''}${team.name}',
                fontSize: 19.sp,
                fontFamily: AppFonts.bold,
                color: isWinning ? palette.brandSoft : null,
              ),
              _TeamPlayerRow(
                cubit: cubit,
                name: team.playerOne.name,
                player: team.playerOne,
              ),
              _TeamPlayerRow(
                cubit: cubit,
                name: team.playerTwo.name,
                player: team.playerTwo,
              ),
              Divider(color: palette.border),
              CustomText(
                text: AppLocalizations.of(context).teamTotal(team.totalScore),
                fontSize: 20.sp,
                fontWeight: FontWeight.bold,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _TeamPlayerRow extends StatelessWidget {
  const _TeamPlayerRow({
    required this.cubit,
    required this.name,
    required this.player,
  });

  final DashboardCubit cubit;
  final String? name;
  final PlayerModel player;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomText(
            text: name ?? '',
            fontSize: 16.sp,
            fontFamily: AppFonts.bold,
            textAlign: TextAlign.start,
          ),
          const SizedBox(height: 6),
          PlayerScoresRow(cubit: cubit, player: player),
        ],
      ),
    );
  }
}
