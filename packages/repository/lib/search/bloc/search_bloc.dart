import 'package:bloc/bloc.dart';
import '../search_repository.dart';
import 'search_event.dart';
import 'search_state.dart';

class SearchBloc extends Bloc<SearchEvent, SearchState> {
  final SearchRepository repository;

  SearchBloc(this.repository) : super(SearchInitial()) {
    on<SearchQueryChanged>((event, emit) async {
      emit(SearchLoading());

      try {
        final response = await repository.searchByQuery(
            event.token, event.query, event.type);
        emit(SearchLoaded(response));
      } catch (e) {
        // Log the error for debugging purposes
        print('Search error: $e');
        emit(SearchError("We have error: $e"));
      }
    });
  }
}
