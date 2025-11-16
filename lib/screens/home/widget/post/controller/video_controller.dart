// Create this new file: video_controller_manager.dart
import 'package:video_player/video_player.dart';
import 'package:flutter/material.dart';

class VideoControllerManager {
  static final VideoControllerManager _instance = VideoControllerManager._internal();
  factory VideoControllerManager() => _instance;
  VideoControllerManager._internal();

  final Map<String, VideoPlayerController> _controllers = {};
  VideoPlayerController? _currentPlayingController;

  VideoPlayerController? getController(String videoUrl) {
    return _controllers[videoUrl];
  }

  Future<VideoPlayerController> getOrCreateController(String videoUrl) async {
    if (_controllers.containsKey(videoUrl)) {
      return _controllers[videoUrl]!;
    }

    final controller = VideoPlayerController.networkUrl(Uri.parse(videoUrl));
    await controller.initialize();
    controller.setLooping(true);
    controller.setVolume(0.5);
    _controllers[videoUrl] = controller;

    return controller;
  }

  void playVideo(VideoPlayerController controller) {
    if (_currentPlayingController != null &&
        _currentPlayingController != controller &&
        _currentPlayingController!.value.isPlaying) {
      _currentPlayingController!.pause();
    }

    _currentPlayingController = controller;
    controller.play();
  }

  void pauseVideo(VideoPlayerController controller) {
    if (controller.value.isPlaying) {
      controller.pause();
    }
    if (_currentPlayingController == controller) {
      _currentPlayingController = null;
    }
  }

  void pauseAllVideos() {
    for (var controller in _controllers.values) {
      if (controller.value.isPlaying) {
        controller.pause();
      }
    }
    _currentPlayingController = null;
  }

  void disposeController(String videoUrl) {
    if (_controllers.containsKey(videoUrl)) {
      _controllers[videoUrl]!.dispose();
      _controllers.remove(videoUrl);
    }
  }

  void disposeAll() {
    for (var controller in _controllers.values) {
      controller.dispose();
    }
    _controllers.clear();
    _currentPlayingController = null;
  }
}