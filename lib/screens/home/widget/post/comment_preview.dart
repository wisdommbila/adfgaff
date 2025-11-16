import 'dart:io';

import 'package:api/models/user/profile_info.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/post/post_media_widget.dart';
import 'package:twogeda/widgets/custom_text_form_field.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:repository/home/home.dart';
import 'package:video_player/video_player.dart';

class CommentPreview extends StatefulWidget {
  const CommentPreview({
    super.key,
    // required this.isVideo,
    // required this.file,
    this.image,
    this.video,
    required this.formData,
    required this.fileType,
    required this.postId,
  });
  // final bool isVideo;
  // final FilePickerResult? file;
  final FilePickerResult? image;
  final FilePickerResult? video;
  final Map<String, dynamic> formData;
  final CustomFileType fileType;
  final String postId;
  @override
  State<CommentPreview> createState() => _CommentPreviewState();
}

class _CommentPreviewState extends State<CommentPreview> {
  late VideoPlayerController _controller;
  final TextEditingController captionController = TextEditingController();
  bool isLoading = false;
  List<ProfileInfo> taggedFriends = [];
  @override
  void initState() {
    // TODO: implement initState
    if (widget.fileType == CustomFileType.video) {
      _controller =
          VideoPlayerController.file(File(widget.video!.files.first.path!))
            ..initialize().then((_) {
              // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
              setState(() {});
            });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: SafeArea(
        child: Scaffold(
          backgroundColor: appTheme.black900,
          body: BlocListener<CommentBloc, CommentStates>(
            listener: (context, state) {
              if (state is CommentAdded) {
                setState(() {
                  isLoading = false;
                });
                Navigator.pop(context);
              } else if (state is CommentFailure) {
                setState(() {
                  isLoading = false;
                });
                showToast(context, state.message, true);
              }
            },
            child: Stack(
              children: [
                if (widget.fileType == CustomFileType.video)
                  Align(
                    alignment: Alignment.center,
                    child: VideoWidget(
                      isInitialized: _controller.value.isInitialized,
                      aspectRatio: _controller.value.aspectRatio,
                      controller: _controller,
                    ),
                  )
                else if (widget.fileType == CustomFileType.image)
                  CustomImageView(
                    imagePath: widget.image!.files.first.path,
                  )
                else if (widget.fileType == CustomFileType.voiceNote)
                  Align(
                    alignment: Alignment.center,
                    child: Icon(
                      Icons.keyboard_voice,
                      color: appTheme.whiteA700,
                      size: 100.adaptSize,
                    ),
                  )
                else
                  Icon(
                    Icons.file_copy_outlined,
                    color: appTheme.whiteA700,
                    size: 100.adaptSize,
                  ),
                Align(
                  alignment: Alignment.topCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                  color: appTheme.whiteA700.withOpacity(0.5),
                                  borderRadius: BorderRadius.circular(70.h)),
                              child: IconButton(
                                onPressed: () => Navigator.pop(context),
                                icon: const Icon(Icons.close),
                                color: appTheme.whiteA700,
                              ),
                            ),
                            // CustomElevatedButton(
                            //   onPressed: () async {
                            //     final taggedUsers = await Navigator.push(
                            //       context,
                            //       MaterialPageRoute(
                            //         builder: (context) {
                            //           return TagFriendsPage(
                            //             initialSelectedFriends: taggedFriends,
                            //           );
                            //         },
                            //       ),
                            //     );
                            //     if (taggedUsers != null) {
                            //       setState(() {
                            //         taggedFriends = taggedUsers;
                            //       });
                            //     }
                            //   },
                            //   text: 'Tag',
                            //   rightIcon: Icon(
                            //     Icons.person,
                            //     color: appTheme.whiteA700,
                            //   ),
                            //   buttonTextStyle:
                            //   theme.textTheme.bodyLarge!.copyWith(
                            //     color: appTheme.whiteA700,
                            //   ),
                            //   width: 100.h,
                            //   buttonStyle:
                            //   CustomButtonStyles.fillWhiteWithOpacity,
                            // ),
                          ],
                        ),
                        // Row(
                        //   mainAxisAlignment: MainAxisAlignment.end,
                        //   children: List.generate(
                        //     taggedFriends.length,
                        //         (i) => TaggedUser(
                        //       username: taggedFriends[i].username ?? '',
                        //       onDeleted: () {
                        //         setState(() {
                        //           taggedFriends.removeAt(i);
                        //         });
                        //       },
                        //     ),
                        //   ),
                        // ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        CustomTextFormField(
                          autofocus: false,
                          controller: captionController,
                          floatingLabelBehavior: FloatingLabelBehavior.never,
                          labelText: ' + Add a comment',
                          labelStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.primaryColor,
                          ),
                          textStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.primaryColor,
                          ),
                          borderDecoration: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(20.h),
                            borderSide: BorderSide.none,
                          ),
                        ),
                        SizedBox(
                          height: 20.v,
                        ),
                        CustomElevatedButton(
                          onPressed: () async {
                            if (captionController.text.isNotEmpty) {
                              setState(() {
                                isLoading = true;
                              });
                              final commentBloc =
                                  BlocProvider.of<CommentBloc>(context);
                              final token = await TokenManager().getToken();
                              Map<String, dynamic> data = widget.formData;
                              data['text_content'] = captionController.text;
                              final formData = FormData.fromMap(data);
                              commentBloc.add(
                                AddComment(
                                  token: token!,
                                  postId: widget.postId,
                                  data: formData,
                                ),
                              );
                            } else {
                              showToast(
                                context,
                                'Please enter a comment first!',
                                true,
                              );
                            }
                          },
                          text: 'Send',
                          buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                            color: appTheme.whiteA700,
                          ),
                          height: 50.v,
                          width: double.infinity,
                          buttonStyle: CustomButtonStyles.fillPurple,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TaggedUser extends StatelessWidget {
  const TaggedUser({
    super.key,
    required this.username,
    this.onDeleted,
  });
  final String username;
  final void Function()? onDeleted;
  @override
  Widget build(BuildContext context) {
    return Chip(
      onDeleted: onDeleted,
      label: Text(
        '@$username',
      ),
      labelStyle: theme.textTheme.titleMedium,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: appTheme.whiteA700.withOpacity(0.2),
      deleteIcon: const Icon(Icons.close),
      deleteIconColor: appTheme.black900,
    );
  }
}

class VideoWidget extends StatefulWidget {
  const VideoWidget({
    super.key,
    required this.isInitialized,
    required this.aspectRatio,
    required this.controller,
  });
  final bool isInitialized;
  final double aspectRatio;
  final VideoPlayerController controller;

  @override
  State<VideoWidget> createState() => _VideoWidgetState();
}

class _VideoWidgetState extends State<VideoWidget> {
  late VideoPlayerController controller;
  bool isPlaying = false;
  @override
  void initState() {
    // TODO: implement initState
    controller = widget.controller;
    controller.addListener(() {
      setState(() {
        isPlaying = controller.value.isPlaying;
      });
    });
    super.initState();
  }

  @override
  void dispose() {
    // TODO: implement dispose
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.isInitialized) {
      return AspectRatio(
        aspectRatio: widget.aspectRatio,
        child: Stack(
          children: [
            VideoPlayer(widget.controller),
            Align(
              alignment: Alignment.center,
              child: IconButton(
                onPressed: () {
                  setState(() {
                    controller.value.isPlaying
                        ? controller.pause()
                        : controller.play();
                  });
                },
                icon: Icon(isPlaying ? Icons.pause : Icons.play_arrow),
                iconSize: 40.adaptSize,
                color: appTheme.whiteA700,
              ),
            ),
          ],
        ),
      );
    } else {
      return const SizedBox();
    }
  }
}
