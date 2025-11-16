import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class ManageAdsScreen extends StatelessWidget {
  const ManageAdsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 20.h, vertical: 52.v),
                child: Column(children: [
                  const Spacer(flex: 38),
                  GestureDetector(
                      onTap: () {
                        onTapTxtYouDoNotHave(context);
                      },
                      child: SizedBox(
                          width: 173.h,
                          child: Text("You do not have an active Advert",
                              maxLines: 2,
                              overflow: TextOverflow.ellipsis,
                              textAlign: TextAlign.center,
                              style: CustomTextStyles.titleLargeRedA700))),
                  const Spacer(flex: 61),
                  GestureDetector(
                      onTap: () {
                        onTapTxtReadOurAdPolicy(context);
                      },
                      child: Text("Read our Ad Policy",
                          style: CustomTextStyles.bodyLargeBlack90004_1)),
                  SizedBox(height: 28.v),
                  _buildPostAnAdvert(context)
                ]))));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 43.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgArrowDownBlack9000426x25,
            margin: EdgeInsets.only(left: 18.h, top: 30.v, bottom: 17.v)),
        centerTitle: true,
        title: AppbarSubtitle(
            text: "Manage Adverts",
            margin: EdgeInsets.only(top: 37.v, bottom: 15.v)),
        actions: [
          Container(
              height: 34.000004.v,
              width: 34.h,
              margin: EdgeInsets.fromLTRB(20.h, 29.v, 20.h, 10.v),
              child: Stack(alignment: Alignment.centerLeft, children: [
                CustomImageView(
                    imagePath: ImageConstant.imgStar134x34,
                    height: 34.adaptSize,
                    width: 34.adaptSize,
                    alignment: Alignment.center),
                CustomImageView(
                    imagePath: ImageConstant.imgMaximize,
                    height: 22.adaptSize,
                    width: 22.adaptSize,
                    alignment: Alignment.centerLeft,
                    margin: EdgeInsets.fromLTRB(5.h, 6.v, 6.h, 5.v))
              ]))
        ],
        styleType: Style.bgShadow);
  }

  /// Section Widget
  Widget _buildPostAnAdvert(BuildContext context) {
    return SizedBox(
        height: 53.v,
        width: 335.h,
        child: Stack(alignment: Alignment.center, children: [
          Align(
              alignment: Alignment.topCenter,
              child: Padding(
                  padding: EdgeInsets.only(top: 11.v),
                  child: Text("Verify", style: theme.textTheme.bodyLarge))),
          CustomElevatedButton(
              width: 335.h,
              text: "Post an Advert",
              onPressed: () {
                onTapPostAnAdvert(context);
              },
              alignment: Alignment.center)
        ]));
  }

  /// Navigates to the manageAdsOneScreen when the action is triggered.
  onTapTxtYouDoNotHave(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.manageAdsOneScreen);
  }

  /// Navigates to the advertPolicyScreen when the action is triggered.
  onTapTxtReadOurAdPolicy(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.advertPolicyScreen);
  }

  /// Navigates to the postAnAdScreen when the action is triggered.
  onTapPostAnAdvert(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.postAnAdScreen);
  }
}
