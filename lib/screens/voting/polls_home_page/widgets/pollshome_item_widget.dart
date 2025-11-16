import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';


// ignore: must_be_immutable
class PollshomeItemWidget extends StatelessWidget {
  PollshomeItemWidget({
    super.key,
    this.onTapFrame,
  });

  VoidCallback? onTapFrame;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.center,
      child: Container(
        padding: EdgeInsets.all(10.h),
        decoration: AppDecoration.fillOnErrorContainer.copyWith(
          borderRadius: BorderRadiusStyle.roundedBorder25,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  height: 25.adaptSize,
                  width: 25.adaptSize,
                  decoration: AppDecoration.fillOnPrimary.copyWith(
                    borderRadius: BorderRadiusStyle.roundedBorder12,
                  ),
                  child: CustomImageView(
                    imagePath: ImageConstant.imgYoungManHolding,
                    height: 25.adaptSize,
                    width: 25.adaptSize,
                    radius: BorderRadius.circular(
                      12.h,
                    ),
                    alignment: Alignment.center,
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(
                    left: 7.h,
                    top: 4.v,
                    bottom: 3.v,
                  ),
                  child: Text(
                    "Kayode Wills",
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                const Spacer(),
                Padding(
                  padding: EdgeInsets.only(
                    top: 7.v,
                    bottom: 5.v,
                  ),
                  child: Text(
                    "Today @ 12:09PM",
                    style: CustomTextStyles.bodySmallErrorContainerLight,
                  ),
                ),
              ],
            ),
            SizedBox(height: 14.v),
            Text(
              "What is your preferred programming language",
              style: theme.textTheme.bodySmall,
            ),
            SizedBox(height: 13.v),
            Container(
              decoration: AppDecoration.fillGray.copyWith(
                borderRadius: BorderRadiusStyle.roundedBorder12,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: 205.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.h,
                      vertical: 8.v,
                    ),
                    decoration: AppDecoration.fillPrimary.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder12,
                    ),
                    child: Text(
                      "Python",
                      style: CustomTextStyles.bodySmallOnErrorContainer,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      top: 10.v,
                      right: 20.h,
                      bottom: 9.v,
                    ),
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
                      top: 10.v,
                      right: 20.h,
                      bottom: 9.v,
                    ),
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
            SizedBox(height: 14.v),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(right: 7.h),
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 9.v,
                    ),
                    decoration: AppDecoration.fillOnErrorContainer.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          height: 16.v,
                          width: 22.h,
                          margin: EdgeInsets.only(
                            top: 3.v,
                            bottom: 24.v,
                          ),
                          child: Stack(
                            alignment: Alignment.center,
                            children: [
                              CustomImageView(
                                imagePath: ImageConstant.imgContrast,
                                height: 16.v,
                                width: 22.h,
                                alignment: Alignment.center,
                              ),
                              CustomImageView(
                                imagePath:
                                    ImageConstant.imgContrastErrorcontainer,
                                height: 9.adaptSize,
                                width: 9.adaptSize,
                                alignment: Alignment.center,
                              ),
                            ],
                          ),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 11.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "24.5k",
                                style: theme.textTheme.headlineSmall,
                              ),
                              Text(
                                "views",
                                style:
                                    CustomTextStyles.bodyMediumErrorContainer,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                Expanded(
                  child: Container(
                    margin: EdgeInsets.only(left: 7.h),
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.h,
                      vertical: 9.v,
                    ),
                    decoration: AppDecoration.fillOnErrorContainer.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder12,
                    ),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomImageView(
                          imagePath: ImageConstant.imgLaVoteYea,
                          height: 24.adaptSize,
                          width: 24.adaptSize,
                          margin: EdgeInsets.only(bottom: 20.v),
                        ),
                        Padding(
                          padding: EdgeInsets.only(left: 10.h),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "2.5k",
                                style: theme.textTheme.headlineSmall,
                              ),
                              Text(
                                "votes",
                                style:
                                    CustomTextStyles.bodyMediumErrorContainer,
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
            SizedBox(height: 14.v),
            GestureDetector(
              onTap: () {
                onTapFrame!.call();
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  CustomElevatedButton(
                    width: 147.h,
                    text: "View result",
                    buttonStyle: CustomButtonStyles.fillGray,
                    buttonTextStyle: CustomTextStyles.bodyMediumGray10001,
                  ),
                  CustomElevatedButton(
                    width: 147.h,
                    text: "Close poll",
                    buttonStyle: CustomButtonStyles.fillBlueGray,
                    buttonTextStyle: CustomTextStyles.bodyMediumErrorContainer,
                  ),
                  CustomImageView(
                    imagePath: ImageConstant.imgIconamoonMenuKebabVertical,
                    height: 16.adaptSize,
                    width: 16.adaptSize,
                    margin: EdgeInsets.symmetric(vertical: 10.v),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
