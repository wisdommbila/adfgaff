
import 'dart:io';
import 'package:api/api.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http_parser/http_parser.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/media_upload_models.dart';
import 'package:twogeda/screens/home/tag_friends_screen.dart';
import 'package:twogeda/screens/home/widget/job_placeholder.dart';
import 'package:twogeda/screens/home/widget/job_screen.dart';
import 'package:provider/provider.dart';
import 'package:repository/home/home.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:video_player/video_player.dart';
import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:twogeda/screens/home/widget/media_preview_screen.dart';

import '../../APIServices/api_config.dart';
import '../../APIServices/post_api_service.dart';
import '../auth/token_manager.dart';


class PostCreationScreen extends StatefulWidget {
  const PostCreationScreen({
    super.key,
  });

  @override
  _PostCreationScreenState createState() => _PostCreationScreenState();
}

class _PostCreationScreenState extends State<PostCreationScreen> {
  final TextEditingController postTextController = TextEditingController();
  final TextEditingController _textEditingController = TextEditingController();
  List<String> hashtags = [];
  final TokenManager tokenManager = TokenManager();
  String? authToken;
  final String baseUrl = ApiConfig.baseUrl;
  final PostService postService = PostService();
  List<String> receivedHashtags = [];

  List<ProfileInfo> selectedFriends = [];

  int wordCount = 0;
  final int maxWordCount = 1000;
  bool isLoading = false;
  String postHintText = 'What\'s happening?';

  double uploadProgress = 0.0;
  bool isUploading = false;

  bool showMediaOptions = false;

  // Voice recording
  late RecorderController recorderController;
  late AudioPlayer audioPlayer;
  bool isRecording = false;
  bool isWaveformVisible = false;
  late PlayerController playerController;

  @override
  void initState() {
    super.initState();
    _loadAuthToken();
    recorderController = RecorderController();
    audioPlayer = AudioPlayer();
    playerController = PlayerController();
  }

  Future<void> _loadAuthToken() async {
    authToken = await tokenManager.getToken();
  }

  @override
  void dispose() {
    postTextController.removeListener(_countWords);
    postTextController.dispose();
    recorderController.dispose();
    super.dispose();
  }

  void _countWords() {
    final text = postTextController.text;
    final words = text.split(RegExp(r"\s+"));
    setState(() {
      wordCount = words.length;
      if (wordCount >= maxWordCount) {
        postTextController.text = text;
        postTextController.selection =
            TextSelection.fromPosition(TextPosition(offset: text.length));
      }
    });
  }

  Future<void> startRecording(RecorderController controller) async {
    try {
      if (await controller.checkPermission()) {
        await controller.record();
        setState(() {
          isRecording = true;
          isWaveformVisible = true;
        });
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error Start Recording: $e');
      }
    }
  }

  Future<void> stopRecording(BuildContext context) async {
    try {
      final controller = recorderController;
      MediaUploadModel model =
      Provider.of<MediaUploadModel>(context, listen: false);
      String? filePath = await controller.stop();
      setState(() {
        isRecording = false;
      });
      if (filePath != null) {
        File file = File(filePath);
        Uint8List bytes = await file.readAsBytes();
        model.addVoiceNote(bytes);
      } else {
        if (kDebugMode) {
          print('Error: Stopped recording, but file path is null');
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error Stopping Recording: $e');
      }
    }
  }

  void _navigateToTagFriendsPage() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => TagFriendsPage(
          initialSelectedFriends: selectedFriends,
        ),
      ),
    );

    if (result != null) {
      setState(() {
        selectedFriends = result;
      });
    }
  }

  Widget _buildUploadProgressIndicator() {
    return Container(
      margin: const EdgeInsets.all(20),
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(
            width: 80,
            height: 80,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SizedBox(
                  width: 80,
                  height: 80,
                  child: CircularProgressIndicator(
                    value: uploadProgress,
                    backgroundColor: Colors.grey[200],
                    valueColor: AlwaysStoppedAnimation<Color>(
                      theme.primaryColor,
                    ),
                    strokeWidth: 6,
                  ),
                ),
                Text(
                  '${(uploadProgress * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Text(
            'Uploading your post...',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Colors.grey[800],
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Please wait while we process your media files',
            style: TextStyle(
              fontSize: 14,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(2),
            ),
            child: FractionallySizedBox(
              alignment: Alignment.centerLeft,
              widthFactor: uploadProgress,
              child: Container(
                decoration: BoxDecoration(
                  color: theme.primaryColor,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: isUploading
          ? _buildUploadProgressIndicator()
          : CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: Colors.white,
          elevation: 0,
          leading: IconButton(
            onPressed: () {
              Navigator.pop(context, false);
            },
            icon: const Icon(
              Icons.close,
              color: Colors.black,
              size: 24,
            ),
          ),
          title: const Text(
            'Create Post',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          centerTitle: false,
          actions: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              child: ElevatedButton(
                onPressed: () async {
                  _handleUpload();
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff4e0ca2),
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20),
                  ),
                  elevation: 0,
                ),
                child: const Text(
                  'Post',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
        body: BlocListener<PostBloc, PostStates>(
          listener: (context, state) {
            if (state is PostCreatedState) {
              setState(() {
                isLoading = false;
                isUploading = false;
              });
              if (kDebugMode) {
                print(state.post);
              }
              Provider.of<MediaUploadModel>(context, listen: false).clearAll();
              Navigator.pop(context, true);
            } else if (state is PostFailure) {
              setState(() {
                isLoading = false;
                isUploading = false;
              });
              showToast(context, state.message, true);
            }
          },
          child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        TextField(
                          controller: postTextController,
                          style: const TextStyle(
                            fontSize: 16,
                            color: Colors.black,
                          ),
                          decoration: InputDecoration(
                            hintText: postHintText,
                            hintStyle: TextStyle(
                              fontSize: 16,
                              color: Colors.grey[500],
                            ),
                            border: InputBorder.none,
                          ),
                          maxLines: null,
                          minLines: 3,
                        ),
                        const SizedBox(height: 10),

                        // Voice recording waveform
                        if (isRecording)
                          AudioWaveforms(
                            enableGesture: true,
                            size: Size(MediaQuery.of(context).size.width / 2, 50),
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

                        // Job details placeholder
                        Consumer<MediaUploadModel>(
                          builder: (context, job, any) {
                            if (job.jobDetails.isNotEmpty) {
                              SchedulerBinding.instance.addPostFrameCallback((frame) {
                                postTextController.text =
                                'i\'m hiring for a ${job.jobDetails['job_title']} at ${job.jobDetails['company_name']}';
                              });
                              return JobPlaceholder(
                                onRemove: () {
                                  job.removeJobDetails();
                                  postTextController.clear();
                                },
                                onEdit: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => JobScreen(
                                        onEdit: true,
                                        jobDetails: job.jobDetails,
                                      ),
                                    ),
                                  );
                                },
                                location: job.jobDetails['location'],
                                companyName: job.jobDetails['company_name'],
                                jobTitle: job.jobDetails['job_title'],
                              );
                            }
                            return const SizedBox();
                          },
                        ),

                        // Media preview grid
                        Consumer<MediaUploadModel>(
                          builder: (context, model, _) {
                            return Wrap(
                              children: [
                                // Images
                                if (model.images.isNotEmpty)
                                  for (var resultIndex = 0; resultIndex < model.images.length; resultIndex++)
                                    for (var fileIndex = 0; fileIndex < (model.images[resultIndex]?.files.length ?? 0); fileIndex++)
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Stack(
                                          children: [
                                            GestureDetector(
                                              onTap: () {
                                                Navigator.push(
                                                  context,
                                                  MaterialPageRoute(
                                                    builder: (context) => MediaPreviewScreen(
                                                      fileType: FileType.image,
                                                      path: model.images[resultIndex]?.files[fileIndex].path ?? '',
                                                    ),
                                                  ),
                                                );
                                              },
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(10),
                                                child: Image.file(
                                                  File(model.images[resultIndex]?.files[fileIndex].path ?? ''),
                                                  height: 120,
                                                  width: 120,
                                                  fit: BoxFit.cover,
                                                ),
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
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
                                                    if (model.images[resultIndex]?.files.length == 1) {
                                                      Provider.of<MediaUploadModel>(context, listen: false)
                                                          .removeMedia(imageIndex: resultIndex);
                                                    } else {
                                                      model.images[resultIndex]?.files.removeAt(fileIndex);
                                                      model.notifyListeners();
                                                    }
                                                  },
                                                  padding: EdgeInsets.zero,
                                                  color: appTheme.whiteA700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                // Videos
                                if (model.videos.isNotEmpty)
                                  for (var resultIndex = 0; resultIndex < model.videos.length; resultIndex++)
                                    for (var fileIndex = 0; fileIndex < (model.videos[resultIndex]?.files.length ?? 0); fileIndex++)
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Stack(
                                          children: [
                                            VideoPlayerWidget(
                                              videoFile: File(model.videos[resultIndex]?.files[fileIndex].path ?? ''),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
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
                                                    if (model.videos[resultIndex]?.files.length == 1) {
                                                      Provider.of<MediaUploadModel>(context, listen: false)
                                                          .removeMedia(videoIndex: resultIndex);
                                                    } else {
                                                      model.videos[resultIndex]?.files.removeAt(fileIndex);
                                                      model.notifyListeners();
                                                    }
                                                  },
                                                  padding: EdgeInsets.zero,
                                                  color: appTheme.whiteA700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                // Audio files
                                if (model.audios.isNotEmpty)
                                  for (var resultIndex = 0; resultIndex < model.audios.length; resultIndex++)
                                    for (var fileIndex = 0; fileIndex < (model.audios[resultIndex]?.files.length ?? 0); fileIndex++)
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Stack(
                                          children: [
                                            Container(
                                              height: 120,
                                              width: 120,
                                              decoration: BoxDecoration(
                                                color: Colors.red.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: const Icon(Icons.music_note, size: 50, color: Colors.red),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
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
                                                    if (model.audios[resultIndex]?.files.length == 1) {
                                                      Provider.of<MediaUploadModel>(context, listen: false)
                                                          .removeMedia(audioIndex: resultIndex);
                                                    } else {
                                                      model.audios[resultIndex]?.files.removeAt(fileIndex);
                                                      model.notifyListeners();
                                                    }
                                                  },
                                                  padding: EdgeInsets.zero,
                                                  color: appTheme.whiteA700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                // Voice notes
                                if (model.voiceNotes.isNotEmpty)
                                  for (var i = 0; i < model.voiceNotes.length; i++)
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Stack(
                                        children: [
                                          Container(
                                            height: 120,
                                            width: 120,
                                            decoration: BoxDecoration(
                                              color: Colors.grey.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(10),
                                            ),
                                            child: const Icon(
                                              Icons.mic_none_outlined,
                                              size: 50,
                                              color: Colors.black,
                                            ),
                                          ),
                                          Positioned(
                                            top: 0,
                                            right: 0,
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
                                                  Provider.of<MediaUploadModel>(context, listen: false)
                                                      .removeMedia(voiceNoteIndex: i);
                                                },
                                                padding: EdgeInsets.zero,
                                                color: appTheme.whiteA700,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                // Word docs
                                if (model.wordDocs.isNotEmpty)
                                  for (var resultIndex = 0; resultIndex < model.wordDocs.length; resultIndex++)
                                    for (var fileIndex = 0; fileIndex < model.wordDocs[resultIndex].files.length; fileIndex++)
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Stack(
                                          children: [
                                            Container(
                                              height: 120,
                                              width: 120,
                                              decoration: BoxDecoration(
                                                color: Colors.blue.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: const Icon(
                                                Icons.document_scanner,
                                                size: 50,
                                                color: Colors.blue,
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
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
                                                    if (model.wordDocs[resultIndex].files.length == 1) {
                                                      Provider.of<MediaUploadModel>(context, listen: false)
                                                          .removeMedia(wordDocsIndex: resultIndex);
                                                    } else {
                                                      model.wordDocs[resultIndex].files.removeAt(fileIndex);
                                                      model.notifyListeners();
                                                    }
                                                  },
                                                  padding: EdgeInsets.zero,
                                                  color: appTheme.whiteA700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),

                                // Excel docs
                                if (model.excelDocs.isNotEmpty)
                                  for (var resultIndex = 0; resultIndex < model.excelDocs.length; resultIndex++)
                                    for (var fileIndex = 0; fileIndex < model.excelDocs[resultIndex].files.length; fileIndex++)
                                      Padding(
                                        padding: const EdgeInsets.all(8.0),
                                        child: Stack(
                                          children: [
                                            Container(
                                              height: 120,
                                              width: 120,
                                              decoration: BoxDecoration(
                                                color: Colors.green.withOpacity(0.1),
                                                borderRadius: BorderRadius.circular(10),
                                              ),
                                              child: const Icon(
                                                Icons.table_chart,
                                                size: 50,
                                                color: Colors.green,
                                              ),
                                            ),
                                            Positioned(
                                              top: 0,
                                              right: 0,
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
                                                    if (model.excelDocs[resultIndex].files.length == 1) {
                                                      Provider.of<MediaUploadModel>(context, listen: false)
                                                          .removeMedia(excelDocsIndex: resultIndex);
                                                    } else {
                                                      model.excelDocs[resultIndex].files.removeAt(fileIndex);
                                                      model.notifyListeners();
                                                    }
                                                  },
                                                  padding: EdgeInsets.zero,
                                                  color: appTheme.whiteA700,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                              ],
                            );
                          },
                        ),

                        // Tagged friends chips
                        if (selectedFriends.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: [
                                for (int i = 0; i < selectedFriends.length; i++)
                                  Chip(
                                    label: Text(
                                      selectedFriends[i].username ?? '',
                                      style: const TextStyle(fontSize: 13),
                                    ),
                                    deleteIcon: const Icon(Icons.close, size: 16),
                                    onDeleted: () {
                                      setState(() {
                                        selectedFriends.removeAt(i);
                                      });
                                    },
                                    backgroundColor: Colors.grey[200],
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(16),
                                    ),
                                  ),
                              ],
                            ),
                          ),

                        // Hashtags display
                        if (receivedHashtags.isNotEmpty)
                          Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: receivedHashtags
                                  .map((tag) => Chip(
                                label: Text(
                                  '#$tag',
                                  style: const TextStyle(
                                    fontSize: 13,
                                    color: Color(0xff4e0ca2),
                                  ),
                                ),
                                backgroundColor: const Color(0xff4e0ca2).withOpacity(0.1),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(16),
                                ),
                              ))
                                  .toList(),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),

              // Bottom toolbar
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border(
                    top: BorderSide(color: Colors.grey[300]!, width: 0.5),
                  ),
                ),
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                child: Row(
                  children: [
                    IconButton(
                      onPressed: () async {
                        final FilePickerResult? images = await FilePicker.platform.pickFiles(
                          type: FileType.image,
                          allowMultiple: true,
                        );
                        if (images != null) {
                          Provider.of<MediaUploadModel>(context, listen: false).addImage(images);
                        }
                      },
                      icon: const Icon(
                        Icons.image_outlined,
                        color: Color(0xff4e0ca2),
                        size: 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        final FilePickerResult? video = await FilePicker.platform.pickFiles(
                          type: FileType.video,
                          allowMultiple: true,
                        );
                        if (video != null) {
                          Provider.of<MediaUploadModel>(context, listen: false).addVideo(video);
                        }
                      },
                      icon: const Icon(
                        Icons.videocam_outlined,
                        color: Color(0xff4e0ca2),
                        size: 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return const JobScreen();
                            },
                          ),
                        );
                      },
                      icon: const Icon(
                        Icons.work_outline,
                        color: Color(0xff4e0ca2),
                        size: 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () async {
                        FilePickerResult? result = await FilePicker.platform.pickFiles(
                          type: FileType.custom,
                          allowMultiple: true,
                          allowedExtensions: ['mp3', 'wav'],
                        );
                        if (result != null && result.files.isNotEmpty) {
                          Provider.of<MediaUploadModel>(context, listen: false).addAudio(result);
                        }
                      },
                      icon: const Icon(
                        Icons.music_note_outlined,
                        color: Color(0xff4e0ca2),
                        size: 24,
                      ),
                    ),
                    IconButton(
                      onPressed: () {
                        setState(() {
                          showMediaOptions = !showMediaOptions;
                        });
                      },
                      icon: Icon(
                        showMediaOptions ? Icons.expand_more : Icons.add_circle_outline,
                        color: const Color(0xff4e0ca2),
                        size: 24,
                      ),
                    ),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        _showHashtagBottomSheet();
                      },
                      icon: const Icon(
                        Icons.tag,
                        color: Color(0xff4e0ca2),
                        size: 24,
                      ),
                    ),
                    IconButton(
                      onPressed: _navigateToTagFriendsPage,
                      icon: const Icon(
                        Icons.person_add_outlined,
                        color: Color(0xff4e0ca2),
                        size: 24,
                      ),
                    ),
                  ],
                ),
              ),

              // Expandable media options
              if (showMediaOptions)
                Container(
                  decoration: BoxDecoration(
                    color: Colors.grey[50],
                    border: Border(
                      top: BorderSide(color: Colors.grey[300]!, width: 0.5),
                    ),
                  ),
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMediaOption(
                        icon: Icons.mic_none,
                        label: isRecording ? 'Recording...' : 'Voice Note',
                        iconColor: isRecording ? Colors.red : const Color(0xff4e0ca2),
                        onTap: () {
                          if (isRecording) {
                            stopRecording(context);
                          } else {
                            startRecording(recorderController);
                          }
                        },
                      ),
                      _buildMediaOption(
                        icon: Icons.description_outlined,
                        label: 'Word Doc',
                        onTap: () async {
                          FilePickerResult? result = await FilePicker.platform.pickFiles(
                            type: FileType.custom,
                            allowMultiple: true,
                            allowedExtensions: ['docx'],
                          );
                          if (result != null && result.files.isNotEmpty) {
                            Provider.of<MediaUploadModel>(context, listen: false).addWordDoc(result);
                          }
                        },
                      ),
                      _buildMediaOption(
                        icon: Icons.table_chart_outlined,
                        label: 'Excel',
                        onTap: () async {
                          FilePickerResult? result = await FilePicker.platform.pickFiles(
                            type: FileType.custom,
                            allowMultiple: true,
                            allowedExtensions: ['xlsx', 'csv'],
                          );
                          if (result != null && result.files.isNotEmpty) {
                            Provider.of<MediaUploadModel>(context, listen: false).addExcelDoc(result);
                          }
                        },
                      ),
                      _buildMediaOption(
                        icon: Icons.folder_outlined,
                        label: 'Others',
                        onTap: () async {
                          FilePickerResult? result = await FilePicker.platform.pickFiles(
                            type: FileType.custom,
                            allowMultiple: true,
                            allowedExtensions: [
                              'pdf',
                              'doc',
                              'docx',
                              'txt',
                              'xlsx',
                              'csv',
                              'ppt',
                              'pptx',
                              'apk',
                              'exe',
                              'msi',
                              'bat',
                              'com',
                              'cmd',
                              'jar',
                              'sh',
                            ],
                          );
                          if (result != null && result.files.isNotEmpty) {
                            Provider.of<MediaUploadModel>(context, listen: false).addOtherFile(result);
                          }
                        },
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMediaOption({
    required IconData icon,
    required String label,
    required VoidCallback onTap,
    Color? iconColor,
  }) {
    return InkWell(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: iconColor ?? const Color(0xff4e0ca2), size: 28),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(
              fontSize: 11,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }

  void _showHashtagBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => Padding(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: HashtagInputTextField(
          onHashtagsChanged: (hashtags) {
            setState(() {
              receivedHashtags = hashtags;
            });
          },
        ),
      ),
    );
  }

  Future<void> _handleUpload() async {
    setState(() {
      isLoading = true;
      isUploading = true;
      uploadProgress = 0.0;
    });

    try {
      final mediaUploadFiles = Provider.of<MediaUploadModel>(context, listen: false);
      final postBloc = BlocProvider.of<PostBloc>(context);

      Map<String, dynamic> mediaFiles = {};
      if (mediaUploadFiles.images.isNotEmpty) {
        mediaFiles['images'] = mediaUploadFiles.images;
      }
      if (mediaUploadFiles.audios.isNotEmpty) {
        mediaFiles['audios'] = mediaUploadFiles.audios;
      }
      if (mediaUploadFiles.videos.isNotEmpty) {
        mediaFiles['videos'] = mediaUploadFiles.videos;
      }
      if (mediaUploadFiles.excelDocs.isNotEmpty) {
        mediaFiles['excelDocs'] = mediaUploadFiles.excelDocs;
      }
      if (mediaUploadFiles.wordDocs.isNotEmpty) {
        mediaFiles['wordDocs'] = mediaUploadFiles.wordDocs;
      }
      if (mediaUploadFiles.voiceNotes.isNotEmpty) {
        mediaFiles['voiceNotes'] = mediaUploadFiles.voiceNotes;
      }

      List<MultipartFile> mediaUploads = [];
      int totalFiles = 0;
      int processedFiles = 0;

      // Count total files for progress calculation
      for (var files in mediaFiles.keys) {
        if (files == 'voiceNotes') {
          totalFiles += (mediaFiles[files] as List).length;
        } else {
          for (var fileResult in mediaFiles[files]) {
            if (fileResult is FilePickerResult) {
              totalFiles += fileResult.files.length;
            }
          }
        }
      }

      // Process files with progress updates
      for (var files in mediaFiles.keys) {
        if (files == 'images') {
          List images = mediaFiles[files];
          for (var image in images) {
            if (image is FilePickerResult) {
              for (var file in image.files) {
                String fileName = file.name;
                String filePath = file.path!;
                String fileType = 'image/${file.extension}';

                final uploadFile = await MultipartFile.fromFile(
                  filePath,
                  filename: fileName,
                  contentType: MediaType.parse(fileType),
                );
                mediaUploads.add(uploadFile);

                processedFiles++;
                setState(() {
                  uploadProgress = (processedFiles / totalFiles) * 0.5;
                });
              }
            }
          }
        } else if (files == 'videos') {
          List videos = mediaFiles[files];
          for (var video in videos) {
            if (video is FilePickerResult) {
              for (var file in video.files) {
                String fileName = file.name;
                String filePath = file.path!;
                String fileType = 'video/${file.extension}';

                final uploadFile = await MultipartFile.fromFile(
                  filePath,
                  filename: fileName,
                  contentType: MediaType.parse(fileType),
                );
                mediaUploads.add(uploadFile);

                processedFiles++;
                setState(() {
                  uploadProgress = (processedFiles / totalFiles) * 0.5;
                });
              }
            }
          }
        } else if (files == 'audios') {
          List audios = mediaFiles[files];
          for (var audio in audios) {
            if (audio is FilePickerResult) {
              for (var file in audio.files) {
                String fileName = file.name;
                String filePath = file.path!;
                String fileType = 'audio/${file.extension}';

                final uploadFile = await MultipartFile.fromFile(
                  filePath,
                  filename: fileName,
                  contentType: MediaType.parse(fileType),
                );
                mediaUploads.add(uploadFile);

                processedFiles++;
                setState(() {
                  uploadProgress = (processedFiles / totalFiles) * 0.5;
                });
              }
            }
          }
        } else if (files == 'excelDocs') {
          List excelFiles = mediaFiles[files];
          for (var excel in excelFiles) {
            if (excel is FilePickerResult) {
              for (var file in excel.files) {
                String fileName = file.name;
                String filePath = file.path!;
                String fileType = 'application/${file.extension}';

                final uploadFile = await MultipartFile.fromFile(
                  filePath,
                  filename: fileName,
                  contentType: MediaType.parse(fileType),
                );
                mediaUploads.add(uploadFile);

                processedFiles++;
                setState(() {
                  uploadProgress = (processedFiles / totalFiles) * 0.5;
                });
              }
            }
          }
        } else if (files == 'wordDocs') {
          List wordDocs = mediaFiles[files];
          for (var word in wordDocs) {
            if (word is FilePickerResult) {
              for (var file in word.files) {
                String fileName = file.name;
                String filePath = file.path!;
                String fileType = 'application/${file.extension}';

                final uploadFile = await MultipartFile.fromFile(
                  filePath,
                  filename: fileName,
                  contentType: MediaType.parse(fileType),
                );
                mediaUploads.add(uploadFile);

                processedFiles++;
                setState(() {
                  uploadProgress = (processedFiles / totalFiles) * 0.5;
                });
              }
            }
          }
        } else if (files == 'voiceNotes') {
          List voiceNotes = mediaFiles[files];
          for (var voiceNote in voiceNotes) {
            String fileName = '${DateTime.now().toIso8601String()}-Record';
            String fileType = 'audio/wav';

            final uploadFile = MultipartFile.fromBytes(
              voiceNote,
              filename: fileName,
              contentType: MediaType.parse(fileType),
            );
            mediaUploads.add(uploadFile);

            processedFiles++;
            setState(() {
              uploadProgress = (processedFiles / totalFiles) * 0.5;
            });
          }
        }
      }

      // Create post with progress callback
      postBloc.add(
        CreatePostWithProgress(
          token: authToken!,
          data: {
            'postData': {
              'text_content': postTextController.text,
              'hashtags': receivedHashtags,
              'tagged_users': selectedFriends.map((e) => e.id).toList(),
              'is_job_post': mediaUploadFiles.jobDetails.isNotEmpty,
              if (mediaUploadFiles.jobDetails.isNotEmpty) 'job_details': mediaUploadFiles.jobDetails,
            },
            if (mediaUploads.isNotEmpty) 'files': mediaUploads,
          },
          onProgress: (progress) {
            setState(() {
              uploadProgress = 0.5 + (progress * 0.5);
            });
          },
        ),
      );
    } catch (e) {
      setState(() {
        isLoading = false;
        isUploading = false;
      });
      if (kDebugMode) {
        print('Error during upload: $e');
      }
    }
  }
}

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
    return Container(
      padding: const EdgeInsets.all(20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Add Hashtags',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              IconButton(
                onPressed: () => Navigator.pop(context),
                icon: const Icon(Icons.close),
              ),
            ],
          ),
          const SizedBox(height: 16),
          if (hashtags.isNotEmpty)
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: hashtags
                  .map((tag) => Chip(
                label: Text('#$tag'),
                deleteIcon: const Icon(Icons.close, size: 16),
                onDeleted: () => removeHashtag(tag),
                backgroundColor: const Color(0xff4e0ca2).withOpacity(0.1),
                labelStyle: const TextStyle(color: Color(0xff4e0ca2)),
              ))
                  .toList(),
            ),
          const SizedBox(height: 16),
          TextField(
            controller: _textEditingController,
            onSubmitted: (text) {
              addLastWordAsHashtag();
            },
            decoration: InputDecoration(
              hintText: 'Type hashtag and press enter...',
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              prefixIcon: const Icon(Icons.tag, color: Color(0xff4e0ca2)),
            ),
          ),
          const SizedBox(height: 20),
        ],
      ),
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

      widget.onHashtagsChanged(hashtags);
    }
  }

  void removeHashtag(String tag) {
    setState(() {
      hashtags.remove(tag);
    });

    widget.onHashtagsChanged(hashtags);
  }
}