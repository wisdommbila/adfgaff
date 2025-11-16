import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/custom_checkbox_button.dart';

// ignore_for_file: must_be_immutable
class ChatsScreen extends StatelessWidget {
  ChatsScreen({super.key});

  bool pushnotifications = false;

  String messageStorageSettingsLet = "";

  List<String> radioList = [
    "lbl_30_days",
    "lbl_6_months",
    "lbl_1_year",
    "lbl_indefinitely"
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(vertical: 13.v),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildPushnotifications(context),
                      SizedBox(height: 12.v),
                      Padding(
                          padding: EdgeInsets.only(left: 18.h),
                          child: Text("Message storage",
                              style: theme.textTheme.bodyMedium)),
                      SizedBox(height: 8.v),
                      Container(
                          width: 323.h,
                          margin: EdgeInsets.only(left: 18.h, right: 33.h),
                          child: Text(
                              "Message storage settings let you decide how long your chat history is retained for convenience.",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              style: CustomTextStyles.bodyMediumBlack9000413)),
                      SizedBox(height: 24.v),
                      _buildMessageStorageSettingsLet(context),
                      SizedBox(height: 22.v),
                      Divider(color: appTheme.gray10001),
                      SizedBox(height: 19.v),
                      _buildFrame(context),
                      SizedBox(height: 5.v)
                    ]))));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 37.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgArrowDownBlack9000426x25,
            margin: EdgeInsets.only(left: 12.h, top: 30.v, bottom: 17.v)),
        centerTitle: true,
        title: AppbarSubtitle(text: "Chat"),
        actions: [
          Container(
              height: 40.v,
              width: 44.149994.h,
              margin: EdgeInsets.fromLTRB(9.h, 24.v, 9.h, 9.v),
              child: Stack(alignment: Alignment.centerRight, children: [
                CustomImageView(
                    imagePath: ImageConstant.imgClock,
                    height: 15.v,
                    alignment: Alignment.center,
                    margin:
                        EdgeInsets.only(left: 18.h, top: 21.v, bottom: 3.v)),
                CustomImageView(
                    imagePath: ImageConstant.imgVector,
                    height: 3.v,
                    alignment: Alignment.centerRight,
                    margin: EdgeInsets.fromLTRB(30.h, 27.v, 9.h, 9.v)),
                CustomImageView(
                    imagePath: ImageConstant.imgMappin,
                    height: 4.adaptSize,
                    width: 4.adaptSize,
                    alignment: Alignment.centerLeft,
                    margin: EdgeInsets.fromLTRB(24.h, 31.v, 15.h, 4.v)),
                Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                        width: 22.adaptSize,
                        margin: EdgeInsets.fromLTRB(8.h, 8.v, 13.h, 9.v),
                        decoration: AppDecoration.fillPrimary.copyWith(
                            borderRadius: BorderRadiusStyle.roundedBorder13),
                        child: Text("2GEDA",
                            style: CustomTextStyles.robotoWhiteA700))),
                Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                        margin: EdgeInsets.only(right: 4.h),
                        padding: EdgeInsets.symmetric(
                            horizontal: 3.h, vertical: 2.v),
                        decoration: AppDecoration.outlinePrimary.copyWith(
                            borderRadius: BorderRadiusStyle.circleBorder21),
                        child: Column(
                            mainAxisSize: MainAxisSize.min,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              CustomImageView(
                                  imagePath: ImageConstant.imgStorefront,
                                  height: 4.adaptSize,
                                  width: 4.adaptSize,
                                  margin:
                                      EdgeInsets.only(left: 14.h, right: 15.h)),
                              CustomImageView(
                                  imagePath: ImageConstant.imgHandbag,
                                  height: 4.adaptSize,
                                  width: 4.adaptSize,
                                  margin:
                                      EdgeInsets.only(left: 21.h, right: 8.h)),
                              CustomImageView(
                                  imagePath: ImageConstant.imgHeart,
                                  height: 3.adaptSize,
                                  width: 3.adaptSize,
                                  margin:
                                      EdgeInsets.only(left: 8.h, right: 22.h)),
                              SizedBox(height: 1.v),
                              CustomImageView(
                                  imagePath: ImageConstant.imgVector,
                                  height: 3.v,
                                  margin:
                                      EdgeInsets.only(left: 3.h, right: 26.h)),
                              CustomImageView(
                                  imagePath: ImageConstant.imgSmileywink,
                                  height: 4.adaptSize,
                                  width: 4.adaptSize,
                                  margin:
                                      EdgeInsets.only(left: 26.h, right: 3.h)),
                              SizedBox(height: 1.v),
                              CustomImageView(
                                  imagePath: ImageConstant.imgSuitcase,
                                  height: 4.adaptSize,
                                  width: 4.adaptSize,
                                  margin: EdgeInsets.only(left: 29.h)),
                              CustomImageView(
                                  imagePath: ImageConstant.imgNavigationarrow,
                                  height: 3.adaptSize,
                                  width: 3.adaptSize,
                                  margin:
                                      EdgeInsets.only(left: 1.h, right: 29.h)),
                              SizedBox(height: 2.v),
                              CustomImageView(
                                  imagePath: ImageConstant.imgSuitcase,
                                  height: 4.adaptSize,
                                  width: 4.adaptSize,
                                  margin: EdgeInsets.only(right: 29.h)),
                              CustomImageView(
                                  imagePath: ImageConstant.imgChatcircledots,
                                  height: 4.adaptSize,
                                  width: 4.adaptSize,
                                  margin: EdgeInsets.only(left: 29.h)),
                              SizedBox(height: 2.v),
                              CustomImageView(
                                  imagePath: ImageConstant.imgVectorPrimary,
                                  height: 3.adaptSize,
                                  width: 3.adaptSize,
                                  margin:
                                      EdgeInsets.only(left: 2.h, right: 28.h)),
                              SizedBox(height: 2.v),
                              CustomImageView(
                                  imagePath: ImageConstant.imgImagesquare,
                                  height: 4.adaptSize,
                                  width: 4.adaptSize,
                                  margin:
                                      EdgeInsets.only(left: 7.h, right: 22.h))
                            ])))
              ]))
        ],
        styleType: Style.bgShadow);
  }

  /// Section Widget
  Widget _buildPushnotifications(BuildContext context) {
    return CustomCheckboxButton(
        width: double.maxFinite,
        text: "Push notifications",
        value: pushnotifications,
        padding: EdgeInsets.symmetric(horizontal: 13.h, vertical: 2.v),
        isRightCheck: true,
        onChange: (value) {
          pushnotifications = value;
        });
  }

  /// Section Widget
  Widget _buildMessageStorageSettingsLet(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(left: 11.h, right: 247.h),
        child: Column(children: [
          Padding(
              padding: EdgeInsets.only(right: 26.h),
              child: CustomRadioButton(
                  text: "30 days",
                  value: radioList[0],
                  groupValue: messageStorageSettingsLet,
                  padding: EdgeInsets.symmetric(vertical: 1.v),
                  onChange: (value) {
                    messageStorageSettingsLet = value;
                  })),
          Padding(
              padding: EdgeInsets.only(top: 12.v, right: 14.h),
              child: CustomRadioButton(
                  text: "6 months",
                  value: radioList[1],
                  groupValue: messageStorageSettingsLet,
                  padding: EdgeInsets.symmetric(vertical: 2.v),
                  onChange: (value) {
                    messageStorageSettingsLet = value;
                  })),
          Padding(
              padding: EdgeInsets.only(top: 12.v, right: 36.h),
              child: CustomRadioButton(
                  text: "1 year",
                  value: radioList[2],
                  groupValue: messageStorageSettingsLet,
                  padding: EdgeInsets.symmetric(vertical: 1.v),
                  onChange: (value) {
                    messageStorageSettingsLet = value;
                  })),
          Padding(
              padding: EdgeInsets.only(top: 12.v),
              child: CustomRadioButton(
                  text: "Indefinitely",
                  value: radioList[3],
                  groupValue: messageStorageSettingsLet,
                  padding: EdgeInsets.symmetric(vertical: 1.v),
                  onChange: (value) {
                    messageStorageSettingsLet = value;
                  }))
        ]));
  }

  /// Section Widget
  Widget _buildFrame(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: GestureDetector(
        onTap: () {
          onTapFrame(context);
        },
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 12.h),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text("Blocked users", style: theme.textTheme.bodyMedium),
              CustomImageView(
                  imagePath: ImageConstant.imgArrowRight,
                  height: 16.adaptSize,
                  width: 16.adaptSize)
            ],
          ),
        ),
      ),
    );
  }

  /// Navigates to the blockedUsersScreen when the action is triggered.
  onTapFrame(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.blockedUsersScreen);
  }
}
