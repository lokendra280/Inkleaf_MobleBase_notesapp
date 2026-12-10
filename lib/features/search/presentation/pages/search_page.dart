import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/di/injection.dart';
import '../../../../core/theme/ink_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../folders/domain/entities/folder_tree.dart';
import '../../../folders/presentation/cubit/folders_cubit.dart';
import '../../../notes/presentation/widgets/note_actions.dart';
import '../cubit/search_cubit.dart';
import '../../../../l10n/l10n.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
        create: (_) => sl<SearchCubit>(),
        child: const _SearchView(),
      );
}

class _SearchView extends StatefulWidget {
  const _SearchView();

  @override
  State<_SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<_SearchView> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ink = context.ink;
    final locked = context.select((FoldersCubit c) => c.state.folders.lockedIds());
    final search = context.read<SearchCubit>();

    return Scaffold(
      appBar: AppBar(
        leading: const InkBackButton(),
        titleSpacing: 0,
        toolbarHeight: 64,
        title: Padding(
          padding: const EdgeInsets.only(right: 16),
          child: SizedBox(
            height: 44,
            child: TextField(
              controller: _controller,
              autofocus: true,
              textInputAction: TextInputAction.search,
              style: TextStyle(fontSize: 15, color: ink.ink),
              onChanged: search.onQueryChanged,
              decoration: InputDecoration(
                hintText: context.l10n.searchHint,
                contentPadding: EdgeInsets.zero,
                border: OutlineInputBorder(borderRadius: BorderRadius.circular(22), borderSide: BorderSide.none),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(22),
                  borderSide: BorderSide.none,
                ),
                prefixIcon: AppIcon(AppIcons.search, size: 18, color: ink.inkMuted),
                suffixIcon: ListenableBuilder(
                  listenable: _controller,
                  builder: (context, _) => _controller.text.isEmpty
                      ? const SizedBox.shrink()
                      : IconButton(
                          tooltip: context.l10n.clear,
                          icon: AppIcon(AppIcons.close, size: 16, color: ink.inkMuted),
                          onPressed: () {
                            _controller.clear();
                            search.onQueryChanged('');
                          },
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
      body: BlocBuilder<SearchCubit, SearchState>(
        builder: (context, state) {
          if (state.query.trim().isEmpty) {
            return Center(
              child: SingleChildScrollView(
                child: EmptyState(
                  icon: const Icon(Icons.manage_search_rounded),
                  title: context.l10n.findAnythingTitle,
                  message: context.l10n.findAnythingMessage,
                ),
              ),
            );
          }
          if (state.results.isEmpty) {
            return state.searching
                ? const Center(child: CircularProgressIndicator())
                : Center(
                    child: SingleChildScrollView(
                      child: EmptyState(
                        icon: const Icon(Icons.search_off_rounded),
                        title: context.l10n.nothingFound,
                        message: context.l10n.noMatches(state.query.trim()),
                      ),
                    ),
                  );
          }
          final count = state.results.length;
          return CustomScrollView(
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            slivers: [
              SliverToBoxAdapter(child: SectionLabel(context.l10n.resultCount(count))),
              NotesSliver(notes: state.results, isGrid: false, lockedFolderIds: locked),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Text(
                    context.l10n.lockedTitleOnly,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: ink.inkMuted),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
