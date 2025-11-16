import 'package:equatable/equatable.dart';

abstract class SearchEvent extends Equatable {
  const SearchEvent();

  @override
  List<Object> get props => [];
}

class SearchQueryChanged extends SearchEvent {
  final String token;
  final String query;
  final String? type;

  const SearchQueryChanged(this.token, this.query, {this.type});

  @override
  List<Object> get props => [token, query, type ?? ''];
}
