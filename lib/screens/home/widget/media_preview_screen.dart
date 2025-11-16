import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/home/lifestyle/create_lifestyle.dart';
import 'package:video_player/video_player.dart';

class MediaPreviewScreen extends StatefulWidget {
  const MediaPreviewScreen({
    super.key,
    required this.fileType,
    required this.path,
  });
  final FileType fileType;
  final String path;
  @override
  State<MediaPreviewScreen> createState() => _MediaPreviewScreenState();
}

class _MediaPreviewScreenState extends State<MediaPreviewScreen> {
  VideoPlayerController? _controller;
  @override
  void initState() {
    // TODO: implement initState
    if (widget.fileType == FileType.video) {
      _controller = VideoPlayerController.file(File(widget.path))
        ..initialize().then((_) {
          // Ensure the first frame is shown after the video is initialized, even before the play button has been pressed.
          setState(() {});
        });
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appTheme.black900,
        body: Stack(
          children: [
            Align(
              alignment: Alignment.center,
              child: MediaWidget(
                mediaType: widget.fileType,
                path: widget.path,
                controller: _controller,
              ),
            ),
            Align(
              alignment: Alignment.topRight,
              child: Container(
                height: 32,
                width: 32,
                margin: const EdgeInsets.all(7),
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                    color: appTheme.black900.withOpacity(0.5),
                    borderRadius: BorderRadius.circular(100)),
                child: IconButton(
                  icon: const Icon(Icons.close),
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  padding: EdgeInsets.zero,
                  color: appTheme.whiteA700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MediaWidget extends StatelessWidget {
  const MediaWidget({
    super.key,
    required this.mediaType,
    required this.path,
    this.controller,
  });
  final FileType mediaType;
  final String path;
  final VideoPlayerController? controller;
  @override
  Widget build(BuildContext context) {
    if (mediaType == FileType.image) {
      return Container(
        height: SizeUtils.height * 0.6,
        width: double.infinity,
        decoration: BoxDecoration(
          image: DecorationImage(
            image: FileImage(File(path)),
            fit: BoxFit.cover,
          ),
        ),
      );
    } else if (mediaType == FileType.video) {
      return VideoWidget(
        isInitialized: controller!.value.isInitialized,
        aspectRatio: controller!.value.aspectRatio,
        controller: controller!,
      );
    }
    return const Placeholder();
  }
}
