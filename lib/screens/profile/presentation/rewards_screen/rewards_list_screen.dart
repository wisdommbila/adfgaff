import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../core/utils/icons.dart';
import '../../../../widgets/custom_toast.dart';
import '../../../auth/token_manager.dart';
import '../../../home/widget/error_widget.dart';
import '../referral_one_screen/referral_one_screen.dart';

class RewardsListScreen extends StatefulWidget {
  const RewardsListScreen({super.key, required this.coin});
  final String coin;
  @override
  State<RewardsListScreen> createState() => _RewardsListScreenState();
}

class _RewardsListScreenState extends State<RewardsListScreen> {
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
              color: appTheme.black900,
            ),
          ),
          elevation: 0,
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
          ),
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: appTheme.whiteA700,
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: CustomImageView(
                //color: appTheme.whiteA700,
                imagePath: ImageConstant.appLogo,
                height: 40,
                width: 40,
              ),
            ),
          ],
        ),
        body: BlocConsumer<RewardsBloc, RewardState>(
          buildWhen: (prev, current){
            if(current is UserRewardsLoadedState && !isLoading){
              return true;
            }else if (current is RewardFailure && !isLoading){
              return true;
            } else if(current is RewardLoading && !isLoading){
              return true;
            }else {
              return false;
            }
          },
          listenWhen: (prev, current){
            if(current is RewardRequestCompletedState){
              return true;
            } else if (current is RewardFailure && isLoading){
              return true;
            }else {
              return false;
            }
          },
          listener: (context, state){
            if(state is RewardRequestCompletedState){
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
                      SizedBox(height: 10.v),
                      Column(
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
                    ],
                  ),
                ),
              );
            } else if (state is RewardFailure) {
              return CustomErrorWidget(
                title: state.message,
                //refresh: true,
                // onRefresh: () {
                //   getRewards();
                // },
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
