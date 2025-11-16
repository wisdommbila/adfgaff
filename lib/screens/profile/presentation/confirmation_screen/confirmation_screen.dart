import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: 251.h,
          padding: EdgeInsets.symmetric(
            horizontal: 50.h,
            vertical: 15.v,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgCheckMarkButtonJoypixels,
                height: 84.adaptSize,
                width: 84.adaptSize,
              ),
              SizedBox(height: 2.v),
              SizedBox(
                width: 149.h,
                child: Text(
                  "Profile Updated\n successfully",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: CustomTextStyles.titleLargeOnError,
                ),
              ),
              SizedBox(height: 35.v),
              Text(
                "continue",
                style: CustomTextStyles.bodyMediumPurple900.copyWith(
                  decoration: TextDecoration.underline,
                ),
              ),
              SizedBox(height: 9.v),
            ],
          ),
        ),
      ),
    );
  }
}
