import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class SucessfulScreen extends StatelessWidget {
  const SucessfulScreen({super.key});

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
                SizedBox(height: 2.v),
                Text(
                  "Request sent",
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 4.v),
                Container(
                  width: 187.h,
                  margin: EdgeInsets.only(
                    left: 31.h,
                    right: 30.h,
                  ),
                  child: Text(
                    "Profile Verification takes\nup to a weeks or more at times.",
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                    textAlign: TextAlign.center,
                    style: CustomTextStyles.bodyLargeBlack90004,
                  ),
                ),
                SizedBox(height: 55.v),
                CustomElevatedButton(
                  height: 58.v,
                  text: "Done",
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
