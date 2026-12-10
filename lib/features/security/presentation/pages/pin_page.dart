import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../cubit/pin_cubit.dart';

export '../cubit/pin_cubit.dart' show PinMode;

/// Full-screen 4-digit PIN pad. Pops `true` on success unless an
/// [onSuccess] callback is given (used by the app-start lock).
class PinPage extends StatelessWidget {
  const PinPage({
    super.key,
    required this.mode,
    this.onSuccess,
    this.allowCancel = true,
    this.title,
  });

  final PinMode mode;
  final VoidCallback? onSuccess;
  final bool allowCancel;
  final String? title;

  @override
  Widget build(BuildContext context) {
    final biometricEnabled = context.read<SettingsCubit>().state.biometricEnabled;
    return BlocProvider(
      create: (_) => PinCubit(
        mode: mode,
        verifyPin: sl(),
        setPin: sl(),
        canUseBiometrics: sl(),
        authenticate: sl(),
      )..init(biometricEnabled: biometricEnabled),
      child: _PinView(onSuccess: onSuccess, allowCancel: allowCancel, title: title),
    );
  }
}

class _PinView extends StatelessWidget {
  const _PinView({required this.onSuccess, required this.allowCancel, required this.title});

  final VoidCallback? onSuccess;
  final bool allowCancel;
  final String? title;

  String _title(PinState s) {
    if (s.isVerify) return 'Enter your PIN';
    if (s.step == PinStep.confirm) return 'Confirm your PIN';
    return title ?? 'Create a 4-digit PIN';
  }

  String _subtitle(PinState s) {
    if (s.isVerify) return 'Your notes are protected';
    if (s.step == PinStep.confirm) return 'Type it once more to be sure';
    return 'Used for locked notes and folders';
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final cubit = context.read<PinCubit>();

    return BlocListener<PinCubit, PinState>(
      listenWhen: (a, b) => a.step != b.step || a.attempt != b.attempt,
      listener: (context, state) {
        if (state.step == PinStep.success) {
          if (onSuccess != null) {
            onSuccess!();
          } else {
            Navigator.of(context).pop(true);
          }
        } else if (state.error != null) {
          HapticFeedback.heavyImpact();
        }
      },
      child: Scaffold(
        appBar: allowCancel
            ? AppBar(
                leading: BarIconButton(
                  icon: Icons.close_rounded,
                  tooltip: 'Cancel',
                  onPressed: () => Navigator.of(context).pop(false),
                ),
              )
            : null,
        body: SafeArea(
          child: BlocBuilder<PinCubit, PinState>(
            builder: (context, state) => LayoutBuilder(
              builder: (context, constraints) => SingleChildScrollView(
                child: ConstrainedBox(
                  constraints: BoxConstraints(minHeight: constraints.maxHeight),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const SizedBox(height: 24),
                      Container(
                        width: 72,
                        height: 72,
                        decoration: BoxDecoration(color: ink.accentSoft, shape: BoxShape.circle),
                        child: Icon(Icons.lock_outline_rounded, size: 32, color: ink.onAccentSoft),
                      ),
                      const SizedBox(height: 20),
                      Text(_title(state), style: AppTheme.serif(size: 24, color: ink.ink)),
                      const SizedBox(height: 6),
                      Text(_subtitle(state), style: TextStyle(fontSize: 14, color: ink.inkMuted)),
                      const SizedBox(height: 28),
                      _Dots(filled: state.entered.length, attempt: state.attempt),
                      SizedBox(
                        height: 44,
                        child: Center(
                          child: Text(
                            state.error ?? '',
                            style: TextStyle(color: ink.danger, fontWeight: FontWeight.w500),
                          ),
                        ),
                      ),
                      _Keypad(
                        onDigit: (d) {
                          HapticFeedback.selectionClick();
                          cubit.digit(d);
                        },
                        onBackspace: cubit.backspace,
                        onBiometric: state.biometricAvailable ? cubit.authenticateWithBiometrics : null,
                      ),
                      const SizedBox(height: 32),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// PIN progress dots; shakes once per failed attempt.
class _Dots extends StatelessWidget {
  const _Dots({required this.filled, required this.attempt});

  final int filled;
  final int attempt;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Semantics(
      label: '$filled of ${PinCubit.length} digits entered',
      child: TweenAnimationBuilder<double>(
        key: ValueKey(attempt),
        tween: Tween(begin: attempt == 0 ? 1 : 0, end: 1),
        duration: const Duration(milliseconds: 420),
        builder: (context, t, child) => Transform.translate(
          offset: Offset(math.sin(t * math.pi * 6) * 10 * (1 - t), 0),
          child: child,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(PinCubit.length, (i) {
            final on = i < filled;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 140),
              margin: const EdgeInsets.symmetric(horizontal: 10),
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: on ? ink.accent : Colors.transparent,
                border: Border.all(color: ink.accent, width: 2),
              ),
            );
          }),
        ),
      ),
    );
  }
}

class _Keypad extends StatelessWidget {
  const _Keypad({required this.onDigit, required this.onBackspace, this.onBiometric});

  final ValueChanged<String> onDigit;
  final VoidCallback onBackspace;
  final VoidCallback? onBiometric;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;

    Widget key({required Widget child, required String label, VoidCallback? onTap, bool accent = false}) =>
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
          child: SizedBox.square(
            dimension: 76,
            child: onTap == null
                ? null
                : Semantics(
                    button: true,
                    label: label,
                    child: Material(
                      color: accent ? ink.accentSoft : ink.muted,
                      shape: const CircleBorder(),
                      child: InkWell(
                        customBorder: const CircleBorder(),
                        onTap: onTap,
                        child: Center(child: ExcludeSemantics(child: child)),
                      ),
                    ),
                  ),
          ),
        );

    Widget digit(String d) => key(
          label: d,
          onTap: () => onDigit(d),
          child: Text(d, style: AppTheme.serif(size: 26, weight: FontWeight.w400, color: ink.ink)),
        );

    return Column(
      children: [
        for (final row in const [
          ['1', '2', '3'],
          ['4', '5', '6'],
          ['7', '8', '9'],
        ])
          Row(mainAxisAlignment: MainAxisAlignment.center, children: row.map(digit).toList()),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            key(
              label: 'Unlock with biometrics',
              onTap: onBiometric,
              accent: true,
              child: Icon(Icons.fingerprint_rounded, size: 30, color: ink.onAccentSoft),
            ),
            digit('0'),
            key(
              label: 'Delete',
              onTap: onBackspace,
              child: Icon(Icons.backspace_outlined, size: 24, color: ink.ink),
            ),
          ],
        ),
      ],
    );
  }
}
