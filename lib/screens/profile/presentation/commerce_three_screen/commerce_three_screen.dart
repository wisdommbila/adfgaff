import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class CommerceThreeScreen extends StatelessWidget {
  CommerceThreeScreen({super.key});

  String howDoYouWantToReceive = "";

  List<String> radioList = ["lbl_daily", "lbl_weekly", "lbl_monthly"];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.all(12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 322.h,
                margin: EdgeInsets.only(
                  left: 3.h,
                  right: 25.h,
                ),
                child: Text(
                  "How do you want to receive notifications about new products?",
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodyMedium,
                ),
              ),
              SizedBox(height: 17.v),
              _buildHowDoYouWantToReceive(context),
              SizedBox(height: 5.v),
            ],
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 37.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgArrowDownBlack9000426x25,
        margin: EdgeInsets.only(
          left: 12.h,
          top: 30.v,
          bottom: 17.v,
        ),
      ),
      centerTitle: true,
      title: AppbarSubtitle(
        text: "Notification frequency",
        margin: EdgeInsets.only(
          top: 37.v,
          bottom: 15.v,
        ),
      ),
      actions: [
        Container(
          height: 40.v,
          width: 44.149994.h,
          margin: EdgeInsets.fromLTRB(9.h, 24.v, 9.h, 9.v),
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              CustomImageView(
                imagePath: ImageConstant.imgClock,
                height: 15.v,
                alignment: Alignment.center,
                margin: EdgeInsets.only(
                  left: 18.h,
                  top: 21.v,
                  bottom: 3.v,
                ),
              ),
              CustomImageView(
                imagePath: ImageConstant.imgVector,
                height: 3.v,
                alignment: Alignment.centerRight,
                margin: EdgeInsets.fromLTRB(30.h, 27.v, 9.h, 9.v),
              ),
              CustomImageView(
                imagePath: ImageConstant.imgMappin,
                height: 4.adaptSize,
                width: 4.adaptSize,
                alignment: Alignment.centerLeft,
                margin: EdgeInsets.fromLTRB(24.h, 31.v, 15.h, 4.v),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: 22.adaptSize,
                  margin: EdgeInsets.fromLTRB(8.h, 8.v, 13.h, 9.v),
                  decoration: AppDecoration.fillPrimary.copyWith(
                    borderRadius: BorderRadiusStyle.roundedBorder13,
                  ),
                  child: Text(
                    "2GEDA",
                    style: CustomTextStyles.robotoWhiteA700,
                  ),
                ),
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  margin: EdgeInsets.only(right: 4.h),
                  padding: EdgeInsets.symmetric(
                    horizontal: 3.h,
                    vertical: 2.v,
                  ),
                  decoration: AppDecoration.outlinePrimary.copyWith(
                    borderRadius: BorderRadiusStyle.circleBorder21,
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomImageView(
                        imagePath: ImageConstant.imgStorefront,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 14.h,
                          right: 15.h,
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgHandbag,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 21.h,
                          right: 8.h,
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgHeart,
                        height: 3.adaptSize,
                        width: 3.adaptSize,
                        margin: EdgeInsets.only(
                          left: 8.h,
                          right: 22.h,
                        ),
                      ),
                      SizedBox(height: 1.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgVector,
                        height: 3.v,
                        margin: EdgeInsets.only(
                          left: 3.h,
                          right: 26.h,
                        ),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgSmileywink,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 26.h,
                          right: 3.h,
                        ),
                      ),
                      SizedBox(height: 1.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgSuitcase,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(left: 29.h),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgNavigationarrow,
                        height: 3.adaptSize,
                        width: 3.adaptSize,
                        margin: EdgeInsets.only(
                          left: 1.h,
                          right: 29.h,
                        ),
                      ),
                      SizedBox(height: 2.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgSuitcase,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(right: 29.h),
                      ),
                      CustomImageView(
                        imagePath: ImageConstant.imgChatcircledots,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(left: 29.h),
                      ),
                      SizedBox(height: 2.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgVectorPrimary,
                        height: 3.adaptSize,
                        width: 3.adaptSize,
                        margin: EdgeInsets.only(
                          left: 2.h,
                          right: 28.h,
                        ),
                      ),
                      SizedBox(height: 2.v),
                      CustomImageView(
                        imagePath: ImageConstant.imgImagesquare,
                        height: 4.adaptSize,
                        width: 4.adaptSize,
                        margin: EdgeInsets.only(
                          left: 7.h,
                          right: 22.h,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
      styleType: Style.bgShadow,
    );
  }

  /// Section Widget
  Widget _buildHowDoYouWantToReceive(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 255.h),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(right: 23.h),
            child: CustomRadioButton(
              text: "Daily",
              value: radioList[0],
              groupValue: howDoYouWantToReceive,
              padding: EdgeInsets.symmetric(vertical: 1.v),
              onChange: (value) {
                howDoYouWantToReceive = value;
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              top: 12.v,
              right: 6.h,
            ),
            child: CustomRadioButton(
              text: "Weekly",
              value: radioList[1],
              groupValue: howDoYouWantToReceive,
              padding: EdgeInsets.symmetric(vertical: 1.v),
              onChange: (value) {
                howDoYouWantToReceive = value;
              },
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 12.v),
            child: CustomRadioButton(
              text: "Monthly",
              value: radioList[2],
              groupValue: howDoYouWantToReceive,
              padding: EdgeInsets.symmetric(vertical: 1.v),
              onChange: (value) {
                howDoYouWantToReceive = value;
              },
            ),
          ),
        ],
      ),
    );
  }
}
