import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../l10n/l10n.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/domain/repositories/auth_repository.dart';
import '../../../auth/presentation/cubit/auth_cubit.dart';

/// Profile card at the top of Settings: the Google profile when signed in,
/// otherwise an optional "Continue with Google". Hidden where sign-in isn't
/// offered (iOS for now, or a build without Firebase).
class AccountCard extends StatelessWidget {
  const AccountCard({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<AuthCubit, AuthState>(
      listenWhen: (a, b) => a.attempt != b.attempt && b.failure != null,
      listener: (context, state) => showSnack(
        context,
        state.failure == AuthFailure.network ? context.l10n.signInNetworkError : context.l10n.signInFailed,
      ),
      builder: (context, state) {
        if (!state.isAvailable) return const SizedBox.shrink();
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
          child: AnimatedSize(
            duration: const Duration(milliseconds: 220),
            curve: Curves.easeOutCubic,
            alignment: Alignment.topCenter,
            child: state.user != null ? _SignedIn(user: state.user!) : _SignedOut(busy: state.isBusy),
          ),
        );
      },
    );
  }
}

class _SignedIn extends StatelessWidget {
  const _SignedIn({required this.user});

  final AppUser user;

  Future<void> _confirmSignOut(BuildContext context) async {
    final l = context.l10n;
    final cubit = context.read<AuthCubit>();
    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(l.signOutTitle),
        content: Text(l.signOutMessage),
        actions: [
          TextButton(onPressed: () => Navigator.pop(ctx, false), child: Text(l.cancel)),
          FilledButton(onPressed: () => Navigator.pop(ctx, true), child: Text(l.signOut)),
        ],
      ),
    );
    if (ok != true) return;
    await cubit.signOut();
    if (context.mounted) showSnack(context, l.signedOutSnack);
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    return Semantics(
      container: true,
      label: l.signedInAs(user.displayName ?? ''),
      child: InkSurface(
        padding: const EdgeInsets.fromLTRB(14, 14, 8, 14),
        radius: 20,
        child: Row(
          children: [
            _Avatar(user: user, size: 52),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    user.name?.trim().isNotEmpty == true ? user.name!.trim() : l.signedInWithGoogle,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTheme.serif(size: 18, color: ink.ink),
                  ),
                  if (user.email != null) ...[
                    const SizedBox(height: 2),
                    Text(
                      user.email!,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(fontSize: 13, color: ink.inkMuted),
                    ),
                  ],
                  const SizedBox(height: 6),
                  _GoogleChip(label: l.signedInWithGoogle),
                ],
              ),
            ),
            TextButton(
              onPressed: () => _confirmSignOut(context),
              style: TextButton.styleFrom(foregroundColor: ink.inkMuted),
              child: Text(l.signOut),
            ),
          ],
        ),
      ),
    );
  }
}

class _SignedOut extends StatelessWidget {
  const _SignedOut({required this.busy});

  final bool busy;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final l = context.l10n;
    return InkSurface(
      padding: const EdgeInsets.all(16),
      radius: 20,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(color: ink.accentSoft, shape: BoxShape.circle),
                child: Icon(Icons.person_outline_rounded, size: 28, color: ink.onAccentSoft),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(l.accountTitle, style: AppTheme.serif(size: 18, color: ink.ink)),
                    const SizedBox(height: 2),
                    Text(l.accountOptional, style: TextStyle(fontSize: 13, height: 1.35, color: ink.inkMuted)),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          FilledButton.icon(
            // Stays in full colour while busy so the spinner reads; the cubit
            // ignores taps during a sign-in.
            onPressed: context.read<AuthCubit>().signInWithGoogle,
            style: FilledButton.styleFrom(minimumSize: const Size(0, 48)),
            icon: busy
                ? SizedBox.square(
                    dimension: 18,
                    child: CircularProgressIndicator(strokeWidth: 2, color: ink.onAccent),
                  )
                : const _GoogleMark(size: 18),
            label: Text(l.continueWithGoogle),
          ),
        ],
      ),
    );
  }
}

/// Profile photo, falling back to initials when there's none or it can't load.
class _Avatar extends StatelessWidget {
  const _Avatar({required this.user, required this.size});

  final AppUser user;
  final double size;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final initials = Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: ink.accent, shape: BoxShape.circle),
      child: Text(user.initials, style: AppTheme.serif(size: size * 0.38, color: ink.onAccent)),
    );
    final url = user.photoUrl;
    if (url == null || url.isEmpty) return initials;
    return Container(
      width: size,
      height: size,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: ink.accentSoft, width: 2)),
      child: ClipOval(
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) => initials,
          loadingBuilder: (context, child, progress) => progress == null ? child : ColoredBox(color: ink.accentSoft),
        ),
      ),
    );
  }
}

class _GoogleChip extends StatelessWidget {
  const _GoogleChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Container(
      padding: const EdgeInsets.fromLTRB(6, 3, 9, 3),
      decoration: BoxDecoration(color: ink.accentSoft, borderRadius: BorderRadius.circular(99)),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          const _GoogleMark(size: 12, onLight: true),
          const SizedBox(width: 5),
          Text(label, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, color: ink.onAccentSoft)),
        ],
      ),
    );
  }
}

/// A simple "G" badge marking Google sign-in. A plain white disc with a
/// bold G, so it reads on the accent button and on soft chips alike.
class _GoogleMark extends StatelessWidget {
  const _GoogleMark({required this.size, this.onLight = false});

  final double size;
  final bool onLight;

  @override
  Widget build(BuildContext context) => Container(
        width: size,
        height: size,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: onLight ? Border.all(color: const Color(0x22000000)) : null,
        ),
        child: Text(
          'G',
          style: TextStyle(
            fontSize: size * 0.68,
            height: 1,
            fontWeight: FontWeight.w800,
            color: const Color(0xFF4285F4),
          ),
        ),
      );
}
