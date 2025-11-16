import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class NoBuzScreen extends StatelessWidget {
  const NoBuzScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: Container(
                width: double.maxFinite,
                padding: EdgeInsets.only(left: 19.h, top: 84.v, right: 19.h),
                child: Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      _buildFrame(context),
                      SizedBox(height: 56.v),
                      Padding(
                          padding: EdgeInsets.only(right: 75.h),
                          child: Text("No business yet!",
                              style: CustomTextStyles
                                  .titleLargeBlack90004Regular)),
                      SizedBox(height: 5.v)
                    ])),
            bottomNavigationBar: _buildCreateABusinessAcccountNow(context)));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 42.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgArrowDownBlack9000426x25,
            margin: EdgeInsets.only(left: 17.h, top: 37.v, bottom: 10.v)),
        centerTitle: true,
        title: AppbarSubtitle(
            text: "Manage Businesses",
            margin: EdgeInsets.only(top: 37.v, bottom: 15.v)),
        styleType: Style.bgShadow);
  }

  /// Section Widget
  Widget _buildFrame(BuildContext context) {
    return SizedBox(
        height: 300.adaptSize,
        width: 300.adaptSize,
        child: Stack(alignment: Alignment.bottomCenter, children: [
          CustomImageView(
              imagePath: ImageConstant.imgIdkPurple1,
              height: 300.adaptSize,
              width: 300.adaptSize,
              alignment: Alignment.center),
          CustomImageView(
              imagePath: ImageConstant.imgUser40x40,
              height: 35.adaptSize,
              width: 35.adaptSize,
              alignment: Alignment.bottomCenter,
              margin: EdgeInsets.only(bottom: 59.v))
        ]));
  }

  /// Section Widget
  Widget _buildCreateABusinessAcccountNow(BuildContext context) {
    return CustomElevatedButton(
        text: "+ Create a Business acccount now",
        margin: EdgeInsets.only(left: 20.h, right: 20.h, bottom: 52.v),
        buttonStyle: CustomButtonStyles.fillYellow,
        buttonTextStyle: CustomTextStyles.titleSmallGray90003,
        onPressed: () {
          onTapCreateABusinessAcccountNow(context);
        });
  }

  /// Navigates to the manageBusinessesScreen when the action is triggered.
  onTapCreateABusinessAcccountNow(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.manageBusinessesScreen);
  }
}
