import 'dart:io';

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class VideoPlayerWidget extends StatefulWidget {
  final File videoFile;

  const VideoPlayerWidget({super.key, required this.videoFile});

  @override
  _VideoPlayerWidgetState createState() => _VideoPlayerWidgetState();
}

class _VideoPlayerWidgetState extends State<VideoPlayerWidget> {
  late VideoPlayerController _controller;
  late Future<void> _initializeVideoPlayerFuture;

  @override
  void initState() {
    _controller = VideoPlayerController.file(widget.videoFile);
    _initializeVideoPlayerFuture = _controller.initialize();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 120,
      height: 120,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: AspectRatio(
          aspectRatio: _controller.value.aspectRatio,
          child: VideoPlayer(_controller),
        ),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}

class HashtagInputTextField extends StatefulWidget {
  final void Function(List<String> hashtags) onHashtagsChanged;

  const HashtagInputTextField({
    super.key,
    required this.onHashtagsChanged,
  });

  @override
  _HashtagInputTextFieldState createState() => _HashtagInputTextFieldState();
}

class _HashtagInputTextFieldState extends State<HashtagInputTextField> {
  final TextEditingController _textEditingController = TextEditingController();
  List<String> hashtags = [];

  @override
  Widget build(BuildContext context) {
    return Column(
      children: <Widget>[
        Container(
          padding: const EdgeInsets.all(5.0),
          decoration: BoxDecoration(
            border: Border.all(width: 1.0, color: Colors.grey),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Wrap(
            children: [
              Wrap(
                alignment: WrapAlignment.start,
                spacing: 10.0,
                runSpacing: 4.0,
                children: <Widget>[
                  Container(
                    margin: const EdgeInsets.only(top: 10),
                    decoration: BoxDecoration(
                      color: const Color(0xFFFF8A15),
                      borderRadius: BorderRadius.circular(8.0),
                    ),
                    padding: const EdgeInsets.all(8.0),
                    child: const Text(
                      'Add Hashtag',
                      style: TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                  for (String tag in hashtags)
                    Chip(
                      label: Text("#$tag",
                          style: const TextStyle(color: Colors.white)),
                      backgroundColor: const Color(0xFFFF8A15),
                      onDeleted: () {
                        removeHashtag(tag);
                      },
                      deleteIcon: const Icon(
                        Icons.close, // Replace with your custom icon
                        size: 18.0, // Adjust the size as needed
                        color: Colors.white, // Customize the color
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(
                            10.0), // Adjust the border radius as needed
                      ),
                    ),
                ],
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _textEditingController,
                      onSubmitted: (text) {
                        addLastWordAsHashtag();
                      },
                      decoration: const InputDecoration(
                        hintText: 'Type here...',
                        border: InputBorder.none,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
        const SizedBox(height: 10.0),
      ],
    );
  }

  void addLastWordAsHashtag() {
    final text = _textEditingController.text;
    final words = text.split(RegExp(r'\s+'));

    if (words.isNotEmpty) {
      var lastWord = words.last;

      if (lastWord.startsWith('#')) {
        lastWord = lastWord.substring(1);
      }

      setState(() {
        hashtags.add(lastWord);
        _textEditingController.clear();
      });

      // Call the callback function to notify the parent widget
      widget.onHashtagsChanged(hashtags);
    }
  }

  void removeHashtag(String tag) {
    setState(() {
      hashtags.remove(tag);
    });

    // Call the callback function to notify the parent widget
    widget.onHashtagsChanged(hashtags);
  }
}
