import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';


class PollPreviewPaidOneDialog extends StatelessWidget {
  const PollPreviewPaidOneDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: _buildFrame(context));
  }

  /// Section Widget
  Widget _buildFrame(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(left: 12.h, right: 12.h, bottom: 252.v),
        padding: EdgeInsets.symmetric(horizontal: 21.h, vertical: 16.v),
        decoration: AppDecoration.fillOnErrorContainer,
        child: Column(children: [
          SizedBox(height: 22.v),
          Text("You are paying", style: CustomTextStyles.bodySmallGray900),
          SizedBox(height: 11.v),
          Text("NGN 4,700.00", style: CustomTextStyles.headlineSmallPrimary),
          SizedBox(height: 8.v),
          Text("Being payment for",
              style: CustomTextStyles.bodySmallErrorContainer_1),
          SizedBox(height: 9.v),
          CustomElevatedButton(
              height: 26.v,
              width: 74.h,
              text: "40 votes",
              buttonStyle: CustomButtonStyles.fillPrimaryTL5,
              buttonTextStyle: CustomTextStyles.bodyMediumPrimary),
          SizedBox(height: 38.v),
          CustomElevatedButton(
              height: 44.v,
              text: "Pay Now",
              buttonStyle: CustomButtonStyles.fillPrimaryTL10,
              buttonTextStyle: CustomTextStyles.bodyLargeOnErrorContainer_1),
          SizedBox(height: 16.v),
          CustomOutlinedButton(
              text: "Go back",
              onPressed: () {
                onTapGoBack(context);
              })
        ]));
  }

  /// Navigates to the pollPreviewThreeScreen when the action is triggered.
  onTapGoBack(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.pollPreviewThreeScreen);
  }
}
