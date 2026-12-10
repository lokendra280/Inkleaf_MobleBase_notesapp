import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/repositories/onboarding_repository.dart';

/// What the app shows at launch: splash, then the tour once, then home.
enum AppStage { splash, onboarding, home }

class AppStartCubit extends Cubit<AppStage> {
  AppStartCubit(this._repo) : super(AppStage.splash);

  final OnboardingRepository _repo;

  /// Called when the splash animation ends.
  void splashFinished() {
    if (state != AppStage.splash) return;
    emit(_repo.isComplete ? AppStage.home : AppStage.onboarding);
  }

  /// Called from "Get started" or "Skip"; the tour never shows again.
  Future<void> finishOnboarding() async {
    if (state != AppStage.onboarding) return;
    await _repo.markComplete();
    if (!isClosed) emit(AppStage.home);
  }
}
