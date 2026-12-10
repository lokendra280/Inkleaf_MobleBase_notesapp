import 'package:flutter/material.dart';

import '../../../../core/theme/app_palette.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../domain/entities/folder.dart';
import '../../../../core/widgets/common.dart';
import '../../../../l10n/l10n.dart';

class FolderTile extends StatelessWidget {
  const FolderTile({
    super.key,
    required this.folder,
    required this.noteCount,
    required this.subfolderCount,
    required this.onTap,
    required this.onLongPress,
  });

  final Folder folder;
  final int noteCount;
  final int subfolderCount;
  final VoidCallback onTap;
  final VoidCallback onLongPress;

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final color = AppPalette.folderColor(folder.colorIndex);
    final details = [
      context.l10n.noteCount(noteCount),
      if (subfolderCount > 0) context.l10n.folderCount(subfolderCount),
    ].join(' · ');

    return Semantics(
      button: true,
      label: [folder.name, details, if (folder.isLocked) context.l10n.lockedState].join(', '),
      excludeSemantics: true,
      child: InkSurface(
        color: color.withValues(alpha: context.isDark ? 0.2 : 0.14),
        radius: 20,
        onTap: onTap,
        onLongPress: onLongPress,
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  width: 36,
                  height: 36,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(12)),
                  child: const Icon(Icons.folder_outlined, size: 20, color: Colors.white),
                ),
                const Spacer(),
                if (folder.isLocked) AppIcon(AppIcons.lock, size: 16, color: ink.inkMuted),
              ],
            ),
            const Spacer(),
            Text(
              folder.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTheme.serif(size: 16, color: ink.ink),
            ),
            const SizedBox(height: 2),
            Text(details, style: TextStyle(fontSize: 12, color: ink.inkMuted)),
          ],
        ),
      ),
    );
  }
}
