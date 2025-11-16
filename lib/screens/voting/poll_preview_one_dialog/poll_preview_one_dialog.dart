import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';


class PollPreviewOneDialog extends StatelessWidget {
  const PollPreviewOneDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: _buildCastVote(context));
  }

  /// Section Widget
  Widget _buildCastVote(BuildContext context) {
    return Container(
        margin: EdgeInsets.only(left: 12.h, right: 12.h, bottom: 321.v),
        padding: EdgeInsets.symmetric(horizontal: 23.h, vertical: 20.v),
        decoration: AppDecoration.fillOnErrorContainer
            .copyWith(borderRadius: BorderRadiusStyle.roundedBorder12),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          Text("How many votes do you want to cast for this selection?",
              style: theme.textTheme.bodySmall),
          SizedBox(height: 15.v),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 8.h, vertical: 9.v),
            decoration: AppDecoration.outlineBlueGray
                .copyWith(borderRadius: BorderRadiusStyle.roundedBorder4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Padding(
                    padding: EdgeInsets.only(left: 3.h, top: 4.v, bottom: 5.v),
                    child: Text("Enter amount",
                        style: CustomTextStyles.bodySmallErrorContainer_1)),
                CustomElevatedButton(
                  height: 24.v,
                  width: 55.h,
                  text: "All",
                  buttonStyle: CustomButtonStyles.fillBlueGrayTL5,
                  buttonTextStyle: theme.textTheme.bodySmall!,
                ),
              ],
            ),
          ),
          SizedBox(height: 16.v),
          CustomElevatedButton(
              height: 40.v,
              text: "Vote",
              margin: EdgeInsets.symmetric(horizontal: 19.h),
              buttonStyle: CustomButtonStyles.fillPrimaryTL10,
              buttonTextStyle: CustomTextStyles.bodyMediumOnErrorContainer_1,
              onPressed: () {
                //onTapVote(context);
              })
        ]));
  }

  /// Navigates to the pollPreviewTwoScreen when the action is triggered.
  // onTapVote(BuildContext context) {
  //   Navigator.pushNamed(context, AppRoutes.pollPreviewTwoScreen);
  // }
}
