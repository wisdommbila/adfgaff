import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class BusinessprofileItemWidget extends StatelessWidget {
  const BusinessprofileItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 218.h,
      child: Card(
        clipBehavior: Clip.antiAlias,
        elevation: 0,
        margin: const EdgeInsets.all(0),
        color: appTheme.whiteA700,
        shape: RoundedRectangleBorder(
          side: BorderSide(
            color: appTheme.gray40066,
            width: 3.h,
          ),
          borderRadius: BorderRadiusStyle.roundedBorder10,
        ),
        child: Container(
          height: 242.v,
          width: 218.h,
          padding: EdgeInsets.symmetric(
            horizontal: 6.h,
            vertical: 7.v,
          ),
          decoration: AppDecoration.outlineGray40066.copyWith(
            borderRadius: BorderRadiusStyle.roundedBorder10,
          ),
          child: Stack(
            alignment: Alignment.topRight,
            children: [
              Align(
                alignment: Alignment.topLeft,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 1.h,
                    top: 3.v,
                  ),
                  child: Text(
                    "Mcdonalds posted",
                    style: CustomTextStyles.bodyMediumBlack90013,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topRight,
                child: Padding(
                  padding: EdgeInsets.only(top: 3.v),
                  child: Text(
                    "2hrs ago",
                    style: CustomTextStyles.bodySmallBlack900,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.bottomCenter,
                child: Padding(
                  padding: EdgeInsets.only(
                    left: 1.h,
                    right: 5.h,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 149.v,
                        width: 193.h,
                        child: Stack(
                          alignment: Alignment.topLeft,
                          children: [
                            CustomImageView(
                              imagePath: ImageConstant.imgRectangle253,
                              height: 135.v,
                              radius: BorderRadius.circular(
                                5.h,
                              ),
                              alignment: Alignment.bottomCenter,
                            ),
                            CustomImageView(
                              imagePath: ImageConstant.imgThumbsUpWhiteA700,
                              height: 32.adaptSize,
                              width: 32.adaptSize,
                              alignment: Alignment.topLeft,
                              margin: EdgeInsets.only(left: 8.h),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(height: 10.v),
                      Padding(
                        padding: EdgeInsets.only(left: 2.h),
                        child: Text(
                          "Burger small",
                          style: CustomTextStyles.titleSmallBlack900,
                        ),
                      ),
                      SizedBox(height: 10.v),
                      Padding(
                        padding: EdgeInsets.only(left: 2.h),
                        child: Row(
                          children: [
                            SizedBox(
                              width: 35.h,
                              child: Row(
                                children: [
                                  CustomImageView(
                                    imagePath: ImageConstant.imgSignal,
                                    height: 16.adaptSize,
                                    width: 16.adaptSize,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(bottom: 1.v),
                                    child: Text(
                                      "4.5",
                                      style:
                                          CustomTextStyles.bodyMediumBlack900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: EdgeInsets.only(left: 98.h),
                              child: Text(
                                "#20,000",
                                style: CustomTextStyles.titleSmallBlack90015,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
