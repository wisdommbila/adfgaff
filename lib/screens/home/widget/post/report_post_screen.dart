import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';

import '../../../../widgets/custom_toast.dart';

class ReportPostScreen extends StatefulWidget {
  const ReportPostScreen({super.key, required this.postId});
  final String postId;
  @override
  State<ReportPostScreen> createState() => _ReportPostScreenState();
}

class _ReportPostScreenState extends State<ReportPostScreen> {
  final TextEditingController reportController = TextEditingController();
  PlatformFile? image;
  bool isLoading = false;
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            color: appTheme.black900,
          ),
          title: Text(
            'Report Abuse',
            style: theme.textTheme.titleLarge,
          ),
          centerTitle: true,
        ),
        body: BlocListener<PostBloc, PostStates>(
          listener: (context, state) {
            if (state is PostCreatedState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, 'Reported');
              Navigator.pop(context);
            } else if (state is PostFailure) {
              setState(() {
                isLoading = false;
              });
              showToast(
                context,
                state.message,
                true,
              );
            }
          },
          child: Container(
            color: appTheme.whiteA700,
            padding: const EdgeInsets.all(12),
            child: Column(
              children: [
                Text(
                  '''Your opinions mean a lot to us as a team so as to create a community that is safe for everyone.''',
                  style: theme.textTheme.bodyMedium,
                  maxLines: 2,
                ),
                SizedBox(
                  height: 10.v,
                ),
                TextField(
                  controller: reportController,
                  style: theme.textTheme.titleMedium,
                  decoration: const InputDecoration(
                    hintText: 'Enter your complain here...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 7,
                ),
                SizedBox(
                  height: 15.v,
                ),
                SizedBox(
                  height: 50.v,
                  width: 170.h,
                  child: ElevatedButton(
                    onPressed: () async {
                      FilePickerResult? result =
                          await FilePicker.platform.pickFiles(
                        type: FileType.image,
                      );
                      if (result == null || result.files.isEmpty) {
                        showToast(context, 'No file selected', true);
                        return;
                      }
                      if (result.files.first.size > 5 * 1024 * 1024) {
                        showToast(context, 'File size exceeds 5MB', true);
                        return;
                      }
                      setState(() {
                        try {
                          image = result.files.first;
                        } on Exception catch (e) {
                          showToast(context, 'Error selecting file: $e', true);
                        } catch (e) {
                          showToast(context, 'Unexpected error: $e', true);
                        }
                      });
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xffB469EF),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Add Image/File',
                      style: theme.textTheme.titleMedium!.copyWith(
                        color: appTheme.whiteA700,
                      ),
                    ),
                  ),
                ),
                SizedBox(
                  height: 10.v,
                ),
                if (image != null)
                  Stack(
                    children: [
                      CustomImageView(
                        imagePath: image!.path,
                        alignment: Alignment.topLeft,
                        height: 100,
                        width: 150,
                        radius: BorderRadius.circular(12),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          highlightColor: appTheme.whitePurple,
                          onPressed: () {
                            setState(() {
                              image = null;
                            });
                          },
                          icon: const Icon(Icons.close),
                        ),
                      )
                    ],
                  ),
                const Spacer(),
                SizedBox(
                  height: 50.v,
                  width: SizeUtils.width,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (reportController.text.isNotEmpty) {
                        final postBloc = BlocProvider.of<PostBloc>(context);
                        final token = await TokenManager().getToken();
                        setState(() {
                          isLoading = true;
                        });
                        postBloc.add(
                          ReportPost(
                            token: token!,
                            data: {
                              'post': widget.postId,
                              'reason': reportController.text,
                            },
                          ),
                        );
                      } else {
                        showToast(context, 'Fields cannot be empty', true);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: appTheme.black900,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: Text(
                      'Share',
                      style: theme.textTheme.titleMedium!.copyWith(
                        color: appTheme.whiteA700,
                      ),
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
