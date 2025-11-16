import 'package:api/api.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/icons.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/profile/presentation/rewards_screen/rewards_list_screen.dart';
import 'package:twogeda/screens/ticketPages/sellTicket/presentation/create_event.dart';

import 'package:flutter/material.dart';
import 'package:twogeda/widgets/custom_toast.dart';

class ReferralOneScreen extends StatefulWidget {
  const ReferralOneScreen({super.key, required this.coin});
  final String coin;
  @override
  State<ReferralOneScreen> createState() => _ReferralOneScreenState();
}

class _ReferralOneScreenState extends State<ReferralOneScreen> {
  @override
  void initState() {
    // TODO: implement initState
    getRewards();
    super.initState();
  }

  void getRewards() async {
    final rewardBloc = BlocProvider.of<RewardsBloc>(context);
    final token = await TokenManager().getToken();
    rewardBloc.add(
      GetUserRewardsEvent(token!),
    );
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
        backgroundColor: appTheme.gray10001,
        appBar: AppBar(
          centerTitle: true,
          title: Text(
            'Rewards',
            style: theme.textTheme.titleLarge!.copyWith(
              color: appTheme.whiteA700,
            ),
          ),
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            color: appTheme.whiteA700,
          ),
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: theme.primaryColor,
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomImageView(
                //color: appTheme.whiteA700,
                imagePath: IconsConstant.toGedaSmall,
                height: 40,
                width: 40,
              ),
            ),
          ],
        ),
        body: BlocConsumer<RewardsBloc, RewardState>(
          buildWhen: (prev, current) {
            if (current is UserRewardsLoadedState && !isLoading) {
              return true;
            } else if (current is RewardFailure && !isLoading) {
              return true;
            } else if (current is RewardLoading && !isLoading) {
              return true;
            } else {
              return false;
            }
          },
          listenWhen: (prev, current) {
            if (current is RewardRequestCompletedState) {
              return true;
            } else if (current is RewardFailure && isLoading) {
              return true;
            } else {
              return false;
            }
          },
          listener: (context, state) {
            if (state is RewardRequestCompletedState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, 'Reward claimed');
            } else if (state is RewardFailure) {
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message, true);
            }
          },
          builder: (context, state) {
            if (state is UserRewardsLoadedState) {
              return SizedBox(
                width: double.maxFinite,
                height: SizeUtils.height,
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        color: theme.primaryColor,
                        padding: const EdgeInsets.all(15),
                        child: Column(
                          children: [
                            const SizedBox(
                              height: 20,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Balance',
                                      style:
                                          theme.textTheme.titleMedium!.copyWith(
                                        color: appTheme.whiteA700,
                                        fontSize: 12,
                                      ),
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Row(
                                      children: [
                                        CustomImageView(
                                          imagePath: widget.coin,
                                          height: 30,
                                          width: 30,
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Text(
                                          '0.00',
                                          style: theme.textTheme.bodyLarge!
                                              .copyWith(
                                            fontSize: 32,
                                            color: appTheme.orange200,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () {},
                                  child: Text(
                                    'view balance',
                                    style: theme.textTheme.bodyMedium!.copyWith(
                                      color: appTheme.whiteA700,
                                      fontSize: 12,
                                      decoration: TextDecoration.underline,
                                      decorationColor: appTheme.whiteA700,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(
                              height: 30,
                            ),
                            CustomElevatedButton(
                              width: 200,
                              height: 40,
                              text: 'Request withdrawal',
                              buttonStyle: CustomButtonStyles.fillWhite,
                              buttonTextStyle:
                                  theme.textTheme.titleMedium!.copyWith(
                                color: theme.primaryColor,
                              ),
                            )
                          ],
                        ),
                      ),
                      SizedBox(height: 16.v),
                      Column(
                        children: [
                          Padding(
                            padding: const EdgeInsets.all(12),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  'Rewards',
                                  style: theme.textTheme.titleMedium!.copyWith(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                    color: appTheme.black900,
                                  ),
                                ),
                                GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (_) => RewardsListScreen(
                                            coin: widget.coin),
                                      ),
                                    );
                                  },
                                  child: Text(
                                    'view more',
                                    style: theme.textTheme.bodyMedium!.copyWith(
                                      color: theme.primaryColor,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          SingleChildScrollView(
                            child: Column(
                              children: List.generate(
                                state.rewards.data.length,
                                (i) => RewardWidget(
                                  reward: state.rewards.data[i],
                                  coin: widget.coin,
                                  onClaim: () async {
                                    setState(() {
                                      isLoading = true;
                                    });
                                    final rewardBloc =
                                        BlocProvider.of<RewardsBloc>(context);
                                    final token =
                                        await TokenManager().getToken();
                                    rewardBloc.add(
                                      ClaimRewardEvent(
                                        token: token!,
                                        data: {
                                          'acknowledge': state
                                              .rewards.data[i].acknowledge!
                                              .toUpperCase(),
                                        },
                                      ),
                                    );
                                  },
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            } else if (state is RewardFailure) {
              return CustomErrorWidget(
                title: state.message,
                refresh: true,
                onRefresh: () {
                  getRewards();
                },
              );
            } else {
              return Center(
                heightFactor: 50,
                widthFactor: 50,
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                ),
              );
            }
          },
        ),
      ),
    );
  }
}

class RewardWidget extends StatelessWidget {
  const RewardWidget({
    super.key,
    this.onClaim,
    required this.reward,
    required this.coin,
  });
  final VoidCallback? onClaim;
  final UserReward reward;
  final String coin;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      height: 120,
      padding: const EdgeInsets.all(10),
      margin: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: appTheme.whiteA700,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(5),
                      color: theme.colorScheme.onPrimary,
                    ),
                    child: Icon(
                      getRewardIcon(reward.acknowledge!.toLowerCase()),
                      color: appTheme.black900,
                    ),
                  ),
                  const SizedBox(
                    width: 15,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Row(
                        children: [
                          Text(
                            reward.acknowledge!.toSentenceCase(),
                            style: theme.textTheme.titleMedium!.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 14,
                              color: appTheme.black900,
                            ),
                          ),
                          const SizedBox(
                            width: 7,
                          ),
                          CustomImageView(
                            imagePath: coin,
                            height: 12,
                            width: 12,
                          ),
                          Text(
                            '+5',
                            style: theme.textTheme.titleMedium!.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 12,
                              color: appTheme.orange200,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      Text(
                        getRewardSubTitle(reward.acknowledge!.toLowerCase()),
                        style: theme.textTheme.titleMedium!.copyWith(
                          fontSize: 12,
                          color: appTheme.black900,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              CustomElevatedButton(
                onPressed: onClaim,
                width: 66,
                text: 'Claim',
                buttonStyle: CustomButtonStyles.fillPrimary,
                buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                  color: appTheme.whiteA700,
                ),
              ),
            ],
          ),
          const SizedBox(height: 40),
          Container(
            height: 6,
            width: double.infinity,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(30),
              color: theme.primaryColor,
            ),
          ),
        ],
      ),
    );
  }
}

IconData getRewardIcon(String type) {
  switch (type) {
    case 'login':
      return Icons.login;
    case 'signup':
      return Icons.login;
    case 'post':
      return Icons.post_add;
    case 'comment':
      return Icons.comment;
    case 'chat':
      return Icons.chat;
    case 'stick':
      return Icons.person_add;
    case 'likes':
      return Icons.thumb_up;
    case 'time':
      return Icons.alarm_rounded;
    case 'commerce':
      return Icons.storefront;
    case 'livestream':
      return Icons.live_tv_sharp;
    case 'ticket':
      return Icons.event;
    default:
      return Icons.music_note;
  }
}

String getRewardSubTitle(String type) {
  switch (type) {
    case 'login':
      return 'Daily login bonus';
    case 'signup':
      return 'Sign up bonus';
    case 'post':
      return 'Create a new post';
    case 'comment':
      return 'Comment on 20 posts on 2geda';
    case 'chat':
      return 'Message 10 people on 2geda';
    case 'stick':
      return 'Stick 25 people on 2geda';
    case 'likes':
      return 'Like 50 posts on 2geda';
    case 'time':
      return 'Spend 2 hours on 2geda';
    case 'commerce':
      return 'Upload a product';
    case 'livestream':
      return 'Start a livestream';
    case 'ticket':
      return 'Buy an event ticket';
    default:
      return 'Stream 5 songs';
  }
}
