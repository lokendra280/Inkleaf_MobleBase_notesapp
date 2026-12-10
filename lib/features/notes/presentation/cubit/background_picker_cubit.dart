import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../sketch/sketch_backgrounds.dart';

class BackgroundPickerState extends Equatable {
  const BackgroundPickerState({
    required this.category,
    required this.backgroundId,
    required this.landscape,
    required this.orientationLocked,
  });

  final SketchCategory category;
  final String backgroundId;
  final bool landscape;

  /// True once the sketch has ink: the page can't be rotated any more.
  final bool orientationLocked;

  SketchBackground get background => SketchBackgrounds.byId(backgroundId);
  List<SketchBackground> get visible => SketchBackgrounds.inCategory(category);

  BackgroundPickerState copyWith({SketchCategory? category, String? backgroundId, bool? landscape}) =>
      BackgroundPickerState(
        category: category ?? this.category,
        backgroundId: backgroundId ?? this.backgroundId,
        landscape: landscape ?? this.landscape,
        orientationLocked: orientationLocked,
      );

  @override
  List<Object?> get props => [category, backgroundId, landscape, orientationLocked];
}

/// Draft selection inside the background picker. Nothing reaches the sketch
/// until the user confirms, so closing the sheet discards the draft.
class BackgroundPickerCubit extends Cubit<BackgroundPickerState> {
  BackgroundPickerCubit({required String backgroundId, required bool landscape, required bool orientationLocked})
      : super(BackgroundPickerState(
          category: SketchBackgrounds.byId(backgroundId).category,
          backgroundId: SketchBackgrounds.byId(backgroundId).id,
          landscape: landscape,
          orientationLocked: orientationLocked,
        ));

  void showCategory(SketchCategory category) => emit(state.copyWith(category: category));

  void select(String id) => emit(state.copyWith(backgroundId: id));

  void setLandscape(bool landscape) {
    if (state.orientationLocked) return;
    emit(state.copyWith(landscape: landscape));
  }
}
