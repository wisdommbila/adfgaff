import 'package:api/api.dart';
import 'package:api/models/polls/paystack.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:twogeda/core/providers/poll_provider.dart';
import 'package:twogeda/core/utils/date_strings.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/widgets/adverts_widget.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:twogeda/widgets/polling_option_widget.dart';
import 'package:provider/provider.dart';
import 'package:repository/polls/polls.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';

import '../../../core/utils/image_constant.dart';
import '../../../core/utils/size_utils.dart';
import '../../../theme/app_decoration.dart';
import '../../../theme/custom_button_style.dart';
import '../../../theme/custom_text_style.dart';
import '../../../theme/theme_helper.dart';
import '../../../utils/webview_page.dart';
import '../../../widgets/admob_widget.dart';
import '../../../widgets/app_bar/app_bar_leading_image.dart';
import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/app_bar/appbar_trailing_image.dart';
import '../../../widgets/app_bar/custom_app_bar.dart';
import '../../../widgets/custom_elevated_button.dart';
import '../../../widgets/custom_image_view.dart';
import '../poll_preview_one_dialog/poll_preview_one_dialog.dart';

// ignore_for_file: must_be_immutable
class PollPreviewScreen extends StatefulWidget {
  const PollPreviewScreen({super.key, required this.polls});
  final Polls polls;
  @override
  State<PollPreviewScreen> createState() => _PollPreviewScreenState();
}

class _PollPreviewScreenState extends State<PollPreviewScreen> {
  TextEditingController javascriptController = TextEditingController();
  bool isLoading = false;
  // List<PollOption> options = [];
  // int totalVotes = 0;
  int votedOption = 0;
  @override
  void initState() {
    // TODO: implement initState
    //options = widget.polls.options;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: _buildAppBar(context),
          body: BlocListener<PollsBloc, PollsState>(
            listener: (context, state) async {
              if (state is PollVotedState) {
                final pollProvider =
                    Provider.of<PollProvider>(context, listen: false);
                setState(() {
                  isLoading = false;
                });
                if (!widget.polls.isPaid) {
                  pollProvider.updatePollVote(widget.polls.id, votedOption);
                  showToast(context, state.poll.message);
                } else {
                  final Paystack? paystackInfo = state.poll.data?.paystack;
                  if (paystackInfo != null) {
                    final success = await Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => WebViewPage(
                          paymentUrl: paystackInfo.authorizationUrl,
                        ),
                      ),
                    );
                    if (success) {
                      pollProvider.updatePollVote(widget.polls.id, votedOption);
                      if (context.mounted) {
                        showToast(context, state.poll.message);
                      }
                    } else {
                      if (context.mounted) {
                        showToast(context, 'Failed please try again', true);
                      }
                    }
                  }
                }
              } else if (state is PollsErrorState) {
                setState(() {
                  isLoading = false;
                });
                showToast(context, state.message, true);
              }
            },
            child: Container(
              padding: EdgeInsets.all(10.v),
              height: SizeUtils.height,
              child: ListView(
                children: [
                  SizedBox(
                    width: double.maxFinite,
                    child: Container(
                      padding: EdgeInsets.all(10.h),
                      decoration: AppDecoration.outlineBlack9001,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              CustomImageView(
                                imagePath: widget
                                        .polls.creator.profilePicture.isNotEmpty
                                    ? widget.polls.creator.profilePicture
                                    : ImageConstant.imgYoungManHolding,
                                height: 40.adaptSize,
                                width: 40.adaptSize,
                                radius: BorderRadius.circular(20.h),
                                alignment: Alignment.center,
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                    left: 7.h, top: 4.v, bottom: 3.v),
                                child: Text(
                                  "${widget.polls.creator.firstName} ${widget.polls.creator.lastName}",
                                  style: theme.textTheme.bodyLarge,
                                ),
                              ),
                              const Spacer(),
                              Padding(
                                padding: EdgeInsets.only(top: 7.v, bottom: 5.v),
                                child: Text(
                                  DateString.timeString(widget.polls.createdAt),
                                  style: CustomTextStyles.bodyMediumBlack900,
                                ),
                              )
                            ],
                          ),
                          SizedBox(height: 14.v),
                          Text(
                            widget.polls.question,
                            style: theme.textTheme.titleLarge,
                          ),
                          SizedBox(height: 13.v),
                          Consumer<PollProvider>(
                              builder: (context, pollProvider, any) {
                            PollModel? poll =
                                pollProvider.pollVotes[widget.polls.id];
                            return Column(
                              children: [
                                Column(
                                  children: List.generate(
                                    poll!.pollOptions.length,
                                    (i) => PollOptionWidget(
                                      onVote: () async {
                                        if (!widget.polls.isClosed) {
                                          if (widget.polls.isPaid) {
                                            showDialog(
                                                context: context,
                                                builder:
                                                    (BuildContext context) {
                                                  return AlertDialog(
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12.h),
                                                    ),
                                                    backgroundColor:
                                                        appTheme.whiteA700,
                                                    title: Text(
                                                      'You are paying',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: theme.textTheme
                                                          .titleMedium,
                                                    ),
                                                    alignment: Alignment.center,
                                                    content: Text(
                                                      'NGN ${widget.polls.amount}',
                                                      textAlign:
                                                          TextAlign.center,
                                                      style: theme
                                                          .textTheme.titleLarge
                                                          ?.copyWith(
                                                        color:
                                                            theme.primaryColor,
                                                        fontSize: 24.fSize,
                                                      ),
                                                    ),
                                                    actions: [
                                                      CustomElevatedButton(
                                                        onPressed: () async {
                                                          setState(() {
                                                            isLoading = true;
                                                            votedOption = poll
                                                                .pollOptions[i]
                                                                .id;
                                                          });
                                                          Navigator.pop(
                                                              context);
                                                          final pollsBloc =
                                                              BlocProvider.of<
                                                                      PollsBloc>(
                                                                  context);
                                                          final authToken =
                                                              await TokenManager()
                                                                  .getToken();
                                                          pollsBloc.add(
                                                            VotePoll(
                                                              token: authToken!,
                                                              pollId: widget
                                                                  .polls.id
                                                                  .toString(),
                                                              voteData: {
                                                                'option_id': poll
                                                                    .pollOptions[
                                                                        i]
                                                                    .id,
                                                              },
                                                            ),
                                                          );
                                                        },
                                                        height: 58.v,
                                                        width: double.infinity,
                                                        margin: EdgeInsets.only(
                                                            right: 6.h),
                                                        buttonStyle:
                                                            CustomButtonStyles
                                                                .fillPrimaryTL12,
                                                        buttonTextStyle: theme
                                                            .textTheme
                                                            .bodyLarge!
                                                            .copyWith(
                                                          color: appTheme
                                                              .whiteA700,
                                                        ),
                                                        text: 'PAY NOW',
                                                      ),
                                                      SizedBox(
                                                        height: 20.v,
                                                      ),
                                                      CustomElevatedButton(
                                                        onPressed: () {
                                                          Navigator.pop(
                                                              context);
                                                        },
                                                        height: 58.v,
                                                        margin: EdgeInsets.only(
                                                            right: 6.h),
                                                        buttonStyle:
                                                            CustomButtonStyles
                                                                .fillWhite,
                                                        buttonTextStyle: theme
                                                            .textTheme
                                                            .bodyLarge!
                                                            .copyWith(
                                                          color: theme
                                                              .primaryColor,
                                                        ),
                                                        text: 'GO BACK',
                                                      ),
                                                    ],
                                                  );
                                                });
                                          } else {
                                            setState(() {
                                              isLoading = true;
                                              votedOption =
                                                  poll.pollOptions[i].id;
                                            });
                                            final pollsBloc =
                                                BlocProvider.of<PollsBloc>(
                                                    context);
                                            final authToken =
                                                await TokenManager().getToken();
                                            pollsBloc.add(
                                              VotePoll(
                                                token: authToken!,
                                                pollId:
                                                    widget.polls.id.toString(),
                                                voteData: {
                                                  'option_id':
                                                      poll.pollOptions[i].id,
                                                },
                                              ),
                                            );
                                          }
                                        } else {
                                          showToast(
                                            context,
                                            'The poll is already closed',
                                            true,
                                          );
                                        }
                                      },
                                      optionText: poll.pollOptions[i].content,
                                      voteCount: poll.pollOptions[i].votes,
                                      totalVotes: poll.totalVotesCount,
                                    ),
                                  ),
                                ),
                                SizedBox(height: 14.v),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                            style: theme.textTheme.bodySmall,
                                          ),
                                        ),
                                      ],
                                    ),
                                    Text(
                                      "${poll.totalVotesCount} votes",
                                      style: theme.textTheme.bodySmall,
                                    ),
                                  ],
                                ),
                                SizedBox(height: 14.v),
                                if(widget.polls.isPaid) Row(
                                  children: [
                                    Text(
                                      'PAID',
                                      style: theme.textTheme.bodySmall!.copyWith(
                                        color: appTheme.purple900,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            );
                          }),
                        ],
                      ),
                    ),
                  ),
                  //SizedBox(height: 42.v),
                  // CustomElevatedButton(
                  //   height: 34.v,
                  //   width: 118.h,
                  //   text: "You have 10 votes",
                  //   buttonStyle: CustomButtonStyles.fillPrimaryContainer,
                  //   buttonTextStyle:
                  //       CustomTextStyles.bodySmallOnErrorContainer,
                  // ),
                  //SizedBox(height: 331.v),
                  //const Spacer(),
                  // MyBannerAdWidget(
                  //   adSize: AdSize.largeBanner,
                  // ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 37.h,
      leading: AppbarLeadingImage(
        onTap: () => Navigator.pop(context),
        imagePath: ImageConstant.imgArrowDownBlack900,
        margin: EdgeInsets.only(
          left: 13.h,
        ),
      ),
      centerTitle: true,
      title: const AppbarTitle(text: "Poll "),
      actions: [
        AppbarTrailingImage(
          imagePath: ImageConstant.appLogo,
          //margin: EdgeInsets.fromLTRB(13.h, 21.v, 13.h, 6.v),
        )
      ],
      styleType: Style.bgOutline_1,
    );
  }

  /// Displays a dialog with the [PollPreviewOneDialog] content.
  onTapFrame(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => const AlertDialog(
        content: PollPreviewOneDialog(),
        backgroundColor: Colors.transparent,
        contentPadding: EdgeInsets.zero,
        insetPadding: EdgeInsets.only(left: 0),
      ),
    );
  }
}
