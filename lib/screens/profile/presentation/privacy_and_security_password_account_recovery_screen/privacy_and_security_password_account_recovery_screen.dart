import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/custom_text_form_field.dart';

class PrivacyAndSecurityPasswordAccountRecoveryScreen extends StatelessWidget {
  PrivacyAndSecurityPasswordAccountRecoveryScreen({super.key});

  TextEditingController emailController = TextEditingController();

  TextEditingController phoneNumberController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: SizeUtils.width,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              bottom: MediaQuery.of(context).viewInsets.bottom,
            ),
            child: Form(
              key: _formKey,
              child: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(
                  horizontal: 11.h,
                  vertical: 13.v,
                ),
                child: Column(
                  children: [
                    CustomTextFormField(
                      controller: emailController,
                      hintText: "Backup email address",
                      hintStyle: CustomTextStyles.bodySmallBlack90004Light12,
                      textInputType: TextInputType.emailAddress,
                      borderDecoration:
                          TextFormFieldStyleHelper.outlineGrayFTL84,
                      filled: true,
                      fillColor: appTheme.gray4000c,
                    ),
                    SizedBox(height: 19.v),
                    _buildFrame(context),
                    SizedBox(height: 20.v),
                    CustomTextFormField(
                      controller: phoneNumberController,
                      hintText: "Recovery phone number",
                      hintStyle: CustomTextStyles.bodySmallBlack90004Light12,
                      textInputAction: TextInputAction.done,
                      textInputType: TextInputType.phone,
                      borderDecoration:
                          TextFormFieldStyleHelper.outlineGrayFTL84,
                      filled: true,
                      fillColor: appTheme.gray4000c,
                    ),
                    SizedBox(height: 98.v),
                    CustomElevatedButton(
                      text: "Save",
                      margin: EdgeInsets.symmetric(horizontal: 9.h),
                    ),
                    SizedBox(height: 5.v),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 37.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgArrowDownBlack9000426x25,
        margin: EdgeInsets.only(
          left: 12.h,
          top: 30.v,
          bottom: 17.v,
        ),
      ),
      centerTitle: true,
      title: AppbarSubtitle(
        text: "Account recovery",
      ),
      actions: [
        Container(
          height: 40.v,
          width: 44.149994.h,
          margin: EdgeInsets.fromLTRB(7.h, 23.v, 7.h, 11.v),
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgClock,
                height: 15.v,
                alignment: Alignment.center,
                margin: EdgeInsets.only(
                  left: 18.h,
                  top: 21.v,
                  bottom: 3.v,
                ),
              ),
              CustomImageView(
                imagePath: ImageConstant.imgVector,
                height: 3.v,
                alignment: Alignment.centerRight,
                margin: EdgeInsets.fromLTRB(30.h, 27.v, 9.h, 9.v),
              ),
              CustomImageView(
                imagePath: ImageConstant.imgMappin,
                height: 4.adaptSize,
                width: 4.adaptSize,
                alignment: Alignment.centerLeft,
                margin: EdgeInsets.fromLTRB(24.h, 31.v, 15.h, 4.v),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 22.adaptSize,
                  margin: EdgeInsets.fromLTRB(8.h, 8.v, 13.h, 9.v),
                  decoration: AppDecoration.fillPrimary.copyWith(
                    borderRadius: BorderRadiusStyle.roundedBorder10,
                  ),
                  child: Text(
                    "2GEDA",
                    style: CustomTextStyles.robotoWhiteA700,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  margin: EdgeInsets.only(right: 4.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 3.h,
                    vertical: 2.v,
                  ),
                  decoration: AppDecoration.outlinePrimary.copyWith(
                    borderRadius: BorderRadiusStyle.circleBorder21,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgStorefront,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 14.h,
                          right: 15.h,
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgHandbag,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 21.h,
                          right: 8.h,
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgHeart,
                        height: 3.adaptSize,
                        width: 3.adaptSize,
                        margin: EdgeInsets.only(
                          left: 8.h,
                          right: 22.h,
                        ),
                      ),
                      SizedBox(height: 1.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgVector,
                        height: 3.v,
                        margin: EdgeInsets.only(
                          left: 3.h,
                          right: 26.h,
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgSmileywink,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 26.h,
                          right: 3.h,
                        ),
                      ),
                      SizedBox(height: 1.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgSuitcase,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(left: 29.h),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgNavigationarrow,
                        height: 3.adaptSize,
                        width: 3.adaptSize,
                        margin: EdgeInsets.only(
                          left: 1.h,
                          right: 29.h,
                        ),
                      ),
                      SizedBox(height: 2.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgSuitcase,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(right: 29.h),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgChatcircledots,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(left: 29.h),
                      ),
                      SizedBox(height: 2.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgVectorPrimary,
                        height: 3.adaptSize,
                        width: 3.adaptSize,
                        margin: EdgeInsets.only(
                          left: 2.h,
                          right: 28.h,
                        ),
                      ),
                      SizedBox(height: 2.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgImagesquare,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 7.h,
                          right: 22.h,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
      styleType: Style.bgShadow,
    );
  }

  /// Section Widget
  Widget _buildFrame(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 7.v,
            bottom: 5.v,
          ),
          child: SizedBox(
            width: 154.h,
            child: Divider(
              color: appTheme.gray10001,
            ),
          ),
        ),
        Text(
          "Or",
          style: CustomTextStyles.bodySmall12,
        ),
        Padding(
          padding: EdgeInsets.only(
            top: 7.v,
            bottom: 5.v,
          ),
          child: SizedBox(
            width: 154.h,
            child: Divider(
              color: appTheme.gray10001,
            ),
          ),
        ),
      ],
    );
  }
}
