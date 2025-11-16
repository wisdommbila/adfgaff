import 'dart:developer';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:api/api.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/home/view_feed.dart';
import 'package:twogeda/screens/home/widget/post/post_files_widget.dart';
import 'package:twogeda/screens/home/widget/post_engagement_widget.dart';
import 'package:readmore/readmore.dart';
import 'package:twogeda/screens/profile/profile_screen.dart';

class PostCard extends StatelessWidget {
  const PostCard({
    super.key,
    required this.post,
    required this.time,
    this.repostTime,
    this.onSave,
    this.onPromote,
    this.onEdit,
    this.onDelete,
  });

  final PostModel post;
  final String time;
  final String? repostTime;
  final void Function()? onSave;
  final void Function()? onPromote;
  final void Function()? onEdit;
  final void Function()? onDelete;

  /// Safely returns either a valid network URL or a placeholder asset path.
  String _getProfileImageUrl(PostModel displayPost) {
    final url = displayPost.user.profilePicture;
    if (url == null || url.isEmpty || url.toLowerCase() == 'null') {
      return ImageConstant.lifestyleAvatar; // asset placeholder
    }
    return url;
  }

  @override
  Widget build(BuildContext context) {
    final displayPost = post.isRepost ? post.repost! : post;

    return GestureDetector(
      onTap: () {
        print(displayPost.id);
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => ViewFeed(post: displayPost),
          ),
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
        decoration: BoxDecoration(
          color: Colors.white,
        ),
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 25.0, right: 25, top: 10),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (post.isRepost) _buildRepostHeader(post, repostTime),
                  if (post.isRepost) const SizedBox(height: 12),
                  _buildHeader(context, displayPost),
                  const SizedBox(height: 15),
                  Opacity(
                    opacity: 0.6,
                    child: Container(
                      height: 2,
                      decoration: BoxDecoration(
                        color: Colors.black.withAlpha(20),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 4,
                            spreadRadius: 0,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _buildTextContent(displayPost),
                  const SizedBox(height: 8),
                  TaggedUsersWidget(taggedUsers: post.taggedUsers),
                  const SizedBox(height: 6),
                  HashTagsWidget(hashTags: post.hashtags),
                  const SizedBox(height: 12),
                  if (displayPost.files.isNotEmpty)
                    PostFilesWidget(files: displayPost.files),
                  if (displayPost.files.isNotEmpty) const SizedBox(height: 5),
                  PostEngagementWidget(
                    post: post,
                    onSave: onSave,
                    onPromote: onPromote,
                    onEdit: onEdit,
                    onDelete: onDelete,
                    time: time,
                    repostTime: repostTime,
                  ),
                ],
              ),
            ),

            Divider(
              height: 1,
              thickness: 0.5,
            )
          ],
        ),
      ),
    );
  }

  Widget _buildRepostHeader(PostModel post, String? repostTime) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: SizeUtils.width,
          height: 30,
          padding: const EdgeInsets.symmetric(horizontal: 10)
              .copyWith(left: 15, top: 7, bottom: 7),
          decoration: BoxDecoration(
            color: theme.primaryColor,
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18),
              topRight: Radius.circular(18),
            ),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    post.user.username ?? '',
                    style: theme.textTheme.titleMedium!.copyWith(
                      color: appTheme.whiteA700,
                    ),
                  ),
                  Text(
                    ' shared',
                    style: theme.textTheme.titleMedium!.copyWith(
                      fontSize: 12.fSize,
                      color: appTheme.whitePurple,
                    ),
                  ),
                ],
              ),
              Text(
                repostTime ?? 'now',
                style: theme.textTheme.titleMedium!.copyWith(
                  fontSize: 12.fSize,
                  color: appTheme.whitePurple,
                ),
              ),
            ],
          ),
        ),
        SizedBox(height: 10.v),
        ReadMoreText(
          post.textContent,
          style: theme.textTheme.bodyMedium,
          textAlign: TextAlign.justify,
          trimMode: TrimMode.Length,
          trimLength: 170,
          colorClickableText: Colors.pink,
          moreStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        TaggedUsersWidget(taggedUsers: post.taggedUsers),
        const SizedBox(height: 5),
        HashTagsWidget(hashTags: post.hashtags),
      ],
    );
  }


  Widget _buildHeader(BuildContext context, displayPost) {
    return Row(
      children: [
        GestureDetector(
          onTap: () {
            print("Profile Id: ${displayPost.user.id}");
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(
                  isMyProfile: false,
                  profileId: displayPost.user.id.toString(),
                ),
              ),
            );
          },
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              border: Border.all(
                color: theme.primaryColor.withOpacity(0.2),
                width: 2,
              ),
            ),
            child: CustomImageView(
              imagePath: _getProfileImageUrl(displayPost),
              height: 50.v,
              width: 50.h,
              radius: BorderRadius.circular(23),
              fit: BoxFit.cover,
            ),
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: Text(
                      '${displayPost.user.firstName ?? ''} ${displayPost.user.lastName ?? ''}',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: appTheme.black900,
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  if (displayPost.user.isVerified == true)
                    Padding(
                      padding: const EdgeInsets.only(left: 4),
                      child: Icon(
                        Icons.verified,
                        color: theme.primaryColor,
                        size: 18,
                      ),
                    ),
                ],
              ),
              const SizedBox(height: 2),
              Row(
                children: [
                  Text(
                    '@${displayPost.user.username ?? ''}',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: appTheme.blueGray500.withOpacity(0.8),
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                  Text(
                    ' · ',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: appTheme.blueGray500.withOpacity(0.6),
                    ),
                  ),
                  Spacer(),
                  Text(
                    time,
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: appTheme.blueGray500.withOpacity(0.8),
                      fontSize: 14,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildTextContent(PostModel displayPost) {
    if (displayPost.textContent.isEmpty) return const SizedBox.shrink();

    return ReadMoreText(
      displayPost.textContent,
      style: theme.textTheme.bodyLarge!.copyWith(
        color: appTheme.black900,
        fontSize: 15,
        height: 1.4,
      ),
      textAlign: TextAlign.start,
      trimMode: TrimMode.Length,
      trimLength: 200,
      colorClickableText: theme.primaryColor,
      moreStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: theme.primaryColor,
      ),
      lessStyle: TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: theme.primaryColor,
      ),
    );
  }
}

class TaggedUsersWidget extends StatelessWidget {
  final List<TaggedUser> taggedUsers;
  final Color? textColor;

  const TaggedUsersWidget({
    super.key,
    required this.taggedUsers,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    if (taggedUsers.isEmpty) return const SizedBox.shrink();

    return Wrap(
      children: taggedUsers.map((user) {
        return GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => ProfileScreen(
                  isMyProfile: false,
                  profileId: user.id.toString(),
                ),
              ),
            );
          },
          child: Container(
            margin: const EdgeInsets.only(right: 8, bottom: 4),
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: (textColor != null ? textColor! : theme.primaryColor)
                  .withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Text(
              '@${user.username}',
              style: TextStyle(
                color: textColor ?? theme.primaryColor,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}

class HashTagsWidget extends StatelessWidget {
  final List<Hashtag> hashTags;
  final Color? textColor;

  const HashTagsWidget({
    super.key,
    required this.hashTags,
    this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    if (hashTags.isEmpty) return const SizedBox.shrink();

    return Wrap(
      children: hashTags.map((tag) {
        return GestureDetector(
          onTap: () {
            // Handle hashtag tap
          },
          child: Container(
            margin: const EdgeInsets.only(right: 8, bottom: 4),
            child: Text(
              '#${tag.name}',
              style: TextStyle(
                color: textColor ?? theme.primaryColor,
                fontWeight: FontWeight.w500,
                fontSize: 13,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }
}
