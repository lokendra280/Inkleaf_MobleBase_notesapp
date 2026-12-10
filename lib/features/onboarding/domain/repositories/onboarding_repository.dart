/// Remembers whether this install has finished the first-run tour.
abstract interface class OnboardingRepository {
  bool get isComplete;

  Future<void> markComplete();
}
