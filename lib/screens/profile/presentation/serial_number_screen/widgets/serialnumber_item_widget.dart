import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class SerialnumberItemWidget extends StatelessWidget {
  const SerialnumberItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(9.h),
      decoration: AppDecoration.outlineOnPrimary2.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 315.h,
            margin: EdgeInsets.symmetric(horizontal: 1.h),
            padding: EdgeInsets.symmetric(
              horizontal: 8.h,
              vertical: 13.v,
            ),
            decoration: AppDecoration.outlineOnPrimary2.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder5,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 2.v),
                Text(
                  "My laptop",
                  style: CustomTextStyles.bodyMediumGray900,
                ),
                SizedBox(height: 3.v),
                Text(
                  "#34567345679864432345569097",
                  style: CustomTextStyles.bodySmallOnPrimaryContainer,
                ),
              ],
            ),
          ),
          SizedBox(height: 13.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildDelete(context),
              _buildEdit(context),
            ],
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildDelete(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        height: 36.v,
        text: "Delete",
        margin: EdgeInsets.only(right: 5.h),
        buttonStyle: CustomButtonStyles.fillRedA,
        buttonTextStyle: CustomTextStyles.bodyMediumWhiteA70014,
      ),
    );
  }

  /// Section Widget
  Widget _buildEdit(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        height: 36.v,
        text: "Edit",
        margin: EdgeInsets.only(left: 5.h),
        buttonStyle: CustomButtonStyles.fillPurpleTL10,
        buttonTextStyle: CustomTextStyles.bodyMediumWhiteA70014,
      ),
    );
  }
}
