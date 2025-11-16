import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/profile/presentation/account_deletion_screen/account_deletion_screen.dart';
import 'package:twogeda/screens/profile/presentation/edit_profile_info_screen/edit_profile_info_screen.dart';
import 'package:twogeda/screens/profile/presentation/privacy_and_security_screen/privacy_and_security_screen.dart';

import '../../../../widgets/app_bar/appbar_title.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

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
              _buildFrame(context),
              SizedBox(height: 22.v),
              _buildFrame2(context),
              SizedBox(height: 21.v),
              _buildFrame5(context),
              SizedBox(height: 5.v),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
        color: theme.primaryColor,
      ),
      centerTitle: true,
      title: const AppbarTitle(text: "Settings"),
      actions: [
        CustomImageView(
          imagePath: ImageConstant.appLogo,
          margin: EdgeInsets.only(right: 5.h),
        ),
      ],
    );
  }

  Widget _buildFrame(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const EditProfileInfoScreen(),
          ),
        );
      },
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgIconamoonProfileFill,
            height: 24.adaptSize,
            width: 24.adaptSize,
            margin: EdgeInsets.only(
              top: 13.v,
              bottom: 16.v,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 14.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Edit profile information",
                    style: theme.textTheme.bodyMedium,
                  ),
                  SizedBox(height: 3.v),
                  SizedBox(
                    width: 310.h,
                    child: Text(
                      "Personalize your online identity with a unique profile identity on 2geda",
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
      ),
    );
  }

  Widget _buildFrame2(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) {
            return const PrivacyAndSecurityScreen();
          }),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(right: 5.h),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgDashiconsPrivacy,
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
                      "Privacy and Security",
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 3.v),
                    SizedBox(
                      width: 307.h,
                      child: Text(
                        "Control visibility, strengthen security, and safeguard personal data effectively",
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
        ),
      ),
    );
  }

  Widget _buildFrame5(BuildContext context) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) {
              return const AccountDeletionScreen();
            },
          ),
        );
      },
      child: Padding(
        padding: EdgeInsets.only(right: 26.h),
        child: Row(
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgMdiAccountCancel,
              height: 24.adaptSize,
              width: 24.adaptSize,
              margin: EdgeInsets.symmetric(
                vertical: 7.v,
              ),
            ),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 14.h,
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Account Deletion",
                      style: theme.textTheme.bodyMedium,
                    ),
                    SizedBox(height: 6.v),
                    Padding(
                      padding: EdgeInsets.only(
                        left: 2.h,
                      ),
                      child: Text(
                        "Choose account deletion options, as needed",
                        style: CustomTextStyles.bodyMediumBlack9000413,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
