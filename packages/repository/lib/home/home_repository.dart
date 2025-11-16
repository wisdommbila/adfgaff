// import 'package:api/api.dart';
// import 'package:api/models/home/post/file_post_model.dart';
// import 'package:twogeda/screens/home/models/home_feeds_response.dart';

// class HomeRepository {
//   final HomeApi homeApi;

//   HomeRepository({required this.homeApi});
//   Future<HomeFeedsResponse> fetchHomeFeeds(String token, [String? page]) async {
//     final data = await homeApi.getHomeFeeds(token, page);

//     // Extract safely
//     final results = data['results'] as List<dynamic>;
//     final next = data['next'] as String?;
//     final previous = data['previous'] as String?;
//     final count = data['count'] as int?;

//     final feeds = results.map((json) => FilePostModel.fromJson(json)).toList();

//     return HomeFeedsResponse(
//       feeds: feeds,
//       nextUrl: next,
//       previousUrl: previous,
//       count: count ?? 0,
//     );
//   }
// }
