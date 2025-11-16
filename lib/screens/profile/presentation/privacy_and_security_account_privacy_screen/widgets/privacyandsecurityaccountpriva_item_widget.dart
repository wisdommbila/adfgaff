import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class PrivacyandsecurityaccountprivaItemWidget extends StatelessWidget {
  const PrivacyandsecurityaccountprivaItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgRadiobutton,
          height: 24.adaptSize,
          width: 24.adaptSize,
          radius: BorderRadius.circular(
            12.h,
          ),
          margin: EdgeInsets.only(
            top: 17.v,
            bottom: 16.v,
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(left: 15.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Public Profile",
                  style: theme.textTheme.bodyMedium,
                ),
                SizedBox(height: 8.v),
                SizedBox(
                  width: 286.h,
                  child: Text(
                    "Your profile is visible to everyone. Ideal for users who want to connect with a broad audience",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: CustomTextStyles.bodyMediumBlack9000413,
                  ),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
