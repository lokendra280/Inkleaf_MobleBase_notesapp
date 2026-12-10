import 'package:flutter_bloc/flutter_bloc.dart';

/// The tour's current page. The `PageView` reports swipes with [pageChanged];
/// the page listens to this state to animate the dots, buttons and Skip.
class OnboardingCubit extends Cubit<int> {
  OnboardingCubit({required this.pageCount}) : super(0);

  final int pageCount;

  bool get isLast => state == pageCount - 1;

  void pageChanged(int page) {
    final next = page.clamp(0, pageCount - 1);
    if (next != state) emit(next);
  }
}
