import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/profile/presentation/referral_one_screen/referral_one_screen.dart';

import '../../../../widgets/app_bar/appbar_title_image.dart';
import 'widgets/rewards_item_widget.dart';
import 'package:flutter/material.dart';

enum Coin {
  lord,
  ooni,
}

class RewardsScreen extends StatefulWidget {
  const RewardsScreen({super.key});

  @override
  State<RewardsScreen> createState() => _RewardsScreenState();
}

class _RewardsScreenState extends State<RewardsScreen> {
  Coin selected = Coin.lord;
  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: Colors.white,
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/2geda-purple.png'),
            )
          ],
        ),
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 21.v),
          child: Column(
            children: [
              Align(
                  alignment: Alignment.centerLeft,
                  child: Text("Before you continue,",
                      style: CustomTextStyles.titleLargeBlack90004)),
              SizedBox(height: 18.v),
              Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  "Select a default currency",
                  style: CustomTextStyles.bodyMedium14,
                ),
              ),
              SizedBox(height: 19.v),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  RewardsItemWidget(
                    isLordCoin: false,
                    selected: selected == Coin.ooni,
                    onSelected: () {
                      setState(() {
                        selected = Coin.ooni;
                      });
                    },
                  ),
                  RewardsItemWidget(
                    isLordCoin: true,
                    selected: selected == Coin.lord,
                    onSelected: () {
                      setState(() {
                        selected = Coin.lord;
                      });
                    },
                  ),
                ],
              ),
              SizedBox(height: 24.v),
              SizedBox(
                width: 351.h,
                child: Text(
                  "Note that the selected currency would be your default currency and can not be changed on any condition and will also be used to process your withdrawals.",
                  maxLines: 4,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              SizedBox(height: 98.v),
              CustomElevatedButton(
                height: 45.v,
                text: "Continue",
                margin: EdgeInsets.only(left: 42.h, right: 50.h),
                buttonStyle: CustomButtonStyles.fillPrimary,
                buttonTextStyle: CustomTextStyles.bodyMediumWhiteA70014_1,
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReferralOneScreen(
                        coin: selected == Coin.lord
                            ? ImageConstant.imgLordCoinFront
                            : ImageConstant.imgOoniCoinF1,
                      ),
                    ),
                  );
                },
              ),
              SizedBox(
                height: 5.v,
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        height: 75.v,
        centerTitle: true,
        title: AppbarTitleImage(imagePath: ImageConstant.imgFrame1367),
        styleType: Style.bgOutline);
  }

  /// Navigates to the referralOneScreen when the action is triggered.
  onTapContinue(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.referralOneScreen);
  }
}
