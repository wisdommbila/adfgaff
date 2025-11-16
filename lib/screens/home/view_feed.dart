import 'dart:io';
import 'dart:typed_data';
import 'package:api/models/home/post/comment/comment.dart';
import 'package:api/models/home/post/post_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:file_picker/file_picker.dart';
import 'package:dio/dio.dart';
import 'package:http_parser/http_parser.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/home/post/comment/comment_bloc.dart';
import 'package:repository/home/post/comment/comment_events.dart';
import 'package:repository/home/post/comment/comment_states.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/post_provider.dart';
import 'package:twogeda/core/reactions.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/post/comment_preview.dart';
import 'package:twogeda/screens/home/widget/post/post_media_widget.dart';
import 'package:twogeda/screens/home/widget/reaction_selector.dart';
import 'package:twogeda/utils/mytext.dart';
import 'package:twogeda/widgets/custom_text_form_field.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'models/reaction_type.dart';
import 'widget/post/post_files_widget.dart';

class ViewFeed extends StatefulWidget {
  const ViewFeed({super.key, required this.post});
  final PostModel post;
  @override
  State<ViewFeed> createState() => _ViewFeedState();
}

class _ViewFeedState extends State<ViewFeed> {
  bool onComment = false;
  late RecorderController recorderController;
  bool isRecording = false;
  bool isLoading = false;
  final commentController = TextEditingController();
  final editTextController = TextEditingController();
  String time = 'now';
  Uint8List? voiceNote;
  String voiceNoteName = '${DateTime.now().toIso8601String()}-Record';

  @override
  void initState() {
    super.initState();
    record();
    getComments();
  }

  @override
  void dispose() {
    recorderController.dispose();
    commentController.dispose();
    editTextController.dispose();
    super.dispose();
  }

  void record() {
    recorderController = RecorderController();
    final date = widget.post.createdAt.isNotEmpty
        ? DateTime.parse(widget.post.createdAt)
        : DateTime.now();
    time = timeago.format(date);
  }

  Future<void> getComments() async {
    final commentBloc = BlocProvider.of<CommentBloc>(context);
    final auth = await TokenManager().getToken();
    if (auth != null) {
      commentBloc.add(
        GetPostComments(
          token: auth,
          postId: widget.post.id.toString(),
        ),
      );
    }
  }

  Future<void> startRecording() async {
    if (await recorderController.checkPermission()) {
      await recorderController.record();
      setState(() => isRecording = true);
    }
  }

  Future<Uint8List?> stopRecording(BuildContext context) async {
    try {
      String? filePath = await recorderController.stop();
      setState(() => isRecording = false);
      if (filePath != null) {
        final bytes = await File(filePath).readAsBytes();
        setState(() => voiceNote = bytes);
        return bytes;
      }
    } catch (_) {}
    return null;
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(color: theme.primaryColor),
      child: Scaffold(
        body: CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 140,
              pinned: true,
              backgroundColor: theme.primaryColor,
              leading: IconButton(
                onPressed: () => Navigator.pop(context),
                icon: Icon(Icons.arrow_back, size: 30, color: appTheme.gray300),
              ),
              centerTitle: true,
              title: Text('Feed',
                  style: theme.textTheme.titleMedium
                      ?.copyWith(color: appTheme.whiteA700)),
              flexibleSpace: FlexibleSpaceInside(post: widget.post, time: time),
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: const EdgeInsets.all(13),
                  child: Stack(
                    children: [
                      Column(
                        children: [
                          const SizedBox(height: 15),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              widget.post.textContent,
                              textAlign: TextAlign.justify,
                              style: theme.textTheme.bodyMedium,
                            ),
                          ),
                          const SizedBox(height: 15),
                          if (widget.post.files.isNotEmpty)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: widget.post.files
                                  .map((file) => Padding(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 8.0),
                                        child: PostMediaWidget(
                                          fileType: getFileType(file.fileType),
                                          file: file.file,
                                          fileExtension:
                                              file.fileType.split('/')[1],
                                        ),
                                      ))
                                  .toList(),
                            ),
                          const SizedBox(height: 15),
                          Divider(color: appTheme.gray300, thickness: 1),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text('Comments',
                                  style: theme.textTheme.titleMedium!.copyWith(
                                      color: Colors.black,
                                      fontSize: 14.fSize,
                                      fontFamily: 'Ubuntu')),
                              Text('Most relevant',
                                  style: theme.textTheme.titleMedium!.copyWith(
                                      color: Colors.black,
                                      fontSize: 14.fSize,
                                      fontFamily: 'Ubuntu')),
                            ],
                          ),
                          SizedBox(height: 10.v),
                          Consumer<PostProvider>(
                            builder: (context, postProvider, _) {
                              final postEngagement =
                                  postProvider.postEngagements[widget.post.id];
                              return BlocListener<CommentBloc, CommentStates>(
                                listener: (context, state) {
                                  if (state is CommentFetched) {
                                    setState(() => isLoading = false);
                                    postProvider.addAllComment(widget.post.id,
                                        state.comments.comments);
                                  } else if (state is CommentAdded) {
                                    setState(() {
                                      isLoading = false;
                                      onComment = !onComment;
                                      commentController.clear();
                                    });
                                    postProvider.addComment(
                                        widget.post.id, state.comment);
                                  } else if (state is CommentFailure) {
                                    setState(() => isLoading = false);
                                    showToast(context, state.message, true);
                                  }
                                },
                                child: Column(
                                  children: postEngagement?.comments
                                          .map((comment) =>
                                              CommentWidget(comment: comment))
                                          .toList() ??
                                      [],
                                ),
                              );
                            },
                          ),
                        ],
                      ),
                      if (isRecording)
                        Align(
                          alignment: Alignment.center,
                          child: AudioWaveforms(
                            enableGesture: true,
                            size:
                                Size(MediaQuery.of(context).size.width / 2, 50),
                            recorderController: recorderController,
                            waveStyle: const WaveStyle(
                              waveColor: Colors.white,
                              extendWaveform: true,
                              showMiddleLine: false,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.0),
                              color: const Color(0xFF1E1B26),
                            ),
                            padding: const EdgeInsets.only(left: 18),
                            margin: const EdgeInsets.symmetric(horizontal: 15),
                          ),
                        ),
                    ],
                  ),
                ),
              ]),
            ),
          ],
        ),
        floatingActionButton: _buildFloatingActions(context),
      ),
    );
  }

  Widget _buildFloatingActions(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        CommentButton(
          icon: Icons.file_copy_outlined,
          iconBackgroundColor: appTheme.whiteA700,
          iconColor: appTheme.black900,
          onPressed: () async {
            final file = await FilePicker.platform.pickFiles();
            if (file != null) {
              final data = {
                'file': await MultipartFile.fromFile(
                  file.files.first.path!,
                  filename: file.files.first.name,
                  contentType:
                      MediaType.parse('video/${file.files.first.extension}'),
                ),
              };
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CommentPreview(
                      formData: data,
                      fileType: CustomFileType.other,
                      postId: widget.post.id.toString(),
                    ),
                  ),
                );
              }
            }
          },
        ),
        SizedBox(height: 10.h),
        CommentButton(
          icon: isRecording ? Icons.close : Icons.keyboard_voice,
          iconBackgroundColor:
              isRecording ? appTheme.redA700 : appTheme.green800,
          iconColor: appTheme.whiteA700,
          onPressed: () async {
            if (isRecording) {
              final voiceNoteBytes = await stopRecording(context);
              if (voiceNoteBytes != null && context.mounted) {
                final data = {
                  'file': MultipartFile.fromBytes(
                    voiceNoteBytes,
                    filename: '${DateTime.now().toIso8601String()}-Record',
                    contentType: MediaType.parse('audio/wav'),
                  ),
                };
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CommentPreview(
                      formData: data,
                      fileType: CustomFileType.voiceNote,
                      postId: widget.post.id.toString(),
                    ),
                  ),
                );
              }
            } else {
              await startRecording();
            }
          },
        ),
        SizedBox(height: 10.v),
        CommentButton(
          icon: Icons.ondemand_video_outlined,
          iconBackgroundColor: appTheme.skyBlue,
          iconColor: appTheme.whiteA700,
          onPressed: () async {
            final video = await FilePicker.platform.pickFiles();
            if (video != null) {
              final data = {
                'file': await MultipartFile.fromFile(
                  video.files.first.path!,
                  filename: video.files.first.name,
                  contentType:
                      MediaType.parse('video/${video.files.first.extension}'),
                ),
              };
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CommentPreview(
                      formData: data,
                      fileType: CustomFileType.video,
                      video: video,
                      postId: widget.post.id.toString(),
                    ),
                  ),
                );
              }
            }
          },
        ),
        SizedBox(height: 10.h),
        CommentButton(
          icon: Icons.image_outlined,
          iconBackgroundColor: appTheme.pink,
          iconColor: appTheme.whiteA700,
          onPressed: () async {
            final image = await FilePicker.platform.pickFiles();
            if (image != null) {
              final data = {
                'file': await MultipartFile.fromFile(
                  image.files.first.path!,
                  filename: image.files.first.name,
                  contentType:
                      MediaType.parse('image/${image.files.first.extension}'),
                ),
              };
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => CommentPreview(
                      formData: data,
                      fileType: CustomFileType.image,
                      image: image,
                      postId: widget.post.id.toString(),
                    ),
                  ),
                );
              }
            }
          },
        ),
        SizedBox(height: 10.v),
        Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (onComment)
              CustomTextFormField(
                controller: commentController,
                width: SizeUtils.width * 0.7,
                textStyle: theme.textTheme.titleMedium,
              ),
            SizedBox(width: 20.h),
            FloatingActionButton(
              onPressed: () async {
                if (commentController.text.isNotEmpty) {
                  final commentBloc = BlocProvider.of<CommentBloc>(context);
                  final token = await TokenManager().getToken();
                  if (token != null) {
                    final data = FormData.fromMap(
                        {'text_content': commentController.text});
                    commentBloc.add(AddComment(
                        token: token,
                        postId: widget.post.id.toString(),
                        data: data));
                  }
                }
                setState(() {
                  if (commentController.text.isNotEmpty) {
                    isLoading = true;
                    FocusScope.of(context).unfocus();
                  } else {
                    onComment = !onComment;
                  }
                });
              },
              heroTag: Object(),
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.h)),
              backgroundColor:
                  onComment ? theme.primaryColor : appTheme.deepOrange700,
              child: Icon(onComment ? Icons.send : Icons.edit_square,
                  color: appTheme.whiteA700),
            ),
          ],
        ),
      ],
    );
  }
}

class CommentWidget extends StatefulWidget {
  const CommentWidget({
    super.key,
    required this.comment,
  });
  final Comment comment;

  @override
  State<CommentWidget> createState() => _CommentWidgetState();
}

class _CommentWidgetState extends State<CommentWidget> {
  String time = 'now';

  @override
  void initState() {
    // TODO: implement initState
    final date = DateTime.parse(widget.comment.createdAt);
    time = timeago.format(date);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: appTheme.whiteA700,
      padding: EdgeInsets.symmetric(vertical: 10.v),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 25.h,
                backgroundColor: theme.primaryColor,
                backgroundImage: widget.comment.user.profilePicture!.isNotEmpty
                    ? CachedNetworkImageProvider(
                        widget.comment.user.profilePicture!)
                    : AssetImage(ImageConstant.lifestyleAvatar)
                        as ImageProvider,
              ),
              SizedBox(
                width: 10.h,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '${widget.comment.user.firstName} ${widget.comment.user.lastName}',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: appTheme.black900,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    widget.comment.user.username ?? '',
                    style: theme.textTheme.titleMedium?.copyWith(
                      color: Colors.black54,
                      //fontWeight: FontWeight.bold,
                      fontFamily: 'Ubuntu',
                    ),
                  ),
                ],
              ),
              const Spacer(),
              Text(
                time,
                style: theme.textTheme.titleMedium?.copyWith(
                  color: appTheme.blueGray500,
                  fontWeight: FontWeight.w400,
                  fontFamily: 'Ubuntu',
                ),
              ),
            ],
          ),
          SizedBox(
            height: 20.v,
          ),
          Text(
            widget.comment.textContent,
            style: theme.textTheme.titleMedium?.copyWith(
              color: appTheme.black900,
              fontWeight: FontWeight.w400,
              fontFamily: 'Ubuntu',
              fontSize: 17.fSize,
            ),
          ),
          SizedBox(
            height: 10.v,
          ),
          if (widget.comment.file != null)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: PostMediaWidget(
                fileType: getFileType(widget.comment.file!.fileType),
                file: widget.comment.file!.file,
                fileExtension: widget.comment.file!.fileType.split('/')[1],
              ),
            ),
          SizedBox(
            height: 10.v,
          ),
          Row(
            children: [
              GestureDetector(
                onLongPressStart: (details) {
                  final position = details.globalPosition;
                  showReactionPickerOverlay(
                    context: context,
                    position: position,
                    reactions: reactionTypes,
                    onReactionSelected: (reactionId) async {
                      ///TODO: SYNC REACTION TO SERVER LATER
                      // Handle reaction selection
                      final post =
                          Provider.of<PostProvider>(context, listen: false);
                      post.toggleCommentReaction(
                        widget.comment.post,
                        widget.comment.id,
                        reactionId,
                      );
                    },
                  );
                },
                onTap: () {
                  final post =
                      Provider.of<PostProvider>(context, listen: false);
                  post.toggleCommentReaction(
                    widget.comment.post,
                    widget.comment.id,
                    1,
                  );
                },
                child: widget.comment.reactionType > 0
                    ? Text(
                        '${reactionTypes[widget.comment.reactionType - 1].emoji} ',
                        style: const TextStyle(fontSize: 24),
                      )
                    : const Icon(
                        Icons.thumb_up_alt_outlined,
                      ), // Replace with current reaction emoji
              ),
              Text(
                '${widget.comment.totalReactions}',
                style: CustomTextStyles.bodySmallBlack90001,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class FlexibleSpaceInside extends StatelessWidget {
  final PostModel post;
  final String time;
  const FlexibleSpaceInside(
      {super.key, required this.post, required this.time});

  @override
  Widget build(BuildContext context) {
    return FlexibleSpaceBar(
      background: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              theme.primaryColor.withOpacity(0.7),
              mypurple.withOpacity(0.9),
              mypurple,
              //appTheme.gray300,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(
              height: 1,
              child: Divider(
                thickness: 1,
                color: const Color(0xffDCBEF3).withOpacity(0.2),
              ),
            ),
            SizedBox(
              height: 5.v,
            ),
            Padding(
              padding: const EdgeInsets.all(10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      CustomImageView(
                        imagePath: post.user.profilePicture!.isEmpty
                            ? ImageConstant.lifestyleAvatar
                            : post.user.profilePicture,
                        height: 50.v,
                        width: 50.h,
                        fit: BoxFit.fill,
                        radius: BorderRadius.circular(50),
                        //color: Colors.transparent,
                      ),
                      const SizedBox(
                        width: 10,
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          myText(
                            '${post.user.firstName} ${post.user.lastName}',
                            Colors.white,
                            18,
                            FontWeight.w600,
                            TextAlign.start,
                          ),
                          Text(
                            post.user.username ?? '',
                            style: theme.textTheme.bodySmall?.copyWith(
                              color: appTheme.whiteA700,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  Text(
                    time,
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: appTheme.whiteA700,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CommentButton extends StatelessWidget {
  const CommentButton({
    super.key,
    this.onPressed,
    required this.icon,
    required this.iconBackgroundColor,
    required this.iconColor,
  });
  final IconData icon;
  final void Function()? onPressed;
  final Color iconBackgroundColor;
  final Color iconColor;
  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: onPressed,
      heroTag: Object(),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(100.h),
      ),
      backgroundColor: iconBackgroundColor,
      child: Icon(
        icon,
        color: iconColor,
      ),
    );
  }
}
