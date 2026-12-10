import 'package:equatable/equatable.dart';

/// A recoverable error that crosses a layer boundary.
class Failure extends Equatable {
  const Failure(this.message);

  final String message;

  @override
  List<Object?> get props => [message];
}
