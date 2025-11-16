import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/post_card.dart';
import 'package:twogeda/widgets/custom_toast.dart';

import '../../core/app_export.dart';

class SharePostScreen extends StatefulWidget {
  const SharePostScreen({super.key, required this.post, required this.time});
  final PostModel post;
  final String time;
  @override
  State<SharePostScreen> createState() => _SharePostScreenState();
}

class _SharePostScreenState extends State<SharePostScreen> {
  bool isLoading = false;
  final TextEditingController postController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.white,
          automaticallyImplyLeading: false,
          elevation: 0,
          toolbarHeight: 100,
          title: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Share this post",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                  color: theme.primaryColor,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              const Text(
                "You may add caption",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w300,
                  color: Colors.black,
                ), // Change the text color
              ),
            ],
          ),
          actions: [
            IconButton(
              onPressed: () {
                Navigator.pop(context);
              },
              icon: const Icon(
                Icons.clear,
                color: Colors.black,
                size: 30,
              ),
            ),
          ],
        ),
        body: BlocListener<PostBloc, PostStates>(
          listener: (context, state) {
            if (state is PostCreatedState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, 'Shared');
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              children: [
                TextField(
                  controller: postController,
                  style: theme.textTheme.titleMedium,
                  decoration: const InputDecoration(
                    hintText: 'Enter your caption here...',
                    border: OutlineInputBorder(),
                  ),
                  maxLines: 5,
                ),
                const SizedBox(
                  height: 10,
                ),
                ShaderMask(
                  shaderCallback: (Rect bounds) {
                    return LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.white.withOpacity(0.9),
                        Colors.white.withOpacity(0.0),
                      ],
                    ).createShader(bounds);
                  },
                  child: PostCard(
                    post: widget.post,
                    time: widget.time,
                  ),
                ),
                SizedBox(
                  height: 10.v,
                ),
                SizedBox(
                  height: 50.v,
                  width: SizeUtils.width,
                  child: ElevatedButton(
                    onPressed: () async {
                      if (postController.text.isNotEmpty) {
                        final postBloc = BlocProvider.of<PostBloc>(context);
                        final token = await TokenManager().getToken();
                        setState(() {
                          isLoading = true;
                        });
                        postBloc.add(
                          CreateRePost(
                            token: token!,
                            postId: widget.post.id.toString(),
                            data: {
                              'text_content': postController.text,
                            },
                          ),
                        );
                      } else {
                        showToast(context,
                            'You cannot repost with an empty caption', true);
                      }
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff4e0ca2),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    child: const Text(
                      'Share',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 15,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
