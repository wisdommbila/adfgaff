import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/custom_icon_button.dart';
import '../../../../widgets/custom_text_form_field.dart';

class SideMenuScreen extends StatelessWidget {
  SideMenuScreen({super.key});

  TextEditingController accountSettingsController = TextEditingController();

  TextEditingController manageBusinessesController = TextEditingController();

  TextEditingController savedPostsController = TextEditingController();

  TextEditingController eightyThreeController = TextEditingController();

  TextEditingController manageAdvertsController = TextEditingController();

  TextEditingController earnrewardsController = TextEditingController();

  TextEditingController phoneController = TextEditingController();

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
                child: Container(
                  width: 299.h,
                  padding: EdgeInsets.symmetric(
                    horizontal: 22.h,
                    vertical: 39.v,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(height: 9.v),
                      _buildClock(context),
                      SizedBox(height: 37.v),
                      _buildAccountSettings(context),
                      SizedBox(height: 14.v),
                      _buildManageBusinesses(context),
                      SizedBox(height: 13.v),
                      _buildSavedPosts(context),
                      SizedBox(height: 14.v),
                      _buildEightyThree(context),
                      SizedBox(height: 14.v),
                      _buildManageAdverts(context),
                      SizedBox(height: 13.v),
                      _buildEarnrewards(context),
                      SizedBox(height: 14.v),
                      _buildPhone(context),
                      const Spacer(),
                      Padding(
                        padding: EdgeInsets.only(left: 3.h),
                        child: Text(
                          "Sign in another account",
                          style: CustomTextStyles.bodyMediumBlack90004_1,
                        ),
                      ),
                      SizedBox(height: 13.v),
                      Padding(
                        padding: EdgeInsets.only(left: 1.h),
                        child: CustomIconButton(
                          height: 56.adaptSize,
                          width: 56.adaptSize,
                          padding: EdgeInsets.all(12.h),
                          decoration: IconButtonStyleHelper.fillBlueGrayTL28,
                          child: CustomImageView(
                            imagePath: ImageConstant.imgLock,
                          ),
                        ),
                      ),
                      SizedBox(height: 5.v),
                      Padding(
                        padding: EdgeInsets.only(left: 6.h),
                        child: Text(
                          "Faith Awo...",
                          style: theme.textTheme.bodySmall,
                        ),
                      ),
                      SizedBox(height: 70.v),
                      Padding(
                        padding: EdgeInsets.only(left: 8.h),
                        child: Row(
                          children: [
                            CustomImageView(
                              imagePath:
                                  ImageConstant.imgSettingsDeepOrangeA700,
                              height: 32.adaptSize,
                              width: 32.adaptSize,
                            ),
                            Padding(
                              padding: EdgeInsets.only(
                                left: 10.h,
                                top: 7.v,
                                bottom: 6.v,
                              ),
                              child: Text(
                                "Logout",
                                style:
                                    CustomTextStyles.bodyMediumDeeporangeA700,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 6.v),
                      Opacity(
                        opacity: 0.5,
                        child: Divider(
                          color: appTheme.black90004.withOpacity(0.21),
                          indent: 3.h,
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
  Widget _buildClock(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          SizedBox(
            height: 50.v,
            width: 56.h,
            child: Stack(
              alignment: Alignment.centerLeft,
              children: [
                Align(
                  alignment: Alignment.bottomRight,
                  child: Container(
                    height: 19.v,
                    width: 33.h,
                    margin: EdgeInsets.only(bottom: 3.v),
                    child: Stack(
                      alignment: Alignment.bottomLeft,
                      children: [
                        CustomImageView(
                          imagePath: ImageConstant.imgClock,
                          height: 19.v,
                          alignment: Alignment.center,
                        ),
                        Align(
                          alignment: Alignment.bottomLeft,
                          child: Padding(
                            padding: EdgeInsets.only(
                              left: 8.h,
                              right: 13.h,
                              bottom: 1.v,
                            ),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                CustomImageView(
                                  imagePath: ImageConstant.imgVector,
                                  height: 4.v,
                                  alignment: Alignment.centerRight,
                                ),
                                CustomImageView(
                                  imagePath: ImageConstant.imgMappin,
                                  height: 5.adaptSize,
                                  width: 5.adaptSize,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: 27.adaptSize,
                    margin: EdgeInsets.only(left: 11.h),
                    padding: EdgeInsets.symmetric(
                      horizontal: 3.h,
                      vertical: 9.v,
                    ),
                    decoration: AppDecoration.fillPrimary.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder13,
                    ),
                    child: Text(
                      "2GEDA",
                      style: CustomTextStyles.robotoWhiteA700Black,
                    ),
                  ),
                ),
                Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    margin: EdgeInsets.only(right: 6.h),
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.h,
                      vertical: 1.v,
                    ),
                    decoration: AppDecoration.outlinePrimary.copyWith(
                      borderRadius: BorderRadiusStyle.circleBorder25,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomImageView(
                                imagePath: ImageConstant.imgHeart,
                                height: 4.adaptSize,
                                width: 4.adaptSize,
                                margin: EdgeInsets.only(top: 2.v),
                              ),
                              CustomImageView(
                                imagePath: ImageConstant.imgStorefront,
                                height: 5.adaptSize,
                                width: 5.adaptSize,
                                margin: EdgeInsets.only(
                                  left: 3.h,
                                  bottom: 2.v,
                                ),
                              ),
                              CustomImageView(
                                imagePath: ImageConstant.imgHandbag,
                                height: 5.adaptSize,
                                width: 5.adaptSize,
                                margin: EdgeInsets.only(
                                  left: 3.h,
                                  top: 2.v,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Align(
                          alignment: Alignment.center,
                          child: Container(
                            width: 35.h,
                            margin: EdgeInsets.symmetric(horizontal: 3.h),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                CustomImageView(
                                  imagePath: ImageConstant.imgVector,
                                  height: 4.v,
                                  margin: EdgeInsets.only(bottom: 1.v),
                                ),
                                CustomImageView(
                                  imagePath: ImageConstant.imgSmileywink,
                                  height: 5.adaptSize,
                                  width: 5.adaptSize,
                                ),
                              ],
                            ),
                          ),
                        ),
                        SizedBox(height: 2.v),
                        Container(
                          width: 41.h,
                          margin: EdgeInsets.only(left: 1.h),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              CustomImageView(
                                imagePath: ImageConstant.imgNavigationarrow,
                                height: 3.adaptSize,
                                width: 3.adaptSize,
                              ),
                              CustomImageView(
                                imagePath: ImageConstant.imgSuitcase,
                                height: 5.adaptSize,
                                width: 5.adaptSize,
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 2.v),
                        SizedBox(
                          width: 41.h,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Expanded(
                                child: CustomImageView(
                                  imagePath: ImageConstant.imgSuitcase,
                                  height: 5.adaptSize,
                                  width: 5.adaptSize,
                                  margin: EdgeInsets.only(right: 15.h),
                                ),
                              ),
                              Expanded(
                                child: CustomImageView(
                                  imagePath: ImageConstant.imgChatcircledots,
                                  height: 5.adaptSize,
                                  width: 5.adaptSize,
                                  margin: EdgeInsets.only(left: 15.h),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 2.v),
                        CustomImageView(
                          imagePath: ImageConstant.imgVectorPrimary,
                          height: 3.v,
                          margin: EdgeInsets.only(left: 3.h),
                        ),
                        SizedBox(height: 2.v),
                        CustomImageView(
                          imagePath: ImageConstant.imgImagesquare,
                          height: 5.adaptSize,
                          width: 5.adaptSize,
                          margin: EdgeInsets.only(left: 8.h),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
          CustomImageView(
            imagePath: ImageConstant.imgClose,
            height: 32.adaptSize,
            width: 32.adaptSize,
            margin: EdgeInsets.only(
              top: 8.v,
              bottom: 9.v,
            ),
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildAccountSettings(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: CustomTextFormField(
        controller: accountSettingsController,
        hintText: "Account Settings",
        borderDecoration: TextFormFieldStyleHelper.underLineBlack1,
      ),
    );
  }

  /// Section Widget
  Widget _buildManageBusinesses(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: CustomTextFormField(
        controller: manageBusinessesController,
        hintText: "Manage Businesses",
        borderDecoration: TextFormFieldStyleHelper.underLineBlack1,
      ),
    );
  }

  /// Section Widget
  Widget _buildSavedPosts(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: CustomTextFormField(
        controller: savedPostsController,
        hintText: "Saved Posts",
        borderDecoration: TextFormFieldStyleHelper.underLineBlack1,
      ),
    );
  }

  /// Section Widget
  Widget _buildEightyThree(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: CustomTextFormField(
        controller: eightyThreeController,
        hintText: "Request Verification",
        borderDecoration: TextFormFieldStyleHelper.underLineBlack1,
      ),
    );
  }

  /// Section Widget
  Widget _buildManageAdverts(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: CustomTextFormField(
        controller: manageAdvertsController,
        hintText: "Manage Adverts",
        borderDecoration: TextFormFieldStyleHelper.underLineBlack1,
      ),
    );
  }

  /// Section Widget
  Widget _buildEarnrewards(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: CustomTextFormField(
        controller: earnrewardsController,
        hintText: "Earn rewards",
        borderDecoration: TextFormFieldStyleHelper.underLineBlack1,
      ),
    );
  }

  /// Section Widget
  Widget _buildPhone(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(left: 3.h),
      child: CustomTextFormField(
        controller: phoneController,
        hintText: "Phone IMEI/ Gadget serial no",
        textInputAction: TextInputAction.done,
        textInputType: TextInputType.phone,
        borderDecoration: TextFormFieldStyleHelper.underLineBlack1,
      ),
    );
  }
}
