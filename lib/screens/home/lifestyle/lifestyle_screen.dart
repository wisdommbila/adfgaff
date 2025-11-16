import 'dart:convert';
import 'dart:developer';

import 'package:api/api.dart';
import 'package:api/models/home/status/user_story.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository/home/status/status_bloc.dart';
import 'package:repository/home/status/status_events.dart';
import 'package:repository/home/status/status_states.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:video_player/video_player.dart';

class LifestyleScreen extends StatefulWidget {
  const LifestyleScreen({
    super.key,
    required this.initialUserIndex,
    required this.userStories,
  });

  final int initialUserIndex;
  final List<UserStory> userStories;

  @override
  State<LifestyleScreen> createState() => _LifestyleScreenState();
}

class _LifestyleScreenState extends State<LifestyleScreen>
    with TickerProviderStateMixin {
  late PageController _pageController;
  late AnimationController _progressController;

  VideoPlayerController? _videoCtrl;

  int currentUserIndex = 0;
  int currentStatusIndex = 0;
  bool isPaused = false;
  bool isOwner = false;
  int userId = 0;

  @override
  void initState() {
    super.initState();

    currentUserIndex = widget.initialUserIndex;
    _pageController = PageController(initialPage: currentUserIndex);

    _progressController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 7), // default for images
    )
      ..addListener(() {
        // drives the progress bars
        if (mounted) setState(() {});
      })
      ..addStatusListener((status) {
        if (status == AnimationStatus.completed) {
          _handleNext();
        }
      });

    getUserId().then((_) {
      _setupForCurrentStatus(); // set after userId available (for isOwner)
    });
  }

  Future<void> getUserId() async {
    final encodedUser = await TokenManager().getUserInfo();
    if (encodedUser == null) return;
    final decodedUser = jsonDecode(encodedUser);
    final ProfileInfo user = ProfileInfo.fromJson(decodedUser);
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      setState(() => userId = user.id);
    });
  }

  void _updateIsOwner() {
    final user = widget.userStories[currentUserIndex];
    setState(() => isOwner = (user.userId == userId));
  }

  // ---- Navigation helpers ----

  void _handlePrevious() {
    if (currentStatusIndex > 0) {
      setState(() => currentStatusIndex--);
      _setupForCurrentStatus();
    } else if (currentUserIndex > 0) {
      _goToUser(currentUserIndex - 1);
    } else {
      Navigator.pop(context);
    }
  }

  void _handleNext() {
    final user = widget.userStories[currentUserIndex];
    if (currentStatusIndex < user.statuses.length - 1) {
      setState(() => currentStatusIndex++);
      _setupForCurrentStatus();
    } else if (currentUserIndex < widget.userStories.length - 1) {
      _goToUser(currentUserIndex + 1);
    } else {
      Navigator.pop(context);
    }
  }

  void _goToUser(int newIndex) {
    setState(() {
      currentUserIndex = newIndex;
      currentStatusIndex = 0;
    });
    _pageController.animateToPage(
      newIndex,
      duration: const Duration(milliseconds: 250),
      curve: Curves.easeOut,
    );
    _setupForCurrentStatus();
  }

  // ---- Progress & media setup ----

  void _pauseAll() {
    if (isPaused) return;
    _progressController.stop();
    _videoCtrl?.pause();
    setState(() => isPaused = true);
  }

  void _resumeAll() {
    if (!isPaused) return;
    // resume according to media type
    if (_videoCtrl != null) {
      _videoCtrl!.play();
    }
    _progressController.forward();
    setState(() => isPaused = false);
  }

  Future<void> _setupForCurrentStatus() async {
    _updateIsOwner();

    // Dispose previous video controller if any
    await _videoCtrl?.dispose();
    _videoCtrl = null;

    final status =
        widget.userStories[currentUserIndex].statuses[currentStatusIndex];

    // IMAGE
    if (status.fileType == FileTypeX.image) {
      _progressController.duration = const Duration(seconds: 7);
      _progressController.forward(from: 0);
      return;
    }

    // VIDEO
    try {
      final url = status.file ?? '';
      if (url.isEmpty) {
        // fallback to image-like behavior if URL absent
        _progressController.duration = const Duration(seconds: 7);
        _progressController.forward(from: 0);
        return;
      }

      final ctrl = VideoPlayerController.networkUrl(Uri.parse(url));
      _videoCtrl = ctrl;

      await ctrl.initialize();
      if (!mounted) return;

      // Set progress duration to video duration
      final dur = ctrl.value.duration;
      _progressController.duration =
          dur.inMilliseconds > 0 ? dur : const Duration(seconds: 7);

      // keep UI in sync with video
      ctrl.addListener(() {
        if (!mounted) return;
        final v = ctrl.value;
        if (!v.isInitialized) return;

        // map current position -> progressController.value
        final total = v.duration.inMilliseconds;
        final pos = v.position.inMilliseconds;
        if (total > 0) {
          final t = pos / total;
          // drive bar without re-triggering status listener completion too early
          _progressController.value = t.clamp(0.0, 1.0);
          setState(() {}); // to update play/pause icon if you add later
        }

        // when video ends, proceed
        if (v.position >= v.duration && !v.isPlaying) {
          _handleNext();
        }
      });

      ctrl.setLooping(false);
      await ctrl.play();

      // also run animation (kept in sync above)
      _progressController.forward(from: 0);
    } catch (e, st) {
      log('Video init error: $e', stackTrace: st);
      // on failure, fall back to image-timer behavior
      _progressController.duration = const Duration(seconds: 7);
      _progressController.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _videoCtrl?.dispose();
    _progressController.dispose();
    _pageController.dispose();
    super.dispose();
  }

  // ---- UI ----

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: PageView.builder(
        controller: _pageController,
        physics: const PageScrollPhysics(), // enable swipe between users
        onPageChanged: (idx) {
          setState(() {
            currentUserIndex = idx;
            currentStatusIndex = 0;
          });
          _setupForCurrentStatus();
        },
        itemCount: widget.userStories.length,
        itemBuilder: (context, userIndex) {
          final user = widget.userStories[userIndex];
          final status = user.statuses[currentStatusIndex];

          return Stack(
            children: [
              // Media
              GestureDetector(
                onLongPressStart: (_) => _pauseAll(),
                onLongPressEnd: (_) => _resumeAll(),
                child: Center(
                  child: status.fileType == FileTypeX.video
                      ? _buildVideo()
                      : _buildImage(status.file),
                ),
              ),

              // Tap zones: previous / next
              Row(
                children: [
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: _handlePrevious,
                    ),
                  ),
                  Expanded(
                    child: GestureDetector(
                      behavior: HitTestBehavior.translucent,
                      onTap: _handleNext,
                    ),
                  ),
                ],
              ),

              // Top bar: progress + user header
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.symmetric(
                      horizontal: 8.0, vertical: 12.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // segmented progress
                      Row(
                        children: List.generate(user.statuses.length, (i) {
                          final v = i < currentStatusIndex
                              ? 1.0
                              : i == currentStatusIndex
                                  ? _progressController.value
                                  : 0.0;
                          return Expanded(
                            child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 2),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(2),
                                child: LinearProgressIndicator(
                                  value: v,
                                  backgroundColor: Colors.white24,
                                  valueColor:
                                      const AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                  minHeight: 3,
                                ),
                              ),
                            ),
                          );
                        }),
                      ),
                      const SizedBox(height: 10),
                      Row(
                        children: [
                          _avatar(user.profilePicture),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  user.username,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                                Text(
                                  _formatAgo(status.createdAt),
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          IconButton(
                            onPressed: () => Navigator.pop(context),
                            icon: const Icon(Icons.close, color: Colors.white),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),

              // Bottom caption
              Align(
                alignment: Alignment.bottomCenter,
                child: SafeArea(
                  minimum:
                      const EdgeInsets.only(bottom: 24, left: 16, right: 16),
                  child: Text(
                    status.caption ?? '',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: Colors.white, fontSize: 16),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }

  // ---- Widgets / helpers ----

  Widget _buildImage(String? url) {
    if (url == null || url.isEmpty) {
      return const Icon(Icons.broken_image, color: Colors.white54, size: 72);
    }
    return CachedNetworkImage(
      imageUrl: url,
      fit: BoxFit.contain,
      errorWidget: (_, __, ___) =>
          const Icon(Icons.broken_image, color: Colors.white54, size: 72),
      placeholder: (_, __) => const SizedBox(
        height: 48,
        width: 48,
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      ),
    );
  }

  Widget _buildVideo() {
    final c = _videoCtrl;
    if (c == null || !c.value.isInitialized) {
      return const SizedBox(
        height: 48,
        width: 48,
        child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
      );
    }
    return AspectRatio(
      aspectRatio: c.value.aspectRatio == 0 ? 16 / 9 : c.value.aspectRatio,
      child: VideoPlayer(c),
    );
  }

  Widget _avatar(String? url) {
    final img = (url != null && url.trim().isNotEmpty && url != 'null')
        ? CachedNetworkImageProvider(url)
        : AssetImage(ImageConstant.lifestyleAvatar);
    return CircleAvatar(backgroundImage: img as ImageProvider, radius: 20);
  }

  String _formatAgo(String? iso) {
    try {
      if (iso == null) return '';
      return timeago.format(DateTime.parse(iso));
    } catch (_) {
      return '';
    }
  }

  // If you keep delete by status, adapt this method accordingly
  Future<void> _deleteStatus() async {
    final token = await TokenManager().getToken();
    if (token == null) {
      showToast(context, 'You need to be logged in to delete a status', true);
      return;
    }

    final user = widget.userStories[currentUserIndex];
    final status = user.statuses[currentStatusIndex];
    final statusId = status.id;
    if (statusId == null) {
      showToast(context, 'Invalid status ID', true);
      return;
    }

    final statusBloc = BlocProvider.of<StatusBloc>(context);
    statusBloc.add(DeleteStatus(token: token, statusId: statusId.toString()));

    await statusBloc.stream.firstWhere(
      (s) => s is StatusRequestCompleted || s is StatusFailure,
    );

    final state = statusBloc.state;
    if (state is StatusRequestCompleted) {
      showToast(context, 'Status deleted successfully');
      Navigator.pop(context);
    } else if (state is StatusFailure) {
      showToast(context, state.message, true);
    }
  }
}
