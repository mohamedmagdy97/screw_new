import 'package:flutter/material.dart';
import 'package:screw_calculator/core/season/season_scope.dart';
import 'package:screw_calculator/core/season/season_intro.dart';
import 'package:screw_calculator/features/game_mode/presentation/screens/game_mode_screen.dart';
import 'package:screw_calculator/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:screw_calculator/l10n/app_localizations.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  Future<void> getNextPage() async {
    Future.delayed(const Duration(milliseconds: 2600), () async {
      if (!mounted) {
        return;
      }
      syncSeasonIconAfterIntro();
      final bool seenOnboarding = await OnboardingScreen.wasSeen();
      if (!mounted) {
        return;
      }

      Widget gameMode() => const GameMode();
      await Navigator.of(context).pushAndRemoveUntil(
        PageRouteBuilder<void>(
          transitionDuration: const Duration(milliseconds: 400),
          // reverseTransitionDuration: const Duration(milliseconds: 300),
          pageBuilder: (context, animation, secondaryAnimation) =>
              FadeTransition(
                opacity: animation,
                child: SlideTransition(
                  position:
                      Tween<Offset>(
                        begin: const Offset(0, 0.1),
                        end: Offset.zero,
                      ).animate(
                        CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeOutCubic,
                        ),
                      ),
                  child: seenOnboarding
                      ? gameMode()
                      : OnboardingScreen(
                          onDone: () => Navigator.of(context).pushReplacement(
                            MaterialPageRoute<void>(builder: (_) => gameMode()),
                          ),
                        ),
                ),
              ),
        ),
        (route) => false,
      );
    });
  }

  @override
  void initState() {
    getNextPage();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);
    return Scaffold(
      backgroundColor: splashColor,
      body: SeasonBuilder(
        builder: (context, dress, active) => SeasonIntro(
          season: dress,
          title: dress == null || active == null
              ? l10n.heroTagline
              : active.greeting,
          subtitle: l10n.splashSalawat,
        ),
      ),
    );
  }
}
