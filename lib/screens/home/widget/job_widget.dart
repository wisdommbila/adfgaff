import 'package:api/models/home/post/job_post_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository/home/home.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/job_preview_screen.dart';

import '../../../core/utils/icons.dart';

class JobWidget extends StatefulWidget {
  const JobWidget({
    super.key,
    this.onApply,
    required this.jobPost,
  });
  final JobPost jobPost;
  final VoidCallback? onApply;
  @override
  State<JobWidget> createState() => _JobWidgetState();
}

class _JobWidgetState extends State<JobWidget> {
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

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
      //margin: const EdgeInsets.only(bottom: 10),
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        color: Colors.white,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  CustomImageView(
                    imagePath: IconsConstant.bag,
                    height: 26,
                    width: 26,
                    fit: BoxFit.cover,
                  ),
                  const SizedBox(
                    width: 5,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '2geda.net',
                        style: Theme.of(context).textTheme.titleSmall!.copyWith(
                              color: Colors.black26,
                            ),
                      ),
                      const SizedBox(
                        height: 5,
                      ),
                      Text(
                        'Product Manager',
                        style: Theme.of(context).textTheme.titleMedium,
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
          SizedBox(
            height: 10.v,
          ),
          const SizedBox(
            height: 10,
            child: Divider(
              thickness: 1,
              color: Colors.black12,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          JobInfoRow(
            icon: IconsConstant.money,
            text:
                'NGN ${widget.jobPost.minSalary} to ${widget.jobPost.maxSalary}',
          ),
          const SizedBox(
            height: 10,
          ),
          JobInfoRow(
            icon: Icons.location_on,
            text: widget.jobPost.location,
          ),
          const SizedBox(
            height: 10,
          ),
          JobInfoRow(
            icon: IconsConstant.people,
            text: '${widget.jobPost.totalApplicants} applicants',
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            children: [
              Expanded(
                child: SizedBox(
                  width: 170,
                  height: 50,
                  child: OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      //backgroundColor: Colors.red,
                      textStyle:
                          Theme.of(context).textTheme.titleMedium!.copyWith(
                                color: Colors.white,
                              ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                        side: BorderSide(
                          color: theme.primaryColor,
                        ),
                      ),
                    ),
                    onPressed: () {
                      Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => JobPreviewScreen(
                              jobPost: widget.jobPost,
                            ),
                          ));
                    },
                    child: const Text('View Description'),
                  ),
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: SizedBox(
                  width: 170,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: theme.primaryColor,
                      textStyle:
                          Theme.of(context).textTheme.titleMedium!.copyWith(
                                color: Colors.white,
                              ),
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
                        if(widget.onApply != null){
                          widget.onApply!.call();
                        }
                      }
                    },
                    child: Text(
                      'Apply',
                      style: Theme.of(context).textTheme.titleMedium!.copyWith(
                            color: Colors.white,
                          ),
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
            child: Divider(
              thickness: 1,
              color: Colors.black12,
            ),
          ),
        ],
      ),
    );
  }
}

class JobInfoRow extends StatelessWidget {
  const JobInfoRow({
    super.key,
    required this.icon,
    required this.text,
  });
  final dynamic icon;
  final String text;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (icon is String)
          CustomImageView(
            imagePath: icon,
            height: 26,
            width: 26,
            fit: BoxFit.cover,
          )
        else
          Icon(
            icon,
            size: 26,
            color: Colors.red,
          ),
        const SizedBox(
          width: 10,
        ),
        Text(
          text,
          style: Theme.of(context).textTheme.titleMedium,
        ),
      ],
    );
  }
}
