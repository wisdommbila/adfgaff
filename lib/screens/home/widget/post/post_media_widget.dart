import 'dart:io';
import 'package:capped_progress_indicator/capped_progress_indicator.dart';
import 'package:chewie/chewie.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:open_file_plus/open_file_plus.dart';
import 'package:path_provider/path_provider.dart';
import 'package:audio_session/audio_session.dart';
import 'package:just_audio/just_audio.dart';
import 'package:random_name_generator/random_name_generator.dart';
import 'package:rxdart/rxdart.dart';
import 'package:twogeda/screens/home/widget/post/voice_note_widget.dart';
import 'package:video_player/video_player.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../../../core/utils/icons.dart';
import '../seek_bar.dart';

enum CustomFileType {
  image,
  video,
  music,
  voiceNote,
  word,
  excel,
  other,
}

// Global video manager to handle multiple videos
class VideoManager {
  static final VideoManager _instance = VideoManager._internal();
  factory VideoManager() => _instance;
  VideoManager._internal();

  VideoPlayerController? _currentPlayingController;
  String? _currentPlayingUrl;

  void setCurrentPlaying(VideoPlayerController controller, String url) {
    if (_currentPlayingController != null &&
        _currentPlayingController != controller &&
        _currentPlayingController!.value.isPlaying) {
      _currentPlayingController!.pause();
    }
    _currentPlayingController = controller;
    _currentPlayingUrl = url;
  }

  void pauseCurrentVideo() {
    if (_currentPlayingController != null &&
        _currentPlayingController!.value.isPlaying) {
      _currentPlayingController!.pause();
    }
  }

  void clearCurrentPlaying() {
    _currentPlayingController = null;
    _currentPlayingUrl = null;
  }

  bool isCurrentlyPlaying(String url) {
    return _currentPlayingUrl == url &&
        _currentPlayingController != null &&
        _currentPlayingController!.value.isPlaying;
  }
}

class PostMediaWidget extends StatefulWidget {
  const PostMediaWidget({
    super.key,
    this.imageHeight,
    this.imageWidth,
    this.imageMoreColor,
    required this.fileType,
    required this.fileExtension,
    required this.file,
  });

  final CustomFileType fileType;
  final String fileExtension;
  final String file;
  final double? imageHeight;
  final double? imageWidth;
  final Color? imageMoreColor;

  @override
  State<PostMediaWidget> createState() => _PostMediaWidgetState();
}

class _PostMediaWidgetState extends State<PostMediaWidget> {
  late VideoPlayerController videoPlayerController;
  late ChewieController chewieController;

  @override
  void initState() {
    super.initState();
    if (widget.fileType == CustomFileType.video) {
      _initializeVideoPlayer();
    }
  }

  void _initializeVideoPlayer() {
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(widget.file));
    chewieController = ChewieController(
      videoPlayerController: videoPlayerController,
      autoPlay: false, // We'll control this manually
      looping: false,
      autoInitialize: true,
      aspectRatio: 16 / 9, // Standard aspect ratio
      allowedScreenSleep: false,
      allowFullScreen: true,
      allowMuting: true,
      showControls: true,
      materialProgressColors: ChewieProgressColors(
        playedColor: theme.primaryColor,
        handleColor: theme.primaryColor,
        backgroundColor: Colors.grey.withOpacity(0.3),
        bufferedColor: Colors.grey.withOpacity(0.6),
      ),
      placeholder: Container(
        color: Colors.black12,
        child: const Center(
          child: CircularProgressIndicator(),
        ),
      ),
      errorBuilder: (context, errorMessage) {
        return Container(
          color: Colors.black12,
          child: const Center(
            child: Icon(
              Icons.error_outline,
              color: Colors.red,
              size: 50,
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    if (widget.fileType == CustomFileType.image) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: CustomImageView(
          height: widget.imageHeight,
          width: widget.imageWidth,
          imagePath: widget.file,
          fit: BoxFit.cover,
          color: widget.imageMoreColor,
        ),
      );
    } else if (widget.fileType == CustomFileType.video) {
      return EnhancedVideoPlayer(
        controller: chewieController,
        videoController: videoPlayerController,
        videoUrl: widget.file,
        height: widget.imageHeight,
        width: widget.imageWidth,
      );
    } else if (widget.fileType == CustomFileType.music) {
      return VoiceNoteWidget(
        url: widget.file,
        width: MediaQuery.of(context).size.width * 0.68,
      );
    } else if (widget.fileType == CustomFileType.excel) {
    return FileWidget(
    image: IconsConstant.excel,
    file: widget.file,
    fileExtension: widget.fileExtension,
    );
    } else if (widget.fileType == CustomFileType.voiceNote) {
    return VoiceNoteWidget(
    url: widget.file,
    width: MediaQuery.of(context).size.width * 0.68,
    );
    } else if (widget.fileType == CustomFileType.other) {
    return FileWidget(
    image: IconsConstant.otherFiles,
    file: widget.file,
    fileExtension: widget.fileExtension,
    );
    }
    return const Placeholder();
  }

  @override
  void dispose() {
    if (widget.fileType == CustomFileType.video) {
      chewieController.dispose();
      videoPlayerController.dispose();
    }
    super.dispose();
  }
}

class EnhancedVideoPlayer extends StatefulWidget {
  const EnhancedVideoPlayer({
    super.key,
    required this.controller,
    required this.videoController,
    required this.videoUrl,
    this.height,
    this.width,
  });

  final ChewieController controller;
  final VideoPlayerController videoController;
  final String videoUrl;
  final double? height;
  final double? width;

  @override
  State<EnhancedVideoPlayer> createState() => _EnhancedVideoPlayerState();
}

class _EnhancedVideoPlayerState extends State<EnhancedVideoPlayer> {
  bool _hasPlayedOnce = false;
  final VideoManager _videoManager = VideoManager();

  @override
  Widget build(BuildContext context) {
    // Calculate responsive height
    final screenWidth = MediaQuery.of(context).size.width;
    final calculatedHeight = widget.height ?? (screenWidth * 9 / 16); // 16:9 aspect ratio

    return VisibilityDetector(
      key: Key('video_${widget.videoUrl}'),
      onVisibilityChanged: _onVisibilityChanged,
      child: Container(
        height: calculatedHeight,
        width: widget.width ?? screenWidth,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.black,
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(20),
          child: Stack(
            children: [
              // Video player
              SizedBox(
                height: calculatedHeight,
                width: widget.width ?? screenWidth,
                child: Chewie(controller: widget.controller),
              ),

              // Play button overlay (shows when paused)
              if (!widget.videoController.value.isPlaying)
                Positioned.fill(
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.3),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Center(
                      child: GestureDetector(
                        onTap: () {
                          _playVideo();
                        },
                        child: Container(
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: Colors.black.withOpacity(0.7),
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            Icons.play_arrow,
                            color: Colors.white,
                            size: 40,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  void _onVisibilityChanged(VisibilityInfo info) {
    final isVisible = info.visibleFraction > 0.7; // 70% visible

    if (isVisible && !_hasPlayedOnce && widget.videoController.value.isInitialized) {
      // Auto-play when scrolled into view for the first time
      _playVideo();
      _hasPlayedOnce = true;
    } else if (!isVisible && widget.videoController.value.isPlaying) {
      // Pause when scrolled out of view
      _pauseVideo();
    }
  }

  void _playVideo() {
    if (widget.videoController.value.isInitialized) {
      _videoManager.setCurrentPlaying(widget.videoController, widget.videoUrl);
      widget.videoController.play();
      if (mounted) setState(() {});
    }
  }

  void _pauseVideo() {
    if (widget.videoController.value.isPlaying) {
      widget.videoController.pause();
      if (mounted) setState(() {});
    }
  }

  @override
  void dispose() {
    // Clean up if this was the currently playing video
    if (_videoManager.isCurrentlyPlaying(widget.videoUrl)) {
      _videoManager.clearCurrentPlaying();
    }
    super.dispose();
  }
}

class FileWidget extends StatefulWidget {
  const FileWidget({
    super.key,
    required this.image,
    required this.file,
    required this.fileExtension,
    this.width,
    this.height,
  });

  final String image;
  final String file;
  final String fileExtension;
  final double? width;
  final double? height;

  @override
  State<FileWidget> createState() => _FileWidgetState();
}

class _FileWidgetState extends State<FileWidget> {
  bool isLoading = false;
  double? progress;

  @override
  Widget build(BuildContext context) {
    final containerWidth = widget.width ?? 200;
    final containerHeight = widget.height ?? 200;

    return Container(
      width: containerWidth,
      height: containerHeight,
      decoration: BoxDecoration(
        color: theme.primaryColor.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: theme.primaryColor.withOpacity(0.3),
          width: 1,
        ),
      ),
      child: Stack(
        children: [
          // Background icon
          Positioned.fill(
            child: Center(
              child: CustomImageView(
                imagePath: widget.image,
                height: containerHeight * 0.4,
                width: containerWidth * 0.4,
                color: theme.primaryColor.withOpacity(0.3),
              ),
            ),
          ),

          // Content overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.3),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // File type icon
                  CustomImageView(
                    imagePath: widget.image,
                    height: 60,
                    width: 60,
                  ),
                  const SizedBox(height: 12),

                  // File extension
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: theme.primaryColor,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Text(
                      widget.fileExtension.toUpperCase(),
                      style: theme.textTheme.titleSmall?.copyWith(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Download button
                  GestureDetector(
                    onTap: () {
                      if (!isLoading) {
                        final randomName = RandomNames();
                        if (kDebugMode) {
                          print(randomName.name());
                        }
                        String fileName =
                            '${randomName.name()}.${widget.fileExtension}';
                        downloadFile(widget.file, fileName);
                      }
                      setState(() {
                        isLoading = !isLoading;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 8,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Icon(
                        isLoading ? Icons.close : Icons.download,
                        color: theme.primaryColor,
                        size: 24,
                      ),
                    ),
                  ),

                  // Progress indicator
                  if (isLoading) ...[
                    const SizedBox(height: 12),
                    Container(
                      width: containerWidth * 0.6,
                      height: 6,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(20),
                        color: Colors.white.withOpacity(0.3),
                      ),
                      child: LinearCappedProgressIndicator(
                        backgroundColor: Colors.transparent,
                        color: Colors.white,
                        value: progress,
                        minHeight: 6,
                        cornerRadius: 20,
                      ),
                    ),
                  ],

                  const SizedBox(height: 12),
                  Text(
                    'Tap to download',
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> downloadFile(String fileUrl, String fileName) async {
    try {
      // Create an instance of Dio
      Dio dio = Dio();

      // Get the directory where the downloaded file will be stored
      Directory directory = await getApplicationDocumentsDirectory();

      // Start the download and save the file
      Response response = await dio.get(
        fileUrl,
        onReceiveProgress: (received, total) {
          if (total != -1) {
            setState(() {
              double progress = (received / total * 100);
              this.progress = progress;
            });
            if (kDebugMode) {
              print("$progress%");
            }
          }
        },
        options: Options(
          responseType: ResponseType.bytes,
          followRedirects: false,
        ),
      );

      // Construct the complete file path
      String filePath = '${directory.path}/$fileName';

      // Write the downloaded file to disk
      File file = File(filePath);
      await file.writeAsBytes(response.data);
      OpenFile.open(filePath);
      // File downloaded successfully
      print('File downloaded to $filePath');
    } catch (e) {
      // Error occurred during download
      print('Error downloading file: $e');
    }
  }
}