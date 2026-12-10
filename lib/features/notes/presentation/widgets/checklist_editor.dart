import 'package:flutter/material.dart';

import '../../../../core/theme/ink_colors.dart';
import '../../../../core/utils/id.dart';
import '../../../../core/widgets/common.dart';
import '../../domain/entities/checklist_item.dart';
import 'note_card.dart';
import '../../../../l10n/l10n.dart';

/// Editable checklist. The items live in the editor cubit; this widget only
/// owns the text controllers and focus nodes for the rows on screen.
class ChecklistEditor extends StatefulWidget {
  const ChecklistEditor({super.key, required this.items, required this.onChanged, this.header});

  final List<ChecklistItem> items;
  final ValueChanged<List<ChecklistItem>> onChanged;

  /// Scrolls with the list (title, chips, attachments).
  final Widget? header;

  @override
  State<ChecklistEditor> createState() => _ChecklistEditorState();
}

class _ChecklistEditorState extends State<ChecklistEditor> {
  final _controllers = <String, TextEditingController>{};
  final _focusNodes = <String, FocusNode>{};

  @override
  void initState() {
    super.initState();
    if (widget.items.isEmpty) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _add());
    }
  }

  @override
  void didUpdateWidget(covariant ChecklistEditor oldWidget) {
    super.didUpdateWidget(oldWidget);
    final ids = widget.items.map((i) => i.id).toSet();
    for (final id in _controllers.keys.toList()) {
      if (!ids.contains(id)) {
        _controllers.remove(id)?.dispose();
        _focusNodes.remove(id)?.dispose();
      }
    }
  }

  @override
  void dispose() {
    for (final c in _controllers.values) {
      c.dispose();
    }
    for (final f in _focusNodes.values) {
      f.dispose();
    }
    super.dispose();
  }

  TextEditingController _ctrl(ChecklistItem i) =>
      _controllers.putIfAbsent(i.id, () => TextEditingController(text: i.text));

  FocusNode _focus(String id) => _focusNodes.putIfAbsent(id, FocusNode.new);

  void _replace(ChecklistItem updated) => widget.onChanged([
        for (final i in widget.items) i.id == updated.id ? updated : i,
      ]);

  void _add({String? after}) {
    final item = ChecklistItem(id: newId());
    final list = [...widget.items];
    final index = after == null ? list.length : list.indexWhere((i) => i.id == after) + 1;
    list.insert(index.clamp(0, list.length), item);
    widget.onChanged(list);
    WidgetsBinding.instance.addPostFrameCallback((_) => _focus(item.id).requestFocus());
  }

  void _remove(ChecklistItem item) =>
      widget.onChanged(widget.items.where((i) => i.id != item.id).toList());

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final open = widget.items.where((i) => !i.done).toList();
    final done = widget.items.where((i) => i.done).toList();
    final total = widget.items.length;

    return ListView(
      padding: const EdgeInsets.only(bottom: 40),
      keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
      children: [
        if (widget.header != null) widget.header!,
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (total > 0)
                Padding(
                  padding: const EdgeInsets.only(top: 4, bottom: 4),
                  child: Row(
                    children: [
                      Expanded(child: ProgressLine(value: done.length / total)),
                      const SizedBox(width: 10),
                      Text(
                        context.l10n.checklistProgress('${done.length}', '$total'),
                        style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: ink.accent),
                      ),
                    ],
                  ),
                ),
              ...open.map(_row),
              InkWell(
                borderRadius: BorderRadius.circular(12),
                onTap: _add,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Row(children: [
                    Icon(Icons.add_rounded, size: 20, color: ink.accent),
                    const SizedBox(width: 10),
                    Text(context.l10n.addItem, style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700, color: ink.accent)),
                  ]),
                ),
              ),
              if (done.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  context.l10n.completedCount('${done.length}'),
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: ink.inkMuted),
                ),
                ...done.map(_row),
              ],
            ],
          ),
        ),
      ],
    );
  }

  Widget _row(ChecklistItem item) {
    final ink = context.ink;
    return Container(
      key: ValueKey(item.id),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: ink.divider))),
      child: Row(
        children: [
          _CheckBox(value: item.done, onChanged: (v) => _replace(item.copyWith(done: v))),
          const SizedBox(width: 12),
          Expanded(
            child: TextField(
              controller: _ctrl(item),
              focusNode: _focus(item.id),
              textInputAction: TextInputAction.next,
              textCapitalization: TextCapitalization.sentences,
              decoration: bareInputDecoration(hintText: context.l10n.listItemHint),
              style: TextStyle(
                fontSize: 16,
                decoration: item.done ? TextDecoration.lineThrough : null,
                color: item.done ? ink.inkMuted : ink.ink,
              ),
              onChanged: (t) => _replace(item.copyWith(text: t)),
              onSubmitted: (_) => _add(after: item.id),
            ),
          ),
          IconButton(
            tooltip: context.l10n.removeItem,
            icon: AppIcon(AppIcons.close, size: 16, color: ink.inkMuted),
            onPressed: () => _remove(item),
          ),
        ],
      ),
    );
  }
}

class _CheckBox extends StatelessWidget {
  const _CheckBox({required this.value, required this.onChanged});

  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    return Semantics(
      checked: value,
      button: true,
      child: InkResponse(
        radius: 22,
        onTap: () => onChanged(!value),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 150),
          width: value ? 22 : 20,
          height: value ? 22 : 20,
          margin: EdgeInsets.all(value ? 1 : 2),
          decoration: BoxDecoration(
            color: value ? ink.accent : Colors.transparent,
            borderRadius: BorderRadius.circular(value ? 6 : 5.5),
            border: value ? null : Border.all(color: ink.inkMuted, width: 2),
          ),
          child: value ? Icon(Icons.check_rounded, size: 16, color: ink.onAccent) : null,
        ),
      ),
    );
  }
}
