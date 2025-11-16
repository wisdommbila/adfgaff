import 'dart:io';

import 'package:audio_waveforms/audio_waveforms.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';

class MediaUploadModel extends ChangeNotifier {
  List<FilePickerResult?>? _images;
  List<FilePickerResult?>? _videos;
  List<FilePickerResult?>? _audios;
  List<Uint8List>? _voiceNotes;
  List<FilePickerResult>? _wordDocs;
  List<FilePickerResult>? _excelDocs;
  Map<String, dynamic> jobDetails = {};
  List<FilePickerResult>? _otherFiles;
  final List<RecorderController> _recorderControllers = [];

  List<RecorderController> get recorderControllers => _recorderControllers;

  List<FilePickerResult?> get images => _images ?? [];
  List<FilePickerResult?> get videos => _videos ?? [];
  List<FilePickerResult?> get audios => _audios ?? [];
  List<FilePickerResult> get wordDocs => _wordDocs ?? [];
  List<FilePickerResult> get excelDocs => _excelDocs ?? [];
  List<FilePickerResult> get otherFiles => _otherFiles ?? [];
  List<Uint8List> get voiceNotes => _voiceNotes ?? [];

  void addJobDetails(Map<String, dynamic> details) {
    jobDetails = details;
    notifyListeners();
  }

  void removeJobDetails() {
    jobDetails.clear();
    notifyListeners();
  }

  void addImage(FilePickerResult? image) {
    print('Adding image: $image');
    _images ??= [];
    _images!.add(image);
    notifyListeners();
  }

  void addVideo(FilePickerResult? video) {
    _videos ??= [];
    _videos!.add(video);
    notifyListeners();
  }

  void addAudio(FilePickerResult? audio) {
    _audios ??= [];
    _audios!.add(audio);
    notifyListeners();
  }

  void addVoiceNote(Uint8List voiceNote) {
    _voiceNotes ??= [];
    _voiceNotes!.add(voiceNote);
    notifyListeners();
  }

  void addWordDoc(FilePickerResult wordDocs) {
    _wordDocs ??= [];
    _wordDocs!.add(wordDocs);
    notifyListeners();
  }

  void addExcelDoc(FilePickerResult excelDocs) {
    _excelDocs ??= [];
    _excelDocs!.add(excelDocs);
    notifyListeners();
  }

  void addOtherFile(FilePickerResult otherFiles) {
    _otherFiles ??= [];
    _otherFiles!.add(otherFiles);
    notifyListeners();
  }

  void removeMedia({
    int? imageIndex,
    int? videoIndex,
    int? audioIndex,
    int? voiceNoteIndex,
    int? wordDocsIndex,
    int? excelDocsIndex,
  }) {
    if (imageIndex != null) {
      _images?.removeAt(imageIndex);
    }
    if (videoIndex != null) {
      _videos?.removeAt(videoIndex);
    }
    if (audioIndex != null) {
      _audios?.removeAt(audioIndex);
    }
    if (voiceNoteIndex != null) {
      _voiceNotes?.removeAt(voiceNoteIndex);
    }
    if (wordDocsIndex != null) {
      _wordDocs?.removeAt(wordDocsIndex);
    }
    if (excelDocsIndex != null) {
      _excelDocs?.removeAt(excelDocsIndex);
    }

    notifyListeners();
  }

  List<File> getAllMedia() {
    List<File> allMedia = [];

    if (_images != null) {
      allMedia.addAll(_images!.map((image) => File(image!.files.first.path!)));
    }
    if (_videos != null) {
      allMedia.addAll(_videos!.map((video) => File(video!.files.first.path!)));
    }
    if (_audios != null) {
      allMedia.addAll(_audios!.map((audio) => File(audio!.files.first.path!)));
    }
    if (_voiceNotes != null) {
      allMedia
          .addAll(_voiceNotes!.map((voiceNote) => File.fromRawPath(voiceNote)));
    }
    if (_wordDocs != null) {
      allMedia
          .addAll(_wordDocs!.map((wordDoc) => File(wordDoc.files.first.path!)));
    }
    if (_excelDocs != null) {
      allMedia.addAll(
          _excelDocs!.map((excelDoc) => File(excelDoc.files.first.path!)));
    }
    if (_otherFiles != null) {
      allMedia.addAll(
          _otherFiles!.map((otherFile) => File(otherFile.files.first.path!)));
    }

    return allMedia;
  }

  RecorderController createRecorderController() {
    final controller = RecorderController();
    _recorderControllers.add(controller);
    return controller;
  }

  // Add a method to remove a RecorderController
  void removeRecorderController(RecorderController controller) {
    controller.dispose();
    _recorderControllers.remove(controller);
    notifyListeners();
  }

  void clearAll() {
    _images = null;
    _videos = null;
    _audios = null;
    _voiceNotes = null;
    _wordDocs = null;
    _excelDocs = null;
    _otherFiles = null;
    jobDetails.clear();
    notifyListeners();
  }
}
