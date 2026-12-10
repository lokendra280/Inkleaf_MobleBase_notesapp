import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../../../../l10n/l10n.dart';
import '../cubit/settings_cubit.dart';

/// Name of the language the app is showing, for Settings rows and pills.
String currentLanguageName(BuildContext context) {
  final code = context.watch<SettingsCubit>().state.languageCode;
  final l = context.l10n;
  if (code.isEmpty) return l.systemDefault;
  return L10n.byCode(code)?.nativeName ?? l.systemDefault;
}

/// Lets the user pick the app language, or follow the device.
/// Shared by Settings and the first-run tour.
Future<void> showLanguageSheet(BuildContext context) {
  final settings = context.read<SettingsCubit>();
  final current = settings.state.languageCode;
  final deviceLanguage = L10n.byCode(Localizations.localeOf(context).languageCode);

  Widget check(BuildContext ctx) => Icon(Icons.check_rounded, color: ctx.ink.accent, size: 20);

  return showInkSheet<void>(
    context: context,
    title: context.l10n.language,
    builder: (ctx) => Column(
      children: [
        SheetAction(
          icon: const Icon(Icons.smartphone_rounded),
          label: ctx.l10n.systemDefault,
          // Shows what "system" currently resolves to.
          detail: current.isEmpty ? deviceLanguage?.nativeName : null,
          trailing: current.isEmpty ? check(ctx) : null,
          onTap: () {
            Navigator.pop(ctx);
            settings.setLanguage('');
          },
        ),
        for (final language in L10n.languages)
          SheetAction(
            icon: _CodeBadge(language.code),
            label: language.nativeName,
            trailing: language.code == current ? check(ctx) : null,
            onTap: () {
              Navigator.pop(ctx);
              settings.setLanguage(language.code);
            },
          ),
      ],
    ),
  );
}

/// Two-letter language code in a soft rounded square, in place of an icon.
class _CodeBadge extends StatelessWidget {
  const _CodeBadge(this.code);

  final String code;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Container(
      width: 26,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: ink.accentSoft, borderRadius: BorderRadius.circular(8)),
      child: Text(
        code.toUpperCase(),
        style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w800, letterSpacing: 0.4, color: ink.onAccentSoft),
      ),
    );
  }
}
