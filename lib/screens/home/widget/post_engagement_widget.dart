import 'dart:convert';
import 'dart:developer';

import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get/get.dart';
import 'package:share_plus/share_plus.dart';
import 'package:twogeda/core/providers/post_provider.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:repository/home/home.dart';
import 'package:twogeda/screens/home/share_post_screen.dart';
import 'package:twogeda/screens/home/widget/post/report_post_screen.dart';
import 'package:twogeda/screens/home/widget/reaction_selector.dart';

import '../../../core/app_export.dart';
import '../../../widgets/custom_text_form_field.dart';
import '../../../widgets/custom_toast.dart';
import '../../auth/token_manager.dart';
import '../../profile/profile_screen.dart';
import '../models/reaction_type.dart';

class PostEngagementWidget extends StatefulWidget {
  const PostEngagementWidget({
    super.key,
    required this.post,
    required this.onSave,
    required this.onPromote,
    this.onEdit,
    this.onDelete,
    required this.time,
    this.repostTime,
  });

  final PostModel post;
  final String time;
  final String? repostTime;
  final void Function()? onSave;
  final void Function()? onPromote;
  final void Function()? onEdit;
  final void Function()? onDelete;

  @override
  State<PostEngagementWidget> createState() => _PostEngagementWidgetState();
}

class _PostEngagementWidgetState extends State<PostEngagementWidget> {
  int userId = 0;
  late ProfileInfo userInfo;
  PostEngagementModel? postEngagement;
  int? selectedReaction;
  bool iReacted = false;
  int iReactionType = 0;
  bool isOwner = false;

  @override
  void initState() {
    super.initState();
    _loadUser();

    Future.delayed(Duration(seconds: 1), () {});
  }

  void checkIsOwner() async {
    print("TIKTOK");
    log('Current User: $userId');
    print('Post User: ${widget.post.user.id}');
    print('Post User: ${widget.post.user.email}');
    print('Post User: ${userId}');
    if (mounted) {
      print("TIKTOK1");
      WidgetsBinding.instance.addPostFrameCallback((_) {
        print(userId);
        print(widget.post.user.id);
        if (!mounted) return;
        setState(() {
          if (widget.post.user.id == userId) {
            print("TIKTOK2");
            isOwner = true;
            print(isOwner);
            iReacted = widget.post.userReactions.any((element) {
              print("KINGGGG ${element.id == userId}");
              if (element.id == userId) {
                print("KINGGGG ${element.id == userId}");
                iReactionType = element.reactionType!;
                iReacted = true;
                return true;
              }
              iReacted = false;
              return false;
            });
          } else {
            isOwner = false;
          }
        });
      });
    }
  }

  void _loadUser() async {
    final encodedUser = await TokenManager().getUserInfo();
    if (encodedUser == null) return;

    final decodedUser = jsonDecode(encodedUser);
    final user = ProfileInfo.fromJson(decodedUser);

    if (mounted) {
      WidgetsBinding.instance.addPostFrameCallback((_) {

        if (!mounted) return;
        setState(() {
          userId = user.id;
          userInfo = user;
        });
        checkIsOwner();
      });
    }
  }

  void _updateEngagement(PostProvider provider) {
    final engagement = provider.postEngagements[widget.post.id];
    if (engagement == null) return;

    final reaction = engagement.usersReactions
        .firstWhereOrNull((r) => r.id == userId)
        ?.reactionType;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() {
        postEngagement = engagement;
        selectedReaction = reaction ?? 0;
      });
    });
  }

  // Method to show the engagement bottom sheet
  void _showEngagementBottomSheet(PostEngagementModel engagement) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => EngagementBottomSheet(
        engagement: engagement,
        reactionTypes: reactionTypes,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<PostBloc, PostStates>(
          listener: (context, state) {
            if (state is PostCreatedState) {
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (!mounted) return;
                setState(() {});
              });
            }
          },
        ),
        BlocListener<ReactionBloc, ReactionStates>(
          listener: (context, state) {
            if (state is ReactionAdded || state is ReactionFailure) {
              debugPrint("state message: $state");
            }
          },
        ),
      ],
      child: Consumer<PostProvider>(
        builder: (context, postProvider, _) {
          if (userId == 0) return const SizedBox(); // user not ready yet

          // FIXED: Always get engagement directly from provider instead of caching
          if (!postProvider.postEngagements.containsKey(widget.post.id)) {
            return const SizedBox();
          }

          final engagement = postProvider.postEngagements[widget.post.id]!;

          // Update local selected reaction from provider
          final reaction = engagement.usersReactions
              .firstWhereOrNull((r) => r.id == userId)
              ?.reactionType;
          selectedReaction = reaction ?? 0;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () => _showEngagementBottomSheet(engagement),
                    child: Text(
                      getReactionText(engagement.usersReactions, userId),
                      style: CustomTextStyles.bodyMediumBlack900,
                    ),
                  ),
                  Text(
                    '100 Views',
                    style: theme.textTheme.bodyMedium?.copyWith(
                      color: appTheme.blueGray500.withOpacity(1.0),
                      fontSize: 14,
                    ),
                  )
                ],
              ),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onLongPressStart: (details) async {
                      final position = details.globalPosition;
                      showReactionPickerOverlay(
                        context: context,
                        position: position,
                        reactions: reactionTypes,
                        onReactionSelected: (reactionId) async {
                          setState(() {
                            iReacted = true;
                            selectedReaction = reactionId;
                          });
                          final token = await TokenManager().getToken();
                          context.read<PostProvider>().reactToPost(
                              widget.post.id, userInfo, reactionId);
                          context.read<ReactionBloc>().add(
                            AddReaction(
                              token: token!,
                              postId: widget.post.id.toString(),
                              data: {
                                'reaction_type': reactionId,
                              },
                            ),
                          );
                        },
                      );
                    },
                    onTap: () async {
                      final token = await TokenManager().getToken();

                      print(iReacted);
                      if (iReacted) {
                        setState(() {
                          iReacted = false;
                          selectedReaction = 0;
                        });
                        context.read<ReactionBloc>().add(
                          RemoveReaction(
                            token: token!,
                            postId: widget.post.id.toString(),
                            data: {'reaction_type': 1},
                          ),
                        );
                        context
                            .read<PostProvider>()
                            .unReactToPost(widget.post.id, userId);
                      } else {
                        setState(() {
                          iReacted = true;
                          selectedReaction = 1;
                        });
                        context
                            .read<PostProvider>()
                            .reactToPost(widget.post.id, userInfo, 1);
                        context.read<ReactionBloc>().add(
                          AddReaction(
                            token: token!,
                            postId: widget.post.id.toString(),
                            data: {
                              'reaction_type': 1,
                            },
                          ),
                        );
                      }
                    },
                    child: selectedReaction != null &&
                        selectedReaction! >= 1 &&
                        selectedReaction! <= reactionTypes.length
                        ? Text(
                      reactionTypes[selectedReaction! - 1].emoji,
                      style: const TextStyle(fontSize: 24),
                    )
                        : Row(
                      children: [
                        CustomImageView(
                          imagePath: ImageConstant.cheers,
                          height: 30,
                          width: 30,
                        ),
                        Text(
                          "Cheers",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: appTheme.blueGray500.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        )
                      ],
                    ),
                  ),
                  GestureDetector(
                    onTap: () => _showEngagementBottomSheet(engagement),
                    child: Text(
                      engagement.totalReactionCount != 0
                          ? '${engagement.totalReactionCount}'
                          : '',
                      style: CustomTextStyles.bodySmallBlack90001,
                    ),
                  ),
                  SizedBox(
                    width: 10,
                  ),
                  Row(
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.commentBook,
                        color: Colors.grey.shade500,
                        height: 27,
                        width: 27,
                      ),
                      const SizedBox(width: 5),
                      Text(
                        formatNumber(engagement.totalCommentCount),
                        style: CustomTextStyles.bodySmallBlack90001,
                      ),
                      SizedBox(
                        width: 5,
                      ),
                      Text(
                        engagement.totalCommentCount == 0
                            ? "Response"
                            : "Responses",
                        style: theme.textTheme.bodyMedium?.copyWith(
                          color: appTheme.blueGray500.withOpacity(0.8),
                          fontSize: 14,
                        ),
                      )
                    ],
                  ),
                  PopupMenuButton(
                    icon: Row(
                      children: [
                        CustomImageView(
                          imagePath: ImageConstant.share,
                          height: 30,
                          width: 30,
                        ),
                        Text(
                          "Spread",
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: appTheme.blueGray500.withOpacity(0.8),
                            fontSize: 14,
                          ),
                        )
                      ],
                    ),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => SharePostScreen(
                              post: widget.post,
                              time: widget.time,
                            ),
                          ),
                        ),
                        child: ListTile(
                          leading: CustomImageView(
                              imagePath: ImageConstant.share,
                              height: 20,
                              width: 20),
                          title: Text('Reblast',
                              style: theme.textTheme.titleMedium),
                        ),
                      ),
                      PopupMenuItem(
                        onTap: () {
                          SharePlus.instance.share(ShareParams(
                              text: 'https://2geda.net/Home/${widget.post.id}'));
                        },
                        child: ListTile(
                          leading: CustomImageView(
                              imagePath: ImageConstant.share,
                              height: 20,
                              width: 20),
                          title:
                          Text('Spread', style: theme.textTheme.titleMedium),
                        ),
                      ),
                    ],
                  ),
                  PopupMenuButton(
                    icon: Icon(Icons.more_horiz,
                        size: 25, color: appTheme.black900),
                    itemBuilder: (_) => [
                      if (isOwner)
                        PopupMenuItem(
                          onTap: widget.onPromote,
                          child: Text('Promote post',
                              style: theme.textTheme.titleMedium),
                        ),
                      if (!isOwner)
                        PopupMenuItem(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => ReportPostScreen(
                                  postId: widget.post.id.toString()),
                            ),
                          ),
                          child: Text('Report post',
                              style: theme.textTheme.titleMedium),
                        ),
                      if (!isOwner)
                        PopupMenuItem(
                          onTap: widget.onSave,
                          child: Text('Save post',
                              style: theme.textTheme.titleMedium),
                        ),
                      if (isOwner)
                        PopupMenuItem(
                          onTap: widget.onEdit,
                          child: Text('Edit post',
                              style: theme.textTheme.titleMedium),
                        ),
                      if (isOwner)
                        PopupMenuItem(
                          onTap: () => _deletePostWidget(context, widget.onDelete),
                          child: Text('Delete post',
                              style: TextStyle(
                                  color: appTheme.red700, fontSize: 13)),
                        ),
                    ],
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }

  Future _deletePostWidget(BuildContext context, void Function()? onDelete) {
    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Confirm Deletion'),
          content: const Text('Are you sure you want to delete this post?'),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop(); // Close the dialog
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                Navigator.pop(context);
                onDelete?.call();
                // Show toast after deletion is handled by the homepage
              },
              child: const Text('Delete', style: TextStyle(color: Colors.red)),
            ),
          ],
        );
      },
    );
  }
}

// New Bottom Sheet Widget
class EngagementBottomSheet extends StatefulWidget {
  final PostEngagementModel engagement;
  final List<ReactionType> reactionTypes;

  const EngagementBottomSheet({
    super.key,
    required this.engagement,
    required this.reactionTypes,
  });

  @override
  State<EngagementBottomSheet> createState() => _EngagementBottomSheetState();
}

class _EngagementBottomSheetState extends State<EngagementBottomSheet>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  late List<Tab> _tabs;

  @override
  void initState() {
    super.initState();
    _initializeTabs();
  }

  void _initializeTabs() {
    _tabs = [
      Tab(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'All',
              style: TextStyle(color: theme.primaryColor),
            ),
            const SizedBox(width: 4),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(10),
              ),
              child: Text(
                '${widget.engagement.totalReactionCount}',
                style: TextStyle(fontSize: 12, color: theme.primaryColor),
              ),
            ),
          ],
        ),
      ),
    ];

    // Add tabs for each reaction type that has reactions
    for (var reactionType in widget.reactionTypes) {
      final count = _getReactionCount(reactionType.id);
      if (count > 0) {
        _tabs.add(
          Tab(
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  reactionType.emoji,
                  style: const TextStyle(fontSize: 18),
                ),
                const SizedBox(width: 4),
                Text('$count'),
              ],
            ),
          ),
        );
      }
    }

    _tabController = TabController(length: _tabs.length, vsync: this);
  }

  int _getReactionCount(int reactionTypeId) {
    return widget.engagement.usersReactions
        .where((reaction) => reaction.reactionType == reactionTypeId)
        .length;
  }

  List<ProfileInfo> _getFilteredReactions(int? reactionTypeId) {
    if (reactionTypeId == null) {
      return widget.engagement.usersReactions;
    }
    return widget.engagement.usersReactions
        .where((reaction) => reaction.reactionType == reactionTypeId)
        .toList();
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.75,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(20),
          topRight: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            width: 40,
            height: 4,
            margin: const EdgeInsets.symmetric(vertical: 8),
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Tab Bar
          Container(
            decoration: BoxDecoration(
              border: Border(
                bottom: BorderSide(color: Colors.grey[200]!),
              ),
            ),
            child: TabBar(
              controller: _tabController,
              isScrollable: true,
              labelColor: theme.primaryColor,
              unselectedLabelColor: Colors.grey[600],
              dividerHeight: 0.5,
              dividerColor: appTheme.gray300,
              indicatorColor: theme.primaryColor,
              tabs: _tabs,
            ),
          ),

          // Tab Views
          Expanded(
            child: TabBarView(
              controller: _tabController,
              children: [
                _buildUserList(_getFilteredReactions(null)), // All reactions
                ...widget.reactionTypes.map((reactionType) {
                  final count = _getReactionCount(reactionType.id);
                  if (count > 0) {
                    return _buildUserList(
                        _getFilteredReactions(reactionType.id));
                  }
                  return const SizedBox();
                }).where((widget) => widget is! SizedBox),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserList(List<ProfileInfo> reactions) {
    if (reactions.isEmpty) {
      return const Center(
        child: Text(
          'No reactions yet',
          style: TextStyle(
            color: Colors.grey,
            fontSize: 16,
          ),
        ),
      );
    }

    return ListView.builder(
      padding: const EdgeInsets.symmetric(vertical: 8),
      itemCount: reactions.length,
      itemBuilder: (context, index) {
        final reaction = reactions[index];
        print(reaction.firstName);
        return ListTile(
          leading: Stack(
            children: [
              CustomImageView(
                imagePath: reaction.profilePicture!.isEmpty
                    ? ImageConstant.lifestyleAvatar
                    : reaction.profilePicture,
                height: 50.v,
                width: 50.h,
                radius: BorderRadius.circular(25),
                fit: BoxFit.cover,
              ),
              Positioned(
                right: 0,
                bottom: 0,
                child: Container(
                  width: 20,
                  height: 20,
                  decoration: BoxDecoration(
                    color: _getReactionColor(reaction.reactionType ?? 1),
                    shape: BoxShape.circle,
                    border: Border.all(color: Colors.white, width: 2),
                  ),
                  child: Center(
                    child: Text(
                      _getReactionEmoji(reaction.reactionType ?? 1),
                      style: const TextStyle(fontSize: 10),
                    ),
                  ),
                ),
              ),
            ],
          ),
          title: Text(
            '${reaction.username}',
            style: const TextStyle(
              fontWeight: FontWeight.w600,
              fontSize: 16,
            ),
          ),
          trailing: GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProfileScreen(
                    isMyProfile: false,
                    profileId: reaction.id.toString(),
                  ),
                ),
              );
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: theme.primaryColor,
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text(
                'View Profile',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 14,
                ),
              ),
            ),
          ),
          contentPadding:
              const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
        );
      },
    );
  }

  Color _getReactionColor(int reactionType) {
    switch (reactionType) {
      case 1:
        return theme.primaryColor;
      case 2:
        return Colors.red;
      case 3:
        return Colors.orange;
      case 4:
        return Colors.purple;
      case 5:
        return Colors.green;
      default:
        return Colors.grey;
    }
  }

  String _getReactionEmoji(int reactionType) {
    final reactionTypeModel =
        widget.reactionTypes.firstWhereOrNull((rt) => rt.id == reactionType);
    return reactionTypeModel?.emoji ?? '👍';
  }
}

String formatNumber(int number) {
  final formatter = NumberFormat.compact();
  return formatter.format(number);
}

String getReactionIcon(int reactionId) {
  switch (reactionId) {
    case 1:
      return reactionTypes[0].emoji;
    case 2:
      return reactionTypes[1].emoji;
    case 3:
      return reactionTypes[2].emoji;
    case 4:
      return reactionTypes[3].emoji;
    default:
      return reactionTypes[4].emoji;
  }
}
