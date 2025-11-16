import 'search_result.dart';

class SearchResponse {
  final int count;
  final String? next;
  final String? previous;
  final List<SearchResult> results;

  SearchResponse({
    required this.count,
    this.next,
    this.previous,
    required this.results,
  });

  factory SearchResponse.fromJson(Map<String, dynamic> json) {
    return SearchResponse(
      count: json['count'],
      next: json['next'],
      previous: json['previous'],
      results: (json['results'] as List)
          .map((item) => SearchResult.fromJson(item))
          .toList(),
    );
  }
}
