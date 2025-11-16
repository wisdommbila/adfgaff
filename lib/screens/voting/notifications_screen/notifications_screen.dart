import 'package:flutter/material.dart';

import '../../../core/utils/image_constant.dart';
import '../../../core/utils/size_utils.dart';
import '../../../theme/app_decoration.dart';
import '../../../theme/custom_text_style.dart';
import '../../../theme/theme_helper.dart';
import '../../../widgets/custom_icon_button.dart';
import '../../../widgets/custom_image_view.dart';

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: SizeUtils.width,
          child: SingleChildScrollView(
            child: _buildNotifications(context),
          ),
        ),
        bottomNavigationBar: _buildFrame(context),
      ),
    );
  }

  /// Section Widget
  Widget _buildNotifications(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5.v),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.maxFinite,
            padding: EdgeInsets.fromLTRB(11.h, 13.v, 11.h, 12.v),
            decoration: AppDecoration.outlineGray,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 7.v),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgArrowDownBlack900,
                        height: 32.adaptSize,
                        width: 32.adaptSize,
                      ),
                      SizedBox(height: 9.v),
                      Text(
                        "Notifications",
                        style: theme.textTheme.titleLarge,
                      ),
                    ],
                  ),
                ),
                CustomImageView(
                  imagePath: ImageConstant.imgFrame236,
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  margin: EdgeInsets.only(
                    top: 20.v,
                    bottom: 11.v,
                  ),
                ),
              ],
            ),
          ),
          SizedBox(height: 14.v),
          SizedBox(
            //height: 62.v,
            width: 178.h,
            child: Stack(
              alignment: Alignment.bottomLeft,
              children: [
                Align(
                  alignment: Alignment.centerRight,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Padding(
                        padding: EdgeInsets.only(bottom: 21.v),
                        child: CustomIconButton(
                          height: 40.adaptSize,
                          width: 40.adaptSize,
                          padding: EdgeInsets.all(10.h),
                          decoration: IconButtonStyleHelper.fillBlueGrayTL20,
                          child: CustomImageView(
                            imagePath: ImageConstant.imgIcSharpPoll,
                          ),
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(left: 10.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: "Your ",
                                    style: CustomTextStyles.bodyMediumff000000,
                                  ),
                                  TextSpan(
                                    text: "poll ",
                                    style: CustomTextStyles.labelLargeff000000,
                                  ),
                                  TextSpan(
                                    text: "has ended",
                                    style: CustomTextStyles.bodyMediumff000000,
                                  ),
                                ],
                              ),
                              textAlign: TextAlign.left,
                            ),
                            SizedBox(height: 4.v),
                            Text(
                              "10 mins",
                              style: CustomTextStyles.bodySmallErrorContainer_1,
                            ),
                            SizedBox(height: 13.v),
                            Text(
                              "View result",
                              style: CustomTextStyles.bodySmallPrimary,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.bottomLeft,
                  child: Container(
                    height: 41.v,
                    width: 35.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 4.h,
                      vertical: 10.v,
                    ),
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
                ),
              ],
            ),
          ),
          SizedBox(height: 15.v),
          Align(
            alignment: Alignment.center,
            child: Divider(
              thickness: 1.0,
              indent: 11.h,
              endIndent: 13.h,
            ),
          ),
          SizedBox(height: 15.v),
          Padding(
            padding: EdgeInsets.only(
              left: 11.h,
              right: 60.h,
            ),
            child: Row(
              children: [
                CustomIconButton(
                  height: 40.adaptSize,
                  width: 40.adaptSize,
                  padding: EdgeInsets.all(10.h),
                  decoration: IconButtonStyleHelper.fillBlueGrayTL20,
                  child: CustomImageView(
                    imagePath: ImageConstant.imgFluentPayment32Filled,
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: EdgeInsets.only(
                      left: 10.h,
                      top: 3.v,
                      bottom: 3.v,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: "Kayode Shank",
                                style: CustomTextStyles.labelLargeff000000,
                              ),
                              TextSpan(
                                text: " made payment for ",
                                style: CustomTextStyles.bodyMediumff000000,
                              ),
                              TextSpan(
                                text: "20 votes",
                                style: CustomTextStyles.labelLargeff000000,
                              ),
                            ],
                          ),
                          textAlign: TextAlign.left,
                        ),
                        SizedBox(height: 4.v),
                        Text(
                          "10 mins",
                          style: CustomTextStyles.bodySmallErrorContainer_1,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildFrame(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(
        left: 127.h,
        right: 127.h,
        bottom: 10.v,
      ),
      decoration: AppDecoration.fillOnErrorContainer,
      child: Divider(
        color: appTheme.black900,
      ),
    );
  }
}
