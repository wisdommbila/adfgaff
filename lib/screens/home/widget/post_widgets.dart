import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/screens/home/widget/post_card.dart';

class PostWidgets extends StatelessWidget {
  const PostWidgets({super.key, required this.posts, required this.time});
  final List<PostModel> posts;
  final String time;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(
        posts.length,
        (index) => PostCard(
          post: posts[index],
          time: time,
        ),
      ),
    );
  }
}
