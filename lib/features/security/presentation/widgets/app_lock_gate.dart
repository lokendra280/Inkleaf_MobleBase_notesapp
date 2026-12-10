import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../settings/presentation/cubit/settings_cubit.dart';
import '../../domain/usecases/security_usecases.dart';
import '../pages/pin_page.dart';

/// Shows the PIN pad on launch when "Lock app on start" is on.
class AppLockGate extends StatefulWidget {
  const AppLockGate({super.key, required this.child});

  final Widget child;

  @override
  State<AppLockGate> createState() => _AppLockGateState();
}

class _AppLockGateState extends State<AppLockGate> {
  late bool _locked;

  @override
  void initState() {
    super.initState();
    _locked = context.read<SettingsCubit>().state.appLockEnabled && sl<HasPin>()();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedSwitcher(
      duration: const Duration(milliseconds: 250),
      child: _locked
          ? PinPage(
              key: const ValueKey('lock'),
              mode: PinMode.verify,
              allowCancel: false,
              onSuccess: () => setState(() => _locked = false),
            )
          : KeyedSubtree(key: const ValueKey('app'), child: widget.child),
    );
  }
}
