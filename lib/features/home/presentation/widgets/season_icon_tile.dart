import 'package:flutter/material.dart';
import 'package:screw_calculator/core/season/season_scope.dart';
import 'package:screw_calculator/core/theme/app_palette.dart';
import 'package:screw_calculator/features/home/presentation/widgets/drawer_tile.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';

/// مفتاح «أيقونة المناسبات» (لازم يفضل جوه التطبيق: مراجعة Apple).
class SeasonIconTile extends StatefulWidget {
  const SeasonIconTile({super.key});

  @override
  State<SeasonIconTile> createState() => _SeasonIconTileState();
}

class _SeasonIconTileState extends State<SeasonIconTile> {
  bool _on = true;

  @override
  void initState() {
    super.initState();
    seasonIconWanted().then((v) {
      if (mounted) setState(() => _on = v);
    });
  }

  void _toggle() {
    setState(() => _on = !_on);
    setSeasonIconWanted(_on);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return DrawerTile(
      icon: Icons.celebration_rounded,
      title: l10n.seasonIconTitle,
      subtitle: l10n.seasonIconSubtitle,
      color: context.palette.gold,
      onTap: _toggle,
      trailing: Switch(value: _on, onChanged: (_) => _toggle()),
    );
  }
}
