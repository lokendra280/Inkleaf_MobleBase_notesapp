import '../error/failure.dart';

/// Either a value or a [Failure]. Use cases return this so the
/// presentation layer never has to catch exceptions.
sealed class Result<T> {
  const Result();

  R fold<R>(R Function(Failure failure) onFailure, R Function(T value) onSuccess) {
    final self = this;
    return switch (self) {
      Ok<T>() => onSuccess(self.value),
      Err<T>() => onFailure(self.failure),
    };
  }

  T? get valueOrNull => switch (this) {
        Ok<T>(:final value) => value,
        Err<T>() => null,
      };
}

final class Ok<T> extends Result<T> {
  const Ok(this.value);
  final T value;
}

final class Err<T> extends Result<T> {
  const Err(this.failure);
  final Failure failure;
}

/// Runs [body] and converts any thrown error into an [Err].
Future<Result<T>> guard<T>(Future<T> Function() body) async {
  try {
    return Ok(await body());
  } catch (e) {
    return Err(Failure(e.toString()));
  }
}
