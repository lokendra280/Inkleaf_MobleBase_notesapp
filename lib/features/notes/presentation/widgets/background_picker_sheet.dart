import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/ink_sheet.dart';
import '../cubit/background_picker_cubit.dart';
import '../sketch/sketch_backgrounds.dart';
import '../../../../l10n/l10n.dart';

/// What the user picked: a template id and the page orientation.
typedef BackgroundChoice = ({String id, bool landscape});

/// Full-height sheet for choosing the page a sketch is drawn on.
///
/// Returns null when dismissed. [orientationLocked] disables the
/// portrait/landscape switch, used once the sketch already has ink.
Future<BackgroundChoice?> showBackgroundPicker(
  BuildContext context, {
  required String currentId,
  required bool landscape,
  bool orientationLocked = false,
  String? confirmLabel,
}) {
  return showModalBottomSheet<BackgroundChoice>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    builder: (_) => BlocProvider(
      create: (_) => BackgroundPickerCubit(
        backgroundId: currentId,
        landscape: landscape,
        orientationLocked: orientationLocked,
      ),
      child: FractionallySizedBox(heightFactor: 0.94, child: _PickerView(confirmLabel: confirmLabel)),
    ),
  );
}

class _PickerView extends StatelessWidget {
  const _PickerView({this.confirmLabel});

  /// Defaults to "Use this page".
  final String? confirmLabel;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;

    return SafeArea(
      top: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(height: 10),
          const SheetHandle(),
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 8, 12, 8),
            child: Row(
              children: [
                Expanded(child: Text(context.l10n.choosePage, style: AppTheme.serif(size: 22, color: ink.ink))),
                IconButton(
                  tooltip: context.l10n.close,
                  onPressed: () => Navigator.pop(context),
                  icon: AppIcon(AppIcons.close, color: ink.inkMuted),
                ),
              ],
            ),
          ),
          const _Preview(),
          const SizedBox(height: 14),
          const _CategoryTabs(),
          const SizedBox(height: 6),
          const Expanded(child: _TemplateGrid()),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: SizedBox(
              height: 52,
              child: FilledButton(
                style: FilledButton.styleFrom(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
                  textStyle:
                      Theme.of(context).textTheme.labelLarge?.copyWith(fontSize: 15, fontWeight: FontWeight.w700),
                ),
                onPressed: () {
                  // Read at tap time so the very latest selection is returned.
                  final draft = context.read<BackgroundPickerCubit>().state;
                  Navigator.pop<BackgroundChoice>(context, (id: draft.backgroundId, landscape: draft.landscape));
                },
                child: Text(confirmLabel ?? context.l10n.useThisPage),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// Large preview of the draft page, with its name and the orientation switch.
class _Preview extends StatelessWidget {
  const _Preview();

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final state = context.watch<BackgroundPickerCubit>().state;
    final cubit = context.read<BackgroundPickerCubit>();
    final height = (MediaQuery.sizeOf(context).height * 0.27).clamp(170.0, 280.0);

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      decoration: BoxDecoration(color: ink.panel, borderRadius: BorderRadius.circular(24)),
      child: Column(
        children: [
          SizedBox(
            height: height,
            child: Center(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: AspectRatio(
                  key: ValueKey(state.landscape),
                  aspectRatio: state.landscape ? 4 / 3 : 3 / 4,
                  child: _Page(background: state.background, landscape: state.landscape, radius: 12, elevated: true),
                ),
              ),
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: Text(
                  state.background.name(context.l10n),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTheme.serif(size: 17, color: ink.ink),
                ),
              ),
              _OrientationSwitch(
                landscape: state.landscape,
                locked: state.orientationLocked,
                onChanged: cubit.setLandscape,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _OrientationSwitch extends StatelessWidget {
  const _OrientationSwitch({required this.landscape, required this.locked, required this.onChanged});

  final bool landscape;
  final bool locked;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;

    Widget option(bool value, IconData icon, String label) {
      final selected = landscape == value;
      return Semantics(
        button: true,
        selected: selected,
        enabled: !locked,
        label: label,
        child: GestureDetector(
          onTap: locked ? null : () => onChanged(value),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            width: 44,
            height: 34,
            decoration: BoxDecoration(
              color: selected ? ink.paper : Colors.transparent,
              borderRadius: BorderRadius.circular(17),
            ),
            child: Icon(icon, size: 20, color: selected ? ink.accent : ink.inkMuted),
          ),
        ),
      );
    }

    final control = Opacity(
      opacity: locked ? 0.5 : 1,
      child: Container(
        padding: const EdgeInsets.all(3),
        decoration: BoxDecoration(color: ink.muted, borderRadius: BorderRadius.circular(20)),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            option(false, Icons.crop_portrait_rounded, context.l10n.portrait),
            option(true, Icons.crop_landscape_rounded, context.l10n.landscape),
          ],
        ),
      ),
    );

    return locked ? Tooltip(message: context.l10n.clearToRotate, child: control) : control;
  }
}

class _CategoryTabs extends StatelessWidget {
  const _CategoryTabs();

  @override
  Widget build(BuildContext context) {
    final current = context.select((BackgroundPickerCubit c) => c.state.category);
    final cubit = context.read<BackgroundPickerCubit>();

    return SizedBox(
      height: 36,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: SketchCategory.values.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, i) {
          final category = SketchCategory.values[i];
          return InkPill(
            label: category.label(context.l10n),
            selected: category == current,
            onTap: () => cubit.showCategory(category),
          );
        },
      ),
    );
  }
}

class _TemplateGrid extends StatelessWidget {
  const _TemplateGrid();

  @override
  Widget build(BuildContext context) {
    final state = context.watch<BackgroundPickerCubit>().state;
    final cubit = context.read<BackgroundPickerCubit>();
    final items = state.visible;

    return LayoutBuilder(
      builder: (context, constraints) {
        const padding = 16.0;
        const spacing = 12.0;
        const labelHeight = 26.0;
        final columns = state.landscape ? 2 : 3;
        final tileWidth = (constraints.maxWidth - padding * 2 - spacing * (columns - 1)) / columns;
        final pageHeight = tileWidth * (state.landscape ? 3 / 4 : 4 / 3);

        return GridView.builder(
          key: PageStorageKey(state.category),
          padding: const EdgeInsets.fromLTRB(padding, 10, padding, 8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            mainAxisSpacing: 10,
            crossAxisSpacing: spacing,
            mainAxisExtent: pageHeight + labelHeight,
          ),
          itemCount: items.length,
          itemBuilder: (context, i) {
            final bg = items[i];
            return _TemplateTile(
              background: bg,
              landscape: state.landscape,
              pageHeight: pageHeight,
              selected: bg.id == state.backgroundId,
              onTap: () => cubit.select(bg.id),
            );
          },
        );
      },
    );
  }
}

class _TemplateTile extends StatelessWidget {
  const _TemplateTile({
    required this.background,
    required this.landscape,
    required this.pageHeight,
    required this.selected,
    required this.onTap,
  });

  final SketchBackground background;
  final bool landscape;
  final double pageHeight;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Semantics(
      button: true,
      selected: selected,
      label: context.l10n.backgroundPageLabel(background.name(context.l10n)),
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            SizedBox(
              height: pageHeight,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 150),
                    padding: EdgeInsets.all(selected ? 2.5 : 1),
                    decoration: BoxDecoration(
                      color: selected ? ink.accent : ink.line,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: _Page(background: background, landscape: landscape, radius: selected ? 11.5 : 13),
                  ),
                  if (selected)
                    Positioned(
                      top: 6,
                      right: 6,
                      child: Container(
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(color: ink.accent, shape: BoxShape.circle),
                        child: Icon(Icons.check_rounded, size: 15, color: ink.onAccent),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Text(
              background.name(context.l10n),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 12,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                color: selected ? ink.ink : ink.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// A page of paper showing [background].
class _Page extends StatelessWidget {
  const _Page({required this.background, required this.landscape, required this.radius, this.elevated = false});

  final SketchBackground background;
  final bool landscape;
  final double radius;
  final bool elevated;

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        boxShadow: elevated
            ? [BoxShadow(color: Colors.black.withValues(alpha: 0.10), blurRadius: 18, offset: const Offset(0, 6))]
            : null,
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(radius),
        child: RepaintBoundary(
          child: CustomPaint(painter: SketchBackgroundPainter(background, landscape: landscape, labels: context.l10n)),
        ),
      ),
    );
  }
}
