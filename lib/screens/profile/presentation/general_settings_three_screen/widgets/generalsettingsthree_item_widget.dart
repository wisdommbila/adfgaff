import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class GeneralsettingsthreeItemWidget extends StatelessWidget {
  const GeneralsettingsthreeItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgRadiobutton,
          height: 24.adaptSize,
          width: 24.adaptSize,
          radius: BorderRadius.circular(
            12.h,
          ),
          margin: EdgeInsets.only(
            top: 9.v,
            bottom: 10.v,
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Public ",
                  style: theme.textTheme.bodyMedium,
                ),
                SizedBox(height: 10.v),
                Text(
                  "Anyone can tag you",
                  style: CustomTextStyles.bodyMediumBlack9000413,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
