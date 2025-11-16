import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/widgets/custom_icon_button.dart';

import 'widgets/personalprofile_item_widget.dart';
import 'package:flutter/material.dart';

class PersonalProfileScreen extends StatelessWidget {
  const PersonalProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: SizedBox(
          width: double.maxFinite,
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildStickers(context),
                SizedBox(height: 22.v),
                CustomImageView(
                  imagePath: ImageConstant.img3358187816566339848,
                  height: 76.v,
                ),
                SizedBox(height: 6.v),
                _buildAllPosts(context),
                SizedBox(height: 18.v),
                _buildPersonalProfile(context),
                SizedBox(height: 49.v),
                CustomImageView(
                  imagePath: ImageConstant.imgImages21,
                  height: 138.v,
                ),
                SizedBox(height: 65.v)
              ],
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildStickers(BuildContext context) {
    return SizedBox(
      height: 344.v,
      width: double.maxFinite,
      child: Stack(
        alignment: Alignment.topCenter,
        children: [
          Align(
            alignment: Alignment.bottomCenter,
            child: Padding(
              padding: EdgeInsets.only(
                left: 46.h,
                right: 31.h,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Align(
                    alignment: Alignment.centerRight,
                    child: Padding(
                      padding: EdgeInsets.only(left: 87.h),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          CustomImageView(
                            imagePath: ImageConstant.imgFrame1367,
                            height: 109.adaptSize,
                            width: 109.adaptSize,
                            radius: BorderRadius.circular(
                              54.h,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.only(
                              left: 84.h,
                              top: 30.v,
                              bottom: 61.v,
                            ),
                            child: CustomIconButton(
                              height: 17.adaptSize,
                              width: 17.adaptSize,
                              padding: EdgeInsets.all(3.h),
                              decoration: IconButtonStyleHelper.fillYellow,
                              child: CustomImageView(
                                imagePath: ImageConstant.imgIcRoundEdit,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                  SizedBox(height: 6.v),
                  Padding(
                    padding: EdgeInsets.only(left: 65.h),
                    child: Text(
                      "Charlotte Caria Faith",
                      style: CustomTextStyles.titleMediumBlack90004Medium16,
                    ),
                  ),
                  SizedBox(height: 7.v),
                  Padding(
                    padding: EdgeInsets.only(left: 95.h),
                    child: Text(
                      "Product Designer",
                      style: CustomTextStyles.bodySmallBlack90004Light12,
                    ),
                  ),
                  SizedBox(height: 7.v),
                  Padding(
                    padding: EdgeInsets.only(left: 104.h),
                    child: Text(
                      "Lagos, Nigeria",
                      style: CustomTextStyles.bodySmallBlack90004Light12,
                    ),
                  ),
                  SizedBox(height: 8.v),
                  Padding(
                    padding: EdgeInsets.only(right: 13.h),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Expanded(
                          child: CustomElevatedButton(
                            height: 50.v,
                            text: "Stickers",
                            margin: EdgeInsets.only(right: 17.h),
                            buttonStyle: CustomButtonStyles.fillPurple,
                            buttonTextStyle:
                                CustomTextStyles.bodySmallGray10001,
                          ),
                        ),
                        Expanded(
                          child: CustomElevatedButton(
                            height: 50.v,
                            text: "Sticking",
                            margin: EdgeInsets.only(left: 17.h),
                            buttonStyle: CustomButtonStyles.fillPurple,
                            buttonTextStyle:
                                CustomTextStyles.bodySmallGray10001,
                          ),
                        )
                      ],
                    ),
                  )
                ],
              ),
            ),
          ),
          Align(
            alignment: Alignment.topCenter,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: double.maxFinite,
                  padding: EdgeInsets.symmetric(
                    horizontal: 13.h,
                    vertical: 10.v,
                  ),
                  decoration: AppDecoration.outlineBlack90004,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgArrowDown,
                        height: 23.v,
                        margin: EdgeInsets.only(
                          left: 4.h,
                          top: 22.v,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(
                          top: 21.v,
                          bottom: 3.v,
                        ),
                        child: Text(
                          "Profile",
                          style: CustomTextStyles.titleMediumWhiteA700,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.only(top: 17.v),
                        child: CustomIconButton(
                          height: 28.v,
                          width: 32.h,
                          padding: EdgeInsets.all(3.h),
                          onTap: () {
                            onTapBtnUser(context);
                          },
                          child: CustomImageView(
                            imagePath: ImageConstant.imgSettings,
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                Divider(
                  color: appTheme.gray10001,
                ),
                SizedBox(height: 6.v),
                Padding(
                  padding: EdgeInsets.only(
                    left: 6.h,
                    right: 2.h,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgNewWhite11,
                        height: 75.v,
                        margin: EdgeInsets.only(
                          top: 11.v,
                          bottom: 34.v,
                        ),
                      ),
                      const Spacer(),
                      CustomImageView(
                        imagePath: ImageConstant.imgNewWhite11,
                        height: 120.v,
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgNewWhite11,
                        height: 75.v,
                        margin: EdgeInsets.only(
                          left: 26.h,
                          top: 11.v,
                          bottom: 32.v,
                        ),
                      )
                    ],
                  ),
                ),
                SizedBox(height: 19.v),
                CustomImageView(
                  imagePath: ImageConstant.imgNewWhite11,
                  height: 75.v,
                )
              ],
            ),
          )
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildAllPosts(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsets.only(left: 12.h),
      child: IntrinsicWidth(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 78.h,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.h,
                      vertical: 8.v,
                    ),
                    decoration: AppDecoration.fillPurple.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder15,
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Padding(
                          padding: EdgeInsets.only(top: 1.v),
                          child: Text(
                            "All posts",
                            style: CustomTextStyles.bodySmallWhiteA700_2,
                          ),
                        ),
                        Container(
                          width: 11.adaptSize,
                          margin: EdgeInsets.only(top: 1.v),
                          padding: EdgeInsets.symmetric(
                            horizontal: 2.h,
                            vertical: 1.v,
                          ),
                          decoration: AppDecoration.fillWhiteA.copyWith(
                            borderRadius: BorderRadiusStyle.roundedBorder4,
                          ),
                          child: Text(
                            "25",
                            style: CustomTextStyles.ubuntuPurple900,
                          ),
                        )
                      ],
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 12.h,
                      top: 10.v,
                      bottom: 8.v,
                    ),
                    child: Text(
                      "Images",
                      style: CustomTextStyles.bodySmallOnPrimaryContainer_1,
                    ),
                  ),
                  Container(
                    width: 11.adaptSize,
                    margin: EdgeInsets.only(
                      left: 3.h,
                      top: 10.v,
                      bottom: 10.v,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.h,
                      vertical: 1.v,
                    ),
                    decoration: AppDecoration.fillPurple.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder4,
                    ),
                    child: Text(
                      "25",
                      style: CustomTextStyles.ubuntuGray100,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 12.h,
                      top: 9.v,
                      bottom: 9.v,
                    ),
                    child: Text(
                      "Videos",
                      style: CustomTextStyles.bodySmallOnPrimaryContainer_1,
                    ),
                  ),
                  Container(
                    width: 11.adaptSize,
                    margin: EdgeInsets.only(
                      left: 3.h,
                      top: 10.v,
                      bottom: 10.v,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.h,
                      vertical: 1.v,
                    ),
                    decoration: AppDecoration.fillPurple.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder4,
                    ),
                    child: Text(
                      "25",
                      style: CustomTextStyles.ubuntuGray100,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 12.h,
                      top: 9.v,
                      bottom: 9.v,
                    ),
                    child: Text(
                      "Voice note",
                      style: CustomTextStyles.bodySmallOnPrimaryContainer_1,
                    ),
                  ),
                  Container(
                    width: 11.adaptSize,
                    margin: EdgeInsets.only(
                      left: 3.h,
                      top: 10.v,
                      bottom: 10.v,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.h,
                      vertical: 1.v,
                    ),
                    decoration: AppDecoration.fillPurple.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder4,
                    ),
                    child: Text(
                      "25",
                      style: CustomTextStyles.ubuntuGray100,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.only(
                      left: 12.h,
                      top: 9.v,
                      bottom: 9.v,
                    ),
                    child: Text(
                      "Location",
                      style: CustomTextStyles.bodySmallOnPrimaryContainer_1,
                    ),
                  ),
                  Container(
                    width: 11.adaptSize,
                    margin: EdgeInsets.only(
                      left: 4.h,
                      top: 10.v,
                      bottom: 10.v,
                    ),
                    padding: EdgeInsets.symmetric(
                      horizontal: 2.h,
                      vertical: 1.v,
                    ),
                    decoration: AppDecoration.fillPurple.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder4,
                    ),
                    child: Text(
                      "25",
                      style: CustomTextStyles.ubuntuGray100,
                    ),
                  )
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 12.h,
                top: 9.v,
                bottom: 9.v,
              ),
              child: Text(
                "Music",
                style: CustomTextStyles.bodySmallOnPrimaryContainer_1,
              ),
            ),
            Container(
              width: 11.adaptSize,
              margin: EdgeInsets.only(
                left: 3.h,
                top: 10.v,
                bottom: 10.v,
              ),
              padding: EdgeInsets.all(2.h),
              decoration: AppDecoration.fillPurple.copyWith(
                borderRadius: BorderRadiusStyle.roundedBorder4,
              ),
              child: Text(
                "25",
                style: CustomTextStyles.ubuntuGray100,
              ),
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 12.h,
                top: 10.v,
                bottom: 10.v,
              ),
              child: Text(
                "Files",
                style: CustomTextStyles.bodySmallOnPrimaryContainer_1,
              ),
            ),
            Container(
              width: 11.adaptSize,
              margin: EdgeInsets.only(
                left: 3.h,
                top: 10.v,
                bottom: 10.v,
              ),
              padding: EdgeInsets.all(2.h),
              decoration: AppDecoration.fillPurple.copyWith(
                borderRadius: BorderRadiusStyle.roundedBorder4,
              ),
              child: Text(
                "25",
                style: CustomTextStyles.ubuntuGray100,
              ),
            )
          ],
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildPersonalProfile(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.h),
      child: GridView.builder(
        shrinkWrap: true,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          mainAxisExtent: 77.v,
          crossAxisCount: 4,
          mainAxisSpacing: 10.h,
          crossAxisSpacing: 10.h,
        ),
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 36,
        itemBuilder: (context, index) {
          return const PersonalprofileItemWidget();
        },
      ),
    );
  }

  /// Navigates to the sideMenuScreen when the action is triggered.
  onTapBtnUser(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.sideMenuScreen);
  }
}
