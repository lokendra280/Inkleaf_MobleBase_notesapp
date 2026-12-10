import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';

enum AuthStatus { unavailable, signedOut, signingIn, signedIn }

class AuthState extends Equatable {
  const AuthState({required this.status, this.user, this.failure, this.attempt = 0});

  final AuthStatus status;
  final AppUser? user;

  /// Why the last sign-in failed, for a snack bar. Cleared on the next try.
  final AuthFailure? failure;

  /// Bumped on every failure so the page shows a message once per failure.
  final int attempt;

  bool get isAvailable => status != AuthStatus.unavailable;
  bool get isBusy => status == AuthStatus.signingIn;

  @override
  List<Object?> get props => [status, user, failure, attempt];
}

/// Optional Google account. Follows Firebase's session, so a sign-in made
/// on an earlier launch shows up straight away.
class AuthCubit extends Cubit<AuthState> {
  AuthCubit(this._repo) : super(_initial(_repo)) {
    if (_repo.isAvailable) {
      _sub = _repo.userChanges.listen((user) {
        if (state.isBusy) return; // signInWithGoogle emits the result itself.
        emit(AuthState(status: user == null ? AuthStatus.signedOut : AuthStatus.signedIn, user: user,
            attempt: state.attempt));
      });
    }
  }

  final AuthRepository _repo;
  StreamSubscription<AppUser?>? _sub;

  static AuthState _initial(AuthRepository repo) {
    if (!repo.isAvailable) return const AuthState(status: AuthStatus.unavailable);
    final user = repo.currentUser;
    return AuthState(status: user == null ? AuthStatus.signedOut : AuthStatus.signedIn, user: user);
  }

  Future<void> signInWithGoogle() async {
    if (!state.isAvailable || state.isBusy) return;
    emit(AuthState(status: AuthStatus.signingIn, attempt: state.attempt));
    try {
      final user = await _repo.signInWithGoogle();
      if (isClosed) return;
      emit(AuthState(status: user == null ? AuthStatus.signedOut : AuthStatus.signedIn, user: user,
          attempt: state.attempt));
    } on AuthException catch (e) {
      if (isClosed) return;
      emit(AuthState(status: AuthStatus.signedOut, failure: e.failure, attempt: state.attempt + 1));
    } catch (_) {
      if (isClosed) return;
      emit(AuthState(status: AuthStatus.signedOut, failure: AuthFailure.failed, attempt: state.attempt + 1));
    }
  }

  Future<void> signOut() async {
    if (state.status != AuthStatus.signedIn) return;
    await _repo.signOut();
    if (!isClosed) emit(AuthState(status: AuthStatus.signedOut, attempt: state.attempt));
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
