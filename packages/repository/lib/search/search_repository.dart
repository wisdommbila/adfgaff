import 'dart:developer';

import 'package:api/configs/configs.dart';
import 'package:api/models/search/search_result.dart';
import 'package:dio/dio.dart';

class SearchRepository {
  Future<SearchResult> searchByQuery(
      String token, String query, String? type) async {
    try {
      print('Searching with query: $query, type: $type');
      final response = await dio.get('/search/',
          options: Options(
            headers: {
              'Authorization': 'Bearer $token',
            },
          ),
          queryParameters: {
            'q': query,
            if (type != null) 'type': type,
          });

      print('Search response type: ${response.data.runtimeType}');
      print('Search response: ${response.data}'); // Debugging line
      final data = response.data;

      // Handle different response formats
      if (data is Map<String, dynamic>) {
        print('Received Map response');
        try {
          final result = data['results'] as Map<String, dynamic>;
          print('Results type: ${result.runtimeType}');
          print('Results keys: ${result.keys}');
          return SearchResult.fromJson(result);
        } catch (e) {
          print('Error processing Map response: $e');
          // If we can't access data['results'], try to use data directly
          print('Trying to use data directly as results');
          return SearchResult.fromJson(data);
        }
      } else if (data is List) {
        // When a specific type is requested, API returns a list directly
        // We need to convert this to the expected format
        log('***check if enter here, Received list response, type: $type');
        final result = _convertListToResult(data, type);
        return SearchResult.fromJson(result);
      } else {
        throw Exception('Unexpected response format: ${data.runtimeType}');
      }
    } catch (e) {
      print('Search error: $e'); // Log the error for debugging
      throw Exception('Failed to load search results: $e');
    }
  }

  /// Converts a list response to the expected result format based on the type
  Map<String, dynamic> _convertListToResult(List data, String? type) {
    log('Converting list to result format, type: $type');
    final result = <String, dynamic>{
      'users': [],
      'posts': [],
      'jobs': [],
      'businesses': [],
    };

    // Put the list data in the appropriate field based on the type
    if (type != null) {
      result[type] = data;
    } else {
      // If type is null but we got a list, default to posts
      result['posts'] = data;
    }

    return result;
  }
}
