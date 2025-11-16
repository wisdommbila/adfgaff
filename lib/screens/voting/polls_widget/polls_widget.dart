import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:loading_indicator/loading_indicator.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/poll_provider.dart';
import 'package:twogeda/core/utils/date_strings.dart';
import 'package:twogeda/screens/home/widget/post_engagement_widget.dart';
import 'package:twogeda/screens/voting/create_poll.dart';
import 'package:twogeda/screens/voting/poll_preview_screen/poll_preview_screen.dart';
import 'package:twogeda/screens/voting/poll_result_screen/poll_result_screen.dart';
import 'package:twogeda/screens/voting/pop_up_screen/close_poll_pop_up.dart';
import 'package:twogeda/screens/voting/promote_poll_bottomsheet/promote_poll_bottomsheet.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:provider/provider.dart';

import 'package:repository/polls/polls.dart';
import '../../../widgets/polling_option_widget.dart';

// ignore: must_be_immutable
class PollsWidget extends StatefulWidget {
  const PollsWidget({
    super.key,
    this.onTapFrame,
    this.onView = false,
    this.showElevation = false,
    this.isSuggested = false,
    required this.polls,
  });

  final VoidCallback? onTapFrame;
  final bool onView;
  final bool isSuggested;
  final bool showElevation;
  final Polls polls;

  @override
  State<PollsWidget> createState() => _PollsWidgetState();
}

class _PollsWidgetState extends State<PollsWidget> {
  bool isClosed = false;
  bool isClosing = false;

  @override
  void initState() {
    // TODO: implement initState
    isClosed = widget.polls.isClosed;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PollsBloc, PollsState>(
      listener: (context, state) {
        if (state is ClosingPollState) {
          setState(() {
            isClosing = true;
          });
        } else if (state is PollClosedState) {
          setState(() {
            isClosed = true;
            isClosing = false;
          });
          showToast(context, 'Poll closed successfully');
        } else if (state is PollsErrorState) {
          setState(() {
            isClosing = false;
          });
          showToast(context, state.message, true);
        }
      },
      child: GestureDetector(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => PollPreviewScreen(
                polls: widget.polls,
              ),
            ),
          );
        },
        child: Container(
          padding: EdgeInsets.all(10.h),
          decoration: AppDecoration.fillOnErrorContainer.copyWith(
            borderRadius: BorderRadiusStyle.roundedBorder25,
            boxShadow: widget.showElevation
                ? [
                    const BoxShadow(
                      color: Colors.black54,
                      blurRadius: 2.0,
                      //spreadRadius: 3.0,
                      offset: Offset(3, 0),
                    ),
                  ]
                : null,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    height: 25.adaptSize,
                    width: 25.adaptSize,
                    decoration: AppDecoration.fillOnPrimary.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder12,
                    ),
                    child: CustomImageView(
                      imagePath: widget.polls.creator.profilePicture.isNotEmpty
                          ? widget.polls.creator.profilePicture
                          : ImageConstant.imgYoungManHolding,
                      height: 25.adaptSize,
                      width: 25.adaptSize,
                      radius: BorderRadius.circular(
                        12.h,
                      ),
                      alignment: Alignment.center,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 7.h,
                      top: 4.v,
                      bottom: 3.v,
                    ),
                    child: Text(
                      "${widget.polls.creator.firstName} ${widget.polls.creator.lastName}",
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                  const Spacer(),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 7.v,
                      bottom: 5.v,
                    ),
                    child: Text(
                      DateString.timeString(widget.polls.createdAt),
                      style: theme.textTheme.bodySmall,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 14.v),
              Text(
                widget.polls.question,
                style: theme.textTheme.bodyLarge,
              ),
              if (!widget.isSuggested && widget.polls.mediaFile.isNotEmpty)
                Column(
                  children: [
                    SizedBox(
                      height: 10.v,
                    ),
                    CustomImageView(
                      imagePath: widget.polls.mediaFile,
                      width: double.infinity,
                      radius: BorderRadius.circular(10),
                    ),
                  ],
                ),
              SizedBox(height: 13.v),
              Consumer<PollProvider>(builder: (context, pollProvider, any) {
                PollModel? poll = pollProvider.pollVotes[widget.polls.id];
                if (poll != null) {
                  return Column(
                    children: [
                      SizedBox(
                        height:
                            widget.isSuggested ? SizeUtils.height * 0.13 : null,
                        child: SingleChildScrollView(
                          child: Column(
                            children: List.generate(
                              poll.pollOptions.length,
                              (i) => PollOptionWidget(
                                //onVote: ,
                                optionText: poll.pollOptions[i].content,
                                voteCount: poll.pollOptions[i].votes,
                                totalVotes: poll.totalVotesCount,
                              ),
                            ),
                          ),
                        ),
                      ),
                      SizedBox(height: 10.v),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomImageView(
                                imagePath: ImageConstant.imgIonTime,
                                height: 16.adaptSize,
                                width: 16.adaptSize,
                              ),
                              Padding(
                                padding: EdgeInsets.only(left: 5.h),
                                child: Text(
                                  DateString.getDurationLeft(
                                      widget.polls.closeTime),
                                  style: theme.textTheme.bodyLarge,
                                ),
                              ),
                            ],
                          ),
                          if (!widget.onView)
                            Text(
                              "${widget.polls.totalVotes} votes",
                              style: theme.textTheme.bodyLarge,
                            ),
                        ],
                      ),
                      SizedBox(height: 14.v),
                      if (widget.onView)
                        Column(
                          //crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                PollReportWidget(
                                  isViews: true,
                                  totalVotes: poll.totalViews,
                                  title: 'Views',
                                ),
                                PollReportWidget(
                                  isViews: false,
                                  totalVotes: poll.totalVotesCount,
                                  title: 'Votes',
                                ),
                              ],
                            ),
                            SizedBox(height: 14.v),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                CustomElevatedButton(
                                  onPressed: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) {
                                          return PollResultScreen(
                                            polls: widget.polls,
                                          );
                                        },
                                      ),
                                    );
                                  },
                                  width: 147.h,
                                  text: "View result",
                                  buttonStyle: CustomButtonStyles.fillGray,
                                  buttonTextStyle:
                                      CustomTextStyles.bodyMediumGray10001,
                                ),
                                if (isClosing)
                                  SizedBox(
                                    width: 70.h,
                                    height: 50.v,
                                    child: LoadingIndicator(
                                      indicatorType: Indicator.lineScale,
                                      colors: [theme.primaryColor],
                                      strokeWidth: 2,
                                      backgroundColor: Colors.white,
                                      pathBackgroundColor: Colors.white,
                                    ),
                                  )
                                else
                                  CustomElevatedButton(
                                    onPressed: isClosed
                                        ? null
                                        : () {
                                            showDialog(
                                              context: context,
                                              builder: (context) {
                                                return AlertDialog(
                                                  contentPadding:
                                                      EdgeInsets.symmetric(
                                                    horizontal: 15.h,
                                                    vertical: 12.v,
                                                  ),
                                                  title: Text(
                                                    isClosed
                                                        ? "Closed"
                                                        : "Close poll?",
                                                    style: CustomTextStyles
                                                        .titleMediumBlack900_2,
                                                  ),
                                                  content: ClosePollPopUp(
                                                    onClose: () {
                                                      setState(() {
                                                        isClosing = true;
                                                      });
                                                    },
                                                    poll: widget.polls,
                                                  ),
                                                );
                                              },
                                            );
                                          },
                                    width: 147.h,
                                    text: "Close poll",
                                    buttonStyle:
                                        CustomButtonStyles.fillBlueGray,
                                    buttonTextStyle: CustomTextStyles
                                        .bodyMediumErrorContainer,
                                  ),
                                PopupMenuButton(
                                  icon: CustomImageView(
                                    imagePath: ImageConstant
                                        .imgIconamoonMenuKebabVertical,
                                    height: 16.adaptSize,
                                    width: 16.adaptSize,
                                    margin:
                                        EdgeInsets.symmetric(vertical: 10.v),
                                  ),
                                  itemBuilder: (BuildContext context) =>
                                      <PopupMenuEntry>[
                                    PopupMenuItem(
                                      onTap: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) {
                                              return CreatePollScreen(
                                                isEdit: true,
                                                polls: widget.polls,
                                              );
                                            },
                                          ),
                                        );
                                      },
                                      child: const Text('Edit poll'),
                                    ),
                                    PopupMenuItem(
                                      onTap: () {
                                        showModalBottomSheet(
                                          isScrollControlled: true,
                                          context: context,
                                          shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.only(
                                              topLeft: Radius.circular(12),
                                              topRight: Radius.circular(12),
                                            ),
                                          ),
                                          clipBehavior: Clip.hardEdge,
                                          builder: (context) {
                                            return SizedBox(
                                              height: SizeUtils.height * 0.75,
                                              child: PromotionBottomSheet(
                                                isPost: false,
                                                pollId:
                                                    widget.polls.id.toString(),
                                                title: 'Promote your polls!',
                                                description:
                                                    'Promote your poll, attract a wider audience, and boost poll interaction effortlessly',
                                              ),
                                            );
                                          },
                                        );
                                      },
                                      child: const Text('Promote poll'),
                                    ),
                                    const PopupMenuItem(
                                      child: Text('Share poll'),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      if(widget.polls.isPaid) Row(
                        children: [
                          Text(
                           'PAID',
                            style: theme.textTheme.bodySmall!.copyWith(
                              color: appTheme.purple900,
                              fontWeight: FontWeight.bold,
                              fontSize: widget.isSuggested ? 8 : 12,
                            ),
                          ),
                        ],
                      ),
                    ],
                  );
                } else {
                  return const SizedBox();
                }
              }),
            ],
          ),
        ),
      ),
    );
  }
}

class PollReportWidget extends StatelessWidget {
  const PollReportWidget({
    super.key,
    required this.isViews,
    required this.totalVotes,
    required this.title,
  });

  final int totalVotes;
  final String title;
  final bool isViews;
  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(right: 7.h),
      padding: EdgeInsets.symmetric(
        horizontal: 10.h,
        vertical: 9.v,
      ),
      decoration: AppDecoration.fillOnErrorContainer.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder12,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isViews)
            Icon(
              Icons.remove_red_eye_outlined,
              color: appTheme.black900Cc,
              size: 24,
            )
          else
            CustomImageView(
              imagePath: ImageConstant.imgLaVoteYea,
              height: 24.adaptSize,
              width: 24.adaptSize,
              margin: EdgeInsets.only(bottom: 20.v),
            ),
          Padding(
            padding: EdgeInsets.only(left: 11.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  formatNumber(totalVotes),
                  style: theme.textTheme.headlineSmall,
                ),
                Text(
                  title,
                  style: CustomTextStyles.bodyMediumErrorContainer,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
