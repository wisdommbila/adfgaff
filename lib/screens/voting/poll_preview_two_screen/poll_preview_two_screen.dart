import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/app_bar/appbar_trailing_image.dart';

class PollPreviewTwoScreen extends StatelessWidget {
  const PollPreviewTwoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: SizedBox(
                width: SizeUtils.width,
                child: SingleChildScrollView(
                    padding: EdgeInsets.only(top: 13.v),
                    child: Padding(
                        padding: EdgeInsets.only(bottom: 5.v),
                        child: Column(children: [
                          _buildEightyEight(context),
                          SizedBox(height: 407.v),
                          _buildAD(context)
                        ]))))));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 37.h,
      leading: AppbarLeadingImage(
          imagePath: ImageConstant.imgArrowDownBlack900,
          margin: EdgeInsets.only(left: 13.h, top: 29.v, bottom: 14.v),
          onTap: () {
            onTapArrowDown(context);
          }),
      centerTitle: true,
      title: const AppbarTitle(text: "Poll "),
      actions: [
        AppbarTrailingImage(
            imagePath: ImageConstant.imgFrame236,
            margin: EdgeInsets.fromLTRB(13.h, 21.v, 13.h, 6.v))
      ],
      styleType: Style.bgOutline_1,
    );
  }

  /// Section Widget
  Widget _buildEightyEight(BuildContext context) {
    return SizedBox(
      height: 195.v,
      width: double.maxFinite,
      child: Stack(
        alignment: Alignment.topLeft,
        children: [
          Align(
            alignment: Alignment.center,
            child: Container(
              padding: EdgeInsets.all(10.h),
              decoration: AppDecoration.outlineBlack9001,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [
                    Container(
                        height: 25.adaptSize,
                        width: 25.adaptSize,
                        decoration: AppDecoration.fillOnPrimary.copyWith(
                            borderRadius: BorderRadiusStyle.roundedBorder12),
                        child: CustomImageView(
                            imagePath: ImageConstant.imgYoungManHolding,
                            height: 25.adaptSize,
                            width: 25.adaptSize,
                            radius: BorderRadius.circular(12.h),
                            alignment: Alignment.center)),
                    Padding(
                        padding:
                            EdgeInsets.only(left: 7.h, top: 4.v, bottom: 3.v),
                        child: Text("Kayode Wills",
                            style: theme.textTheme.bodyMedium)),
                    const Spacer(),
                    Padding(
                        padding: EdgeInsets.only(top: 7.v, bottom: 5.v),
                        child: Text("Today @ 12:09PM",
                            style:
                                CustomTextStyles.bodySmallErrorContainerLight))
                  ]),
                  SizedBox(height: 14.v),
                  Text("What is your preferred programming language",
                      style: theme.textTheme.bodySmall),
                  SizedBox(height: 13.v),
                  Container(
                    decoration: AppDecoration.fillGray.copyWith(
                        borderRadius: BorderRadiusStyle.roundedBorder12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 205.h,
                          padding: EdgeInsets.symmetric(
                              horizontal: 4.h, vertical: 8.v),
                          decoration: AppDecoration.fillPrimary.copyWith(
                              borderRadius: BorderRadiusStyle.roundedBorder12),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(left: 12.h, top: 1.v),
                                child: Text(
                                  "Python",
                                  style: CustomTextStyles
                                      .bodySmallOnErrorContainer,
                                ),
                              ),
                              CustomImageView(
                                imagePath:
                                    ImageConstant.imgIconamoonshieldyesfill,
                                height: 16.adaptSize,
                                width: 16.adaptSize,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                              top: 10.v, right: 20.h, bottom: 9.v),
                          child: Text(
                            "75%",
                            style: CustomTextStyles.bodySmallOnErrorContainer10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Container(
                    decoration: AppDecoration.fillGray.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder12,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          width: 62.h,
                          padding: EdgeInsets.symmetric(vertical: 8.v),
                          decoration: AppDecoration.fillPrimary.copyWith(
                            borderRadius: BorderRadiusStyle.roundedBorder12,
                          ),
                          child: Text(
                            "Javascript",
                            style: CustomTextStyles.bodySmallOnErrorContainer,
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(
                              top: 10.v, right: 20.h, bottom: 9.v),
                          child: Text(
                            "25%",
                            style: CustomTextStyles.bodySmallOnErrorContainer10,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 14.v),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.imgIonTime,
                            height: 16.adaptSize,
                            width: 16.adaptSize,
                          ),
                          Padding(
                            padding: EdgeInsets.only(left: 5.h),
                            child: Text(
                              "2 days remaining",
                              style: theme.textTheme.bodySmall,
                            ),
                          ),
                        ],
                      ),
                      Text(
                        "500 votes",
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topLeft,
            child: Container(
              height: 41.v,
              width: 35.h,
              margin: EdgeInsets.only(top: 54.v),
              padding: EdgeInsets.symmetric(horizontal: 4.h, vertical: 10.v),
              decoration: AppDecoration.outlineBlack.copyWith(
                borderRadius: BorderRadiusStyle.roundedBorder17,
              ),
              child: CustomImageView(
                imagePath: ImageConstant.imgArrowRight,
                height: 20.adaptSize,
                width: 20.adaptSize,
                alignment: Alignment.centerLeft,
              ),
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildAD(BuildContext context) {
    return SizedBox(
      height: 58.v,
      width: 331.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomImageView(
              imagePath: ImageConstant.imgEasterSales01v358x322,
              height: 58.v,
              width: 322.h,
              alignment: Alignment.center),
          CustomImageView(
            imagePath: ImageConstant.imgImages1258x331,
            height: 58.v,
            width: 331.h,
            alignment: Alignment.center,
          ),
        ],
      ),
    );
  }

  /// Navigates to the pollsHomeThreeTabContainerScreen when the action is triggered.
  onTapArrowDown(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.pollsHomeThreeTabContainerScreen);
  }
}
