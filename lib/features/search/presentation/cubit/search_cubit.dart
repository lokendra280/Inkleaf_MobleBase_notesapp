import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../notes/domain/entities/note.dart';
import '../../../notes/domain/usecases/note_usecases.dart';

class SearchState extends Equatable {
  const SearchState({this.query = '', this.results = const [], this.searching = false});

  final String query;
  final List<Note> results;
  final bool searching;

  @override
  List<Object?> get props => [query, results, searching];
}

class SearchCubit extends Cubit<SearchState> {
  SearchCubit(this._search) : super(const SearchState());

  final SearchNotes _search;
  Timer? _debounce;

  void onQueryChanged(String query) {
    _debounce?.cancel();
    emit(SearchState(query: query, results: state.results, searching: query.trim().isNotEmpty));
    _debounce = Timer(const Duration(milliseconds: 250), () => _run(query));
  }

  Future<void> _run(String query) async {
    final result = await _search(query);
    if (isClosed || query != state.query) return;
    emit(SearchState(query: query, results: result.valueOrNull ?? const []));
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
