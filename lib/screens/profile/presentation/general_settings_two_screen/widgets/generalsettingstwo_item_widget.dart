import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class GeneralsettingstwoItemWidget extends StatelessWidget {
  const GeneralsettingstwoItemWidget({super.key});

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
          margin: EdgeInsets.symmetric(vertical: 9.v),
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
                  "Your can see everyone’s post on 2geda",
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
