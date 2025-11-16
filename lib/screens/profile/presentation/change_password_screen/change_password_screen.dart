import 'package:flutter/material.dart';

import '../../../../core/utils/image_constant.dart';
import '../../../../core/utils/size_utils.dart';
import '../../../../theme/custom_text_style.dart';
import '../../../../theme/theme_helper.dart';
import '../../../../widgets/app_bar/app_bar_leading_image.dart';
import '../../../../widgets/app_bar/appbar_subtitle.dart';
import '../../../../widgets/app_bar/custom_app_bar.dart';
import '../../../../widgets/custom_elevated_button.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../../widgets/custom_text_form_field.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});

  TextEditingController passwordController = TextEditingController();

  TextEditingController newPasswordController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: SizedBox(
          width: SizeUtils.width,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: SizedBox(
              height: MediaQuery.of(context).size.height,
              child: Form(
                key: _formKey,
                child: SizedBox(
                  width: double.maxFinite,
                  child: Column(
                    children: [
                      _buildTwenty(context),
                      Expanded(
                        child: Container(
                          padding: EdgeInsets.all(20.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 6.h),
                                child: Text(
                                  "Input current password",
                                  style: CustomTextStyles.titleSmallBlack90004,
                                ),
                              ),
                              SizedBox(height: 9.v),
                              _buildPassword(context),
                              SizedBox(height: 26.v),
                              Padding(
                                padding: EdgeInsets.only(left: 9.h),
                                child: Text(
                                  "New Password",
                                  style: CustomTextStyles.titleSmallBlack90004,
                                ),
                              ),
                              SizedBox(height: 10.v),
                              _buildNewpassword(context),
                              SizedBox(height: 13.v),
                              _buildConfirmpassword(context),
                              SizedBox(height: 12.v),
                              Container(
                                width: 284.h,
                                margin: EdgeInsets.only(
                                  left: 6.h,
                                  right: 44.h,
                                ),
                                child: Text(
                                  "Password must contain Capital and small letters, number or symbols.",
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: CustomTextStyles.bodyMediumGray90002,
                                ),
                              ),
                              const Spacer(),
                              SizedBox(height: 32.v),
                              _buildChangePassword1(context),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildTwenty(BuildContext context) {
    return SizedBox(
      height: 74.v,
      width: double.maxFinite,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              height: 74.v,
              width: double.maxFinite,
              decoration: BoxDecoration(
                color: appTheme.whiteA700,
                boxShadow: [
                  BoxShadow(
                    color: appTheme.black90004.withOpacity(0.05),
                    spreadRadius: 2.h,
                    blurRadius: 2.h,
                    offset: const Offset(
                      0,
                      4,
                    ),
                  ),
                ],
              ),
            ),
          ),
          CustomAppBar(
            height: 41.v,
            leadingWidth: 43.h,
            leading: AppbarLeadingImage(
              imagePath: ImageConstant.imgBack,
              margin: EdgeInsets.only(
                left: 18.h,
                top: 13.v,
                bottom: 1.v,
              ),
            ),
            centerTitle: true,
            title: AppbarSubtitle(
              text: "Change Password",
              margin: EdgeInsets.only(top: 20.v),
            ),
            actions: [
              Container(
                height: 40.v,
                width: 39.h,
                margin: EdgeInsets.only(
                  left: 27.h,
                  right: 27.h,
                  bottom: 1.v,
                ),
                decoration: BoxDecoration(
                  image: DecorationImage(
                    image: AssetImage(
                      ImageConstant.img2geda11,
                    ),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildPassword(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 6.h,
        right: 1.h,
      ),
      child: CustomTextFormField(
        controller: passwordController,
        hintText: "Current Password",
        hintStyle: CustomTextStyles.bodyMediumBlack90004Light,
        textInputType: TextInputType.visiblePassword,
        suffix: Container(
          margin: EdgeInsets.fromLTRB(30.h, 16.v, 15.h, 13.v),
          child: CustomImageView(
            imagePath: ImageConstant.imgRemoveredeye,
            height: 24.v,
          ),
        ),
        suffixConstraints: BoxConstraints(
          maxHeight: 53.v,
        ),
        obscureText: true,
        contentPadding: EdgeInsets.only(
          left: 14.h,
          top: 18.v,
          bottom: 18.v,
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildNewpassword(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 4.h,
        right: 3.h,
      ),
      child: CustomTextFormField(
        controller: newPasswordController,
        hintText: "New Password",
        hintStyle: CustomTextStyles.bodyMediumBlack90004Light,
        textInputType: TextInputType.visiblePassword,
        suffix: Container(
          margin: EdgeInsets.fromLTRB(30.h, 16.v, 18.h, 13.v),
          child: CustomImageView(
            imagePath: ImageConstant.imgRemoveredeye,
            height: 24.v,
          ),
        ),
        suffixConstraints: BoxConstraints(
          maxHeight: 53.v,
        ),
        obscureText: true,
        contentPadding: EdgeInsets.only(
          left: 14.h,
          top: 18.v,
          bottom: 18.v,
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildConfirmpassword(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(
        left: 4.h,
        right: 3.h,
      ),
      child: CustomTextFormField(
        controller: confirmPasswordController,
        hintText: "Confirm Password",
        hintStyle: CustomTextStyles.bodyMediumBlack90004Light,
        textInputAction: TextInputAction.done,
        textInputType: TextInputType.visiblePassword,
        suffix: Container(
          margin: EdgeInsets.fromLTRB(30.h, 16.v, 18.h, 13.v),
          child: CustomImageView(
            imagePath: ImageConstant.imgRemoveredeye,
            height: 24.v,
          ),
        ),
        suffixConstraints: BoxConstraints(
          maxHeight: 53.v,
        ),
        obscureText: true,
        contentPadding: EdgeInsets.only(
          left: 14.h,
          top: 18.v,
          bottom: 18.v,
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildChangePassword(BuildContext context) {
    return CustomElevatedButton(
      width: 335.h,
      text: "Change Password",
      alignment: Alignment.center,
    );
  }

  /// Section Widget
  Widget _buildChangePassword1(BuildContext context) {
    return SizedBox(
      height: 53.v,
      width: 335.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: Padding(
              padding: EdgeInsets.only(top: 11.v),
              child: Text(
                "Verify",
                style: theme.textTheme.bodyLarge,
              ),
            ),
          ),
          _buildChangePassword(context),
        ],
      ),
    );
  }
}
