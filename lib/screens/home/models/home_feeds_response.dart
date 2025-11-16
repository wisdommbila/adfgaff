import 'package:api/models/home/post/file_post_model.dart';
import 'package:api/models/home/post/post_model.dart';

class HomeFeedsResponse {
  final List<PostModel> feeds;
  final String? nextUrl;
  final String? previousUrl;
  final int count;

  HomeFeedsResponse({
    required this.feeds,
    required this.nextUrl,
    required this.previousUrl,
    required this.count,
  });
}
