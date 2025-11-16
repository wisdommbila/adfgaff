// import 'package:file_picker/file_picker.dart';
// import 'package:flutter/material.dart';
// import 'package:image_picker/image_picker.dart';
// import 'package:provider/provider.dart';
// import 'dart:typed_data';

// import 'package:twogeda/core/providers/media_upload_models.dart';

// // PICK IMAGES (Gallery or Camera)
// Future<void> pickImages(BuildContext context, {bool fromCamera = false}) async {
//   final ImagePicker picker = ImagePicker();
//   final List<XFile> picked = fromCamera
//       ? [await picker.pickImage(source: ImageSource.camera)]
//       : await picker.pickMultiImage();

//   if (picked.isNotEmpty) {
//     Provider.of<MediaUploadModel>(context, listen: false).addImages(picked
//         .map(
//             (x) => FilePickerResult([PlatformFile(name: x.name, path: x.path)]))
//         .toList());
//   }
// }

// // PICK VIDEOS
// Future<void> pickVideos(BuildContext context) async {
//   final result = await FilePicker.platform.pickFiles(
//     type: FileType.video,
//     allowMultiple: true,
//   );
//   if (result != null && result.files.isNotEmpty) {
//     Provider.of<MediaUploadModel>(context, listen: false).addVideos([result]);
//   }
// }

// // PICK AUDIOS / MUSIC
// Future<void> pickAudios(BuildContext context) async {
//   final result = await FilePicker.platform.pickFiles(
//     type: FileType.audio,
//     allowMultiple: true,
//   );
//   if (result != null && result.files.isNotEmpty) {
//     Provider.of<MediaUploadModel>(context, listen: false).addAudios([result]);
//   }
// }

// // PICK EXCEL FILES
// Future<void> pickExcelDocs(BuildContext context) async {
//   final result = await FilePicker.platform.pickFiles(
//     type: FileType.custom,
//     allowedExtensions: ['xls', 'xlsx'],
//     allowMultiple: true,
//   );
//   if (result != null && result.files.isNotEmpty) {
//     Provider.of<MediaUploadModel>(context, listen: false)
//         .addExcelDocs([result]);
//   }
// }

// // PICK WORD FILES
// Future<void> pickWordDocs(BuildContext context) async {
//   final result = await FilePicker.platform.pickFiles(
//     type: FileType.custom,
//     allowedExtensions: ['doc', 'docx'],
//     allowMultiple: true,
//   );
//   if (result != null && result.files.isNotEmpty) {
//     Provider.of<MediaUploadModel>(context, listen: false).addWordDocs([result]);
//   }
// }

// // PICK VOICE NOTE (FROM RECORDER OR FILE)
// Future<void> pickVoiceNotes(BuildContext context) async {
//   final result = await FilePicker.platform.pickFiles(
//     type: FileType.audio,
//     allowedExtensions: ['wav', 'mp3'],
//     allowMultiple: true,
//   );
//   if (result != null && result.files.isNotEmpty) {
//     Provider.of<MediaUploadModel>(context, listen: false)
//         .addVoiceNotes([result]);
//   }
// }
