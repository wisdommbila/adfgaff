import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/home/widget/job_screen.dart';
import 'package:twogeda/screens/home/widget/media_preview_screen.dart';
import 'package:provider/provider.dart';
import 'package:flutter/material.dart';

import '../../core/providers/media_upload_models.dart';
import 'create_post.dart';

// globals.dart
List<Uint8List> globalVoiceNotes = [];

class ContainerGrid extends StatefulWidget {
  const ContainerGrid({super.key});

  @override
  State<ContainerGrid> createState() => _ContainerGridState();
}

class _ContainerGridState extends State<ContainerGrid> {
  late RecorderController recorderController;
  late AudioPlayer audioPlayer;
  bool isRecording = false; // Define isRecording
  bool isWaveformVisible = false; // Track visibility of the AudioWaveforms
  late PlayerController playerController; // Add this line

  @override
  void initState() {
    super.initState();
    recorderController = RecorderController();
    audioPlayer = AudioPlayer();
    playerController = PlayerController(); // Initialize PlayerController
  }

  @override
  void dispose() {
    recorderController.dispose();
    super.dispose();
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
      // Access the MediaUploadModel using Provider
      MediaUploadModel model =
      Provider.of<MediaUploadModel>(context, listen: false);
      String? filePath = await controller.stop();
      setState(() {
        isRecording = false;
      });
      if (filePath != null) {
        // Read the file contents as bytes (Uint8List)
        File file = File(filePath);
        Uint8List bytes = await file.readAsBytes();
        // Add the voice note to the model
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

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        if (isRecording) // Show AudioWaveforms based on visibility flag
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
        Consumer<MediaUploadModel>(
          builder: (context, model, _) {
            final List<Widget> containers = [
              // Fixed Photos ContainerItem with multi-selection
              ContainerItem(
                text: 'Photos',
                iconData: Icons.image,
                onPressed: () async {
                  try {
                    final FilePickerResult? images = await FilePicker.platform.pickFiles(
                      type: FileType.image,
                      allowMultiple: true, // Enable multiple selection
                    );

                    if (images != null) {
                      model.addImage(images);

                      if (kDebugMode) {
                        print('Selected ${images.files.length} images');
                        print('Media Upload Model after adding images: $model');
                      }

                      List<File> allMedia = model.getAllMedia();
                      if (kDebugMode) {
                        print('All Media Files:');
                        for (File file in allMedia) {
                          print(file.path);
                        }
                      }
                    }
                  } catch (e) {
                    if (kDebugMode) {
                      print('Error selecting images: $e');
                    }
                  }
                },
              ),

              ContainerItem(
                text: 'Videos',
                iconData: Icons.business,
                onPressed: () async {
                  final FilePickerResult? video =
                  await FilePicker.platform.pickFiles(
                    type: FileType.video,
                    allowMultiple: true, // You can also enable multiple for videos
                  );
                  if (video != null) {
                    model.addVideo(video);
                  }
                },
              ),
              ContainerItem(
                text: 'Jobs',
                iconData: Icons.shopping_bag_outlined,
                iconColor: Colors.black,
                onPressed: () {
                  // Add functionality for Photos
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) {
                        return const JobScreen();
                      },
                    ),
                  );
                },
              ),
              ContainerItem(
                text: 'Music',
                iconData: Icons.music_note,
                iconColor: Colors.red,
                onPressed: () async {
                  FilePickerResult? result =
                  await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowMultiple: true, // Enable multiple for audio files
                    allowedExtensions: [
                      'mp3',
                      'wav'
                    ], // Add more audio extensions if needed
                  );

                  if (result != null && result.files.isNotEmpty) {
                    model.addAudio(result);
                  }
                },
              ),
              ContainerItem(
                text: isRecording ? 'Recording...' : 'Voice Note',
                textColor: isRecording ? appTheme.redA700 : Colors.black,
                iconData: Icons.mic_none_outlined,
                iconColor: isRecording ? appTheme.redA700 : Colors.black,
                onPressed: () {
                  if (isRecording) {
                    stopRecording(context);
                  } else {
                    startRecording(recorderController);
                  }
                },
              ),

              ContainerItem(
                text: 'Word Doc',
                iconData: Icons.insert_drive_file,
                onPressed: () async {
                  FilePickerResult? result =
                  await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowMultiple: true, // Enable multiple for documents
                    allowedExtensions: [
                      'docx'
                    ], // Add more extensions if needed
                  );

                  if (result != null && result.files.isNotEmpty) {
                    model.addWordDoc(result);
                  }
                },
              ),
              ContainerItem(
                text: 'Excel doc',
                iconData: Icons.insert_drive_file,
                onPressed: () async {
                  FilePickerResult? result =
                  await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowMultiple: true, // Enable multiple for excel files
                    allowedExtensions: [
                      'xlsx', // Fixed typo from 'xlxs' to 'xlsx'
                      'csv'
                    ], // Add more extensions if needed
                  );
                  if (result != null && result.files.isNotEmpty) {
                    model.addExcelDoc(result);
                  }
                },
              ),
              ContainerItem(
                text: 'Others',
                iconData: Icons.insert_drive_file,
                onPressed: () async {
                  FilePickerResult? result =
                  await FilePicker.platform.pickFiles(
                    type: FileType.custom,
                    allowMultiple: true, // Enable multiple for other files
                    allowedExtensions: [
                      'pdf', 'doc', 'docx', 'txt', 'xlsx', 'csv', 'ppt',
                      'pptx',
                      'apk', 'exe', 'msi', 'bat', 'com', 'cmd', 'jar', 'sh',
                      // Add more extensions as needed
                    ],
                  );
                  if (result != null && result.files.isNotEmpty) {
                    model.addOtherFile(result);
                  }
                },
              ),
            ];

            List<List<Widget>?> rows = [];
            for (var i = 0; i < containers.length; i += 4) {
              rows.add(containers.sublist(i, i + 4));
            }

            return ListView(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              children: [
                Wrap(
                  children: [
                    // Updated image display logic for multiple files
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
                                        borderRadius: BorderRadius.circular(100)
                                    ),
                                    child: IconButton(
                                      icon: const Icon(Icons.close),
                                      onPressed: () {
                                        // If this is the only file in the result, remove the entire result
                                        if (model.images[resultIndex]?.files.length == 1) {
                                          Provider.of<MediaUploadModel>(context, listen: false)
                                              .removeMedia(imageIndex: resultIndex);
                                        } else {
                                          // Remove just this specific file from the result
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

                    // Updated video display logic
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
                                  ),
                                ),
                              ],
                            ),
                          ),

                    // Updated audio display logic
                    if (model.audios.isNotEmpty)
                      for (var resultIndex = 0; resultIndex < model.audios.length; resultIndex++)
                        for (var fileIndex = 0; fileIndex < (model.audios[resultIndex]?.files.length ?? 0); fileIndex++)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Stack(
                              children: [
                                const Icon(Icons.music_note, size: 50, color: Colors.red),
                                Positioned(
                                  top: 0,
                                  right: 0,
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
                                  ),
                                ),
                              ],
                            ),
                          ),

                    if (model.voiceNotes.isNotEmpty)
                      for (var i = 0; i < model.voiceNotes.length; i++)
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: Stack(
                            children: [
                              const Icon(
                                Icons.mic_none_outlined,
                                size: 50,
                                color: Colors.black,
                              ),
                              Positioned(
                                top: 0,
                                right: 0,
                                child: IconButton(
                                  icon: const Icon(Icons.close),
                                  onPressed: () {
                                    Provider.of<MediaUploadModel>(context, listen: false)
                                        .removeMedia(voiceNoteIndex: i);
                                  },
                                ),
                              ),
                            ],
                          ),
                        ),

                    // Updated word docs display logic
                    if (model.wordDocs.isNotEmpty)
                      for (var resultIndex = 0; resultIndex < model.wordDocs.length; resultIndex++)
                        for (var fileIndex = 0; fileIndex < model.wordDocs[resultIndex].files.length; fileIndex++)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Stack(
                              children: [
                                const Icon(
                                  Icons.document_scanner,
                                  size: 50,
                                  color: Colors.black,
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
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
                                  ),
                                ),
                              ],
                            ),
                          ),

                    // Updated excel docs display logic
                    if (model.excelDocs.isNotEmpty)
                      for (var resultIndex = 0; resultIndex < model.excelDocs.length; resultIndex++)
                        for (var fileIndex = 0; fileIndex < model.excelDocs[resultIndex].files.length; fileIndex++)
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Stack(
                              children: [
                                const Icon(
                                  Icons.document_scanner,
                                  size: 50,
                                  color: Colors.black,
                                ),
                                Positioned(
                                  top: 0,
                                  right: 0,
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
                                  ),
                                ),
                              ],
                            ),
                          ),
                  ],
                ),
                for (var row in rows)
                  Row(
                    children: [
                      for (var container in row!)
                        Expanded(
                          child: Container(
                            margin: const EdgeInsets.all(5.0),
                            child: container,
                          ),
                        ),
                    ],
                  ),
              ],
            );
          },
        ),
      ],
    );
  }
}


// ContainerItem and other widget classes remain the same...
class ContainerItem extends StatelessWidget {
  final String text;
  final IconData iconData;
  final Color iconColor;
  final Function()? onPressed;
  final Color textColor;

  const ContainerItem({
    super.key,
    required this.text,
    required this.iconData,
    this.iconColor = const Color(0xff4e0ca2),
    this.textColor = Colors.black,
    this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10.0),
        ),
        elevation: 0.0,
        side: const BorderSide(color: Colors.grey, width: 1.0),
      ),
      child: SizedBox(
        height: 100,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(iconData, size: 20, color: iconColor),
            const SizedBox(height: 4),
            Text(
              text,
              style: TextStyle(
                fontSize: 12,
                color: textColor,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

