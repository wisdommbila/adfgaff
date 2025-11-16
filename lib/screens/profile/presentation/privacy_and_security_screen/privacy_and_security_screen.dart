import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/profile/presentation/privacy_and_security_password_screen/privacy_and_security_password_screen.dart';

import '../../../../widgets/app_bar/appbar_title.dart';

class PrivacyAndSecurityScreen extends StatelessWidget {
  const PrivacyAndSecurityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 14.v),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // _buildFrame(context),
              // SizedBox(height: 22.v),
              _buildFrame1(context),
              SizedBox(height: 5.v)
            ],
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
        color: theme.primaryColor,
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "Account Privacy",
      ),
      actions: [
        CustomImageView(
          imagePath: ImageConstant.appLogo,
          margin: EdgeInsets.only(
            right: 5.h,
          ),
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildFrame(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTapFrame(context);
      },
      child: Padding(
        padding: EdgeInsets.only(right: 19.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgIcBaselinePrivacyTip,
              height: 24.adaptSize,
              width: 24.adaptSize,
              margin: EdgeInsets.only(top: 13.v, bottom: 16.v),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Account Privacy",
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 3.v),
                    SizedBox(
                      width: 293.h,
                      child: Text(
                        "Tailor who can see your profile - public, private, or friends-only",
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: CustomTextStyles.bodyMediumBlack9000413,
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildFrame1(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return const PrivacyAndSecurityPasswordScreen();
            },
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(right: 9.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgDashiconsPrivacy,
              height: 24.adaptSize,
              width: 24.adaptSize,
              margin: EdgeInsets.only(top: 21.v, bottom: 24.v),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(left: 14.h),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Password and Security",
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 3.v),
                    SizedBox(
                      width: 303.h,
                      child: Text(
                        "Strengthen account protection, update your password, and enable two-factor authentication for added security.",
                        maxLines: 3,
                        overflow: TextOverflow.ellipsis,
                        style: CustomTextStyles.bodyMediumBlack9000413,
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Navigates to the privacyAndSecurityAccountPrivacyScreen when the action is triggered.
  onTapFrame(BuildContext context) {
    // Navigator.pushNamed(
    //     context, AppRoutes.privacyAndSecurityAccountPrivacyScreen);
  }

  /// Navigates to the privacyAndSecurityPasswordOneScreen when the action is triggered.
  onTapFrame1(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.privacyAndSecurityPasswordOneScreen);
  }
}
