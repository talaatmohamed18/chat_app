import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:flutter/foundation.dart';
import 'package:rxdart/rxdart.dart';

import '../../../../auth/data/models/user_model.dart';
import '../../../data/repo/search_repository.dart';

part 'search_users_event.dart';
part 'search_users_state.dart';

class SearchUsersBloc extends Bloc<SearchUsersEvent, SearchUsersState> {
  final SearchRepository _searchRepository;

  SearchUsersBloc({required SearchRepository searchRepository})
    : _searchRepository = searchRepository,
      super(const SearchUsersState()) {
    on<SearchUsersEvent>(
      _onSearchUsersEvent,
      transformer: (events, mapper) => events
          .debounceTime(const Duration(milliseconds: 500))
          .switchMap(mapper),
    );
  }

  Future<void> _onSearchUsersEvent(
    SearchUsersEvent event,
    Emitter<SearchUsersState> emit,
  ) async {
    emit(state.copyWith(status: SearchUsersStatus.loading));

    try {
      final users = await _searchRepository.searchUsers(event.query);
      emit(state.copyWith(status: SearchUsersStatus.loaded, users: users));
    } catch (error) {
      emit(
        state.copyWith(
          status: SearchUsersStatus.error,
          errorMessage: error.toString(),
        ),
      );
    }
  }
}
