import 'package:api/models/home/post/job_post_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/home/home.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/icons.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:twogeda/widgets/custom_toast.dart';

import '../../auth/token_manager.dart';

class JobPreviewScreen extends StatefulWidget {
  const JobPreviewScreen({super.key, required this.jobPost});
  final JobPost jobPost;
  @override
  State<JobPreviewScreen> createState() => _JobPreviewScreenState();
}

class _JobPreviewScreenState extends State<JobPreviewScreen> {
  String time = '';

  @override
  void initState() {
    // TODO: implement initState
    final date = widget.jobPost.createdAt.isNotEmpty
        ? DateTime.parse(widget.jobPost.createdAt)
        : DateTime.now();
    time = timeago.format(date);
    super.initState();
  }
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
          backgroundColor: appTheme.whiteA700,
          title: const Text('Job description'),
        ),
        body: BlocListener<PostBloc, PostStates>(
          listener: (context, state){
            if(state is PostRequestCompleted){
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message);
            } else if (state is PostFailure){
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message, false);
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomImageView(
                            imagePath: IconsConstant.bag,
                            height: 38,
                            width: 38,
                            fit: BoxFit.cover,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                widget.jobPost.jobTitle,
                                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  fontWeight: FontWeight.bold,
                                  fontSize: 24,
                                ),
                              ),
                              // const SizedBox(
                              //   height: 10,
                              // ),
                              Text(
                                widget.jobPost.companyName,
                                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                              // const SizedBox(
                              //   height: 10,
                              // ),
                              Text(
                                widget.jobPost.location,
                                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  fontSize: 16,
                                ),
                              ),
                              // const SizedBox(
                              //   height: 10,
                              // ),
                              Text(
                                'N${widget.jobPost.minSalary} to N${widget.jobPost.maxSalary}',
                                style: Theme.of(context).textTheme.titleMedium!.copyWith(
                                  //fontWeight: FontWeight.bold,
                                  fontSize: 16,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      Text(
                        time,
                        style: Theme.of(context).textTheme.bodySmall!.copyWith(
                              color: Colors.black26,
                            ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primaryColor,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      onPressed: () async {
                        final token = await TokenManager().getToken();
                        if (context.mounted) {
                          context.read<PostBloc>().add(
                            ApplyToJob(
                              jobId: widget.jobPost.post.toString(),
                              token: token!,
                            ),
                          );
                          setState(() {
                            isLoading = true;
                          });
                        }
                      },
                      child: Text('Apply', style:
                      Theme.of(context).textTheme.titleMedium!.copyWith(
                        color: Colors.white,
                      ),),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Job Description',
                    maxLines: 10,
                    style: theme.textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Text(
                    widget.jobPost.jobDescription,
                    maxLines: 10,
                    style: theme.textTheme.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
