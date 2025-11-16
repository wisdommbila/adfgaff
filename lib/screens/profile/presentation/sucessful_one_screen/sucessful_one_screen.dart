import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class SucessfulOneScreen extends StatelessWidget {
  const SucessfulOneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: 320.h,
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: 34.h,
              vertical: 39.v,
            ),
            decoration: AppDecoration.fillWhiteA.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder10,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                SizedBox(height: 20.v),
                CustomImageView(
                  imagePath: ImageConstant.imgCheckMarkButtonJoypixels,
                  height: 62.adaptSize,
                  width: 62.adaptSize,
                ),
                Text(
                  "Account deleted",
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 6.v),
                SizedBox(
                  width: 171.h,
                  child: Text(
                    "Your account has been deleted",
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: CustomTextStyles.bodyLargeBlack90004,
                  ),
                ),
                SizedBox(height: 75.v),
                CustomElevatedButton(
                  height: 58.v,
                  text: "Close",
                  buttonTextStyle: theme.textTheme.bodyLarge!,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
