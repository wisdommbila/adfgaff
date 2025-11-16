import 'package:twogeda/core/app_export.dart';

import 'widgets/manageadsone_item_widget.dart';
import 'package:flutter/material.dart';

class ManageAdsOneScreen extends StatelessWidget {
  const ManageAdsOneScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 17.v),
                child: Column(children: [
                  Align(
                      alignment: Alignment.centerLeft,
                      child: Text("Active Ads",
                          style: CustomTextStyles.titleMediumGray800)),
                  SizedBox(height: 9.v),
                  _buildManageAdsOne(context),
                  SizedBox(height: 346.v),
                  GestureDetector(
                      onTap: () {
                        onTapTxtReadOurAdPolicy(context);
                      },
                      child: Text("Read our Ad Policy",
                          style: CustomTextStyles.bodyLargeBlack90004_1)),
                  SizedBox(height: 31.v),
                  _buildPostAnAdvert(context),
                  SizedBox(height: 5.v)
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
                    imagePath: ImageConstant.imgStar11,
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
  Widget _buildManageAdsOne(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(right: 2.h),
        child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (context, index) {
              return SizedBox(height: 13.v);
            },
            itemCount: 2,
            itemBuilder: (context, index) {
              return const ManageadsoneItemWidget();
            }));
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

  /// Navigates to the advertPolicyScreen when the action is triggered.
  onTapTxtReadOurAdPolicy(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.advertPolicyScreen);
  }

  /// Navigates to the postAnAdScreen when the action is triggered.
  onTapPostAnAdvert(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.postAnAdScreen);
  }
}
