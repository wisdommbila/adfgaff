import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 11.h, vertical: 13.v),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildFrame(context),
                      SizedBox(height: 20.v),
                      GestureDetector(
                          onTap: () {
                            onTapFrame1(context);
                          },
                          child: Padding(
                              padding: EdgeInsets.only(right: 56.h),
                              child: Row(children: [
                                CustomImageView(
                                    imagePath: ImageConstant.imgSolarNotificat,
                                    height: 24.adaptSize,
                                    width: 24.adaptSize,
                                    margin:
                                        EdgeInsets.symmetric(vertical: 7.v)),
                                Expanded(
                                    child: Padding(
                                        padding: EdgeInsets.only(left: 14.h),
                                        child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text("Preferences",
                                                  style: theme
                                                      .textTheme.bodyMedium),
                                              SizedBox(height: 6.v),
                                              Text(
                                                  "Select your preferences by notification type",
                                                  style: CustomTextStyles
                                                      .bodyMediumBlack9000413)
                                            ])))
                              ]))),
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
        title: AppbarSubtitle(text: "Notifications"),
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
  Widget _buildFrame(BuildContext context) {
    return GestureDetector(
        onTap: () {
          onTapFrame(context);
        },
        child: Padding(
            padding: EdgeInsets.only(right: 26.h),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              CustomImageView(
                  imagePath: ImageConstant.imgSystemUiconsFiltering,
                  height: 24.adaptSize,
                  width: 24.adaptSize,
                  margin: EdgeInsets.only(top: 15.v, bottom: 16.v)),
              Expanded(
                  child: Padding(
                      padding: EdgeInsets.only(left: 14.h),
                      child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text("Filters", style: theme.textTheme.bodyMedium),
                            SizedBox(height: 4.v),
                            SizedBox(
                                width: 288.h,
                                child: Text(
                                    "Choose the notifications you want to get and the ones you don’t want to get.",
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: CustomTextStyles
                                        .bodyMediumBlack9000413))
                          ])))
            ])));
  }

  /// Navigates to the notificationsTwoScreen when the action is triggered.
  onTapFrame(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.notificationsTwoScreen);
  }

  /// Navigates to the notificationsOneScreen when the action is triggered.
  onTapFrame1(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.notificationsOneScreen);
  }
}
