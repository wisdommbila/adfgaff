import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/widgets/app_bar/appbar_trailing_image.dart';
import '../../../../widgets/custom_icon_button.dart';
import 'widgets/businessprofile_item_widget.dart';
import 'package:flutter/material.dart';

class BusinessProfileScreen extends StatelessWidget {
  const BusinessProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: SizedBox(
                width: SizeUtils.width,
                child: SingleChildScrollView(
                    padding: EdgeInsets.only(top: 42.v),
                    child: Column(children: [
                      Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                              padding: EdgeInsets.only(right: 37.h),
                              child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Column(children: [
                                      SizedBox(
                                          height: 109.adaptSize,
                                          width: 109.adaptSize,
                                          child: Stack(
                                              alignment: Alignment.bottomRight,
                                              children: [
                                                CustomImageView(
                                                    imagePath: ImageConstant
                                                        .imgEllipse17109x109,
                                                    height: 109.adaptSize,
                                                    width: 109.adaptSize,
                                                    radius:
                                                        BorderRadius.circular(
                                                            54.h),
                                                    alignment:
                                                        Alignment.center),
                                                Padding(
                                                    padding: EdgeInsets.only(
                                                        right: 15.h,
                                                        bottom: 2.v),
                                                    child: CustomIconButton(
                                                        height: 17.adaptSize,
                                                        width: 17.adaptSize,
                                                        padding:
                                                            EdgeInsets.all(3.h),
                                                        decoration:
                                                            IconButtonStyleHelper
                                                                .fillYellow,
                                                        alignment: Alignment
                                                            .bottomRight,
                                                        child: CustomImageView(
                                                            imagePath: ImageConstant
                                                                .imgIcRoundEditWhiteA700)))
                                              ])),
                                      Text("McDonald’s",
                                          style: theme.textTheme.titleLarge),
                                      SizedBox(height: 6.v),
                                      Text("Snacks & Drink",
                                          style: CustomTextStyles
                                              .bodySmallBlack90004),
                                      SizedBox(height: 8.v),
                                      Text("Lagos, Nigeria",
                                          style: CustomTextStyles
                                              .bodySmallBlack9000412)
                                    ]),
                                    Padding(
                                        padding: EdgeInsets.only(
                                            left: 84.h,
                                            top: 29.v,
                                            bottom: 127.v),
                                        child: CustomIconButton(
                                            height: 17.adaptSize,
                                            width: 17.adaptSize,
                                            padding: EdgeInsets.all(3.h),
                                            decoration: IconButtonStyleHelper
                                                .fillYellow,
                                            child: CustomImageView(
                                                imagePath: ImageConstant
                                                    .imgIcRoundEdit)))
                                  ]))),
                      SizedBox(height: 6.v),
                      _buildFrame3(context),
                      SizedBox(height: 20.v),
                      SizedBox(
                          height: 1488.v,
                          width: double.maxFinite,
                          child:
                              Stack(alignment: Alignment.topCenter, children: [
                            Align(
                                alignment: Alignment.bottomCenter,
                                child: Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 14.h, vertical: 78.v),
                                    decoration: AppDecoration.fillGray100,
                                    child: Column(
                                        mainAxisSize: MainAxisSize.min,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          CustomImageView(
                                              imagePath: ImageConstant
                                                  .img3358187816566339848,
                                              height: 88.v,
                                              margin:
                                                  EdgeInsets.only(left: 6.h)),
                                          SizedBox(height: 109.v),
                                          CustomElevatedButton(
                                              height: 50.v,
                                              width: 161.h,
                                              text: "Manage store",
                                              margin:
                                                  EdgeInsets.only(left: 84.h),
                                              buttonStyle: CustomButtonStyles
                                                  .fillPurpleTL10,
                                              buttonTextStyle: CustomTextStyles
                                                  .bodyMediumWhiteA700),
                                          SizedBox(height: 109.v)
                                        ]))),
                            _buildFrame4(context)
                          ]))
                    ])))));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        height: 63.v,
        leadingWidth: 42.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgArrowDown,
            margin: EdgeInsets.only(left: 17.h, top: 30.v, bottom: 6.v)),
        centerTitle: true,
        title: AppbarSubtitle(
            text: "Profile", margin: EdgeInsets.only(top: 32.v, bottom: 9.v)),
        actions: [
          AppbarTrailingImage(
              imagePath: ImageConstant.imgSettings,
              margin: EdgeInsets.fromLTRB(21.h, 27.v, 21.h, 3.v),
              onTap: () {
                onTapUser(context);
              })
        ],
        styleType: Style.bgShadow_1);
  }

  /// Section Widget
  Widget _buildFrame3(BuildContext context) {
    return Container(
        margin: EdgeInsets.symmetric(horizontal: 19.h),
        padding: EdgeInsets.symmetric(horizontal: 47.h, vertical: 10.v),
        decoration: AppDecoration.outlineDeeppurpleA100
            .copyWith(borderRadius: BorderRadiusStyle.roundedBorder5),
        child:
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Posts", style: CustomTextStyles.bodyMediumWhiteA700),
            SizedBox(height: 1.v),
            Padding(
                padding: EdgeInsets.only(left: 2.h),
                child: Text("570",
                    style: CustomTextStyles.titleSmallWhiteA700Bold))
          ]),
          _buildFrame(context, sticking: "Stickers", k: "18m"),
          _buildFrame(context, sticking: "Sticking", k: "23k")
        ]));
  }

  /// Section Widget
  Widget _buildFrame4(BuildContext context) {
    return Align(
        alignment: Alignment.topCenter,
        child: Padding(
            padding: EdgeInsets.only(left: 16.h),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("My Posts",
                      style: CustomTextStyles.titleMediumBlack90004),
                  SizedBox(height: 5.v),
                  SizedBox(
                      height: 242.v,
                      child: ListView.separated(
                          scrollDirection: Axis.horizontal,
                          separatorBuilder: (context, index) {
                            return SizedBox(width: 13.h);
                          },
                          itemCount: 2,
                          itemBuilder: (context, index) {
                            return const BusinessprofileItemWidget();
                          }))
                ])));
  }

  /// Common widget
  Widget _buildFrame(
    BuildContext context, {
    required String sticking,
    required String k,
  }) {
    return Column(children: [
      Text(sticking,
          style: CustomTextStyles.bodyMediumWhiteA700
              .copyWith(color: appTheme.whiteA700)),
      Text(k,
          style: CustomTextStyles.titleSmallWhiteA700Bold
              .copyWith(color: appTheme.whiteA700))
    ]);
  }

  /// Navigates to the sideMenuScreen when the action is triggered.
  onTapUser(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.sideMenuScreen);
  }
}
