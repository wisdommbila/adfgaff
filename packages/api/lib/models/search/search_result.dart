import 'package:api/models/home/post/post_model.dart';
import 'package:api/models/home/post/user_model.dart';
import 'job_model.dart';
import 'business_model.dart';

class SearchResult {
  final List<PostModel> posts;
  final List<UserModel> users;
  // final List<Job> jobs;
  // final List<Business> businesses;

  SearchResult({
    required this.posts,
    required this.users,
    // required this.jobs,
    // required this.businesses,
  });

  factory SearchResult.fromJson(dynamic json) {
    print('SearchResult.fromJson called with type: ${json.runtimeType}');

    if (json is List) {
      // Handle direct list response
      print('Handling direct list response');
      return SearchResult(
        posts: [],
        users: [],
      );
    } else if (json is Map<String, dynamic>) {
      print('Handling map response with keys: ${json.keys}');

      // Check if this is the expected format with separate lists
      if (json.containsKey('posts') ||
          json.containsKey('users') ||
          json.containsKey('jobs') ||
          json.containsKey('businesses')) {
        // This is the expected format with separate lists
        try {
          return SearchResult(
            posts: json['posts'] != null
                ? (json['posts'] as List)
                    .map((e) => PostModel.fromJson(e))
                    .toList()
                : [],
            users: (json['users'] as List?)
                    ?.map((e) => UserModel.fromJson(e))
                    .toList() ??
                [],
            // jobs: json['jobs'] != null
            //     ? (json['jobs'] as List).map((e) => Job.fromJson(e)).toList()
            //     : [],
            // businesses: json['businesses'] != null
            //     ? (json['businesses'] as List).map((e) => Business.fromJson(e)).toList()
            //     : [],
          );
        } catch (e) {
          print('Error processing separate lists format: $e');
          // If we can't process the separate lists format, return empty lists
          return SearchResult(
            posts: [],
            users: [],
          );
        }
      } else {
        // Unexpected map format
        print('Unexpected map format in SearchResult.fromJson');
        return SearchResult(
          posts: [],
          users: [],
        );
      }
    } else {
      // Unexpected type
      print('Unexpected type in SearchResult.fromJson: ${json.runtimeType}');
      return SearchResult(
        posts: [],
        users: [],
      );
    }
  }
}
