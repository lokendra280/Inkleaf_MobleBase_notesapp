import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/app_start_cubit.dart';
import 'onboarding_page.dart';
import 'splash_page.dart';

/// Shows the splash, then the tour on first launch, then [home].
class LaunchFlow extends StatelessWidget {
  const LaunchFlow({super.key, required this.home});

  final Widget home;

  @override
  Widget build(BuildContext context) => BlocBuilder<AppStartCubit, AppStage>(
        builder: (context, stage) {
          final cubit = context.read<AppStartCubit>();
          return AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeOutCubic,
            switchOutCurve: Curves.easeInCubic,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: ScaleTransition(scale: Tween(begin: 0.98, end: 1.0).animate(animation), child: child),
            ),
            child: switch (stage) {
              AppStage.splash => SplashPage(key: const ValueKey(AppStage.splash), onFinished: cubit.splashFinished),
              AppStage.onboarding =>
                OnboardingPage(key: const ValueKey(AppStage.onboarding), onFinished: cubit.finishOnboarding),
              AppStage.home => KeyedSubtree(key: const ValueKey(AppStage.home), child: home),
            },
          );
        },
      );
}
