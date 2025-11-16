import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/app_bar/appbar_trailing_image.dart';
import '../../../widgets/custom_text_form_field.dart';

class PollPreviewThreeScreen extends StatelessWidget {
  PollPreviewThreeScreen({super.key});

  TextEditingController pythonController = TextEditingController();

  TextEditingController javascriptController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: SizeUtils.width,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(top: 13.v),
            child: Padding(
              padding: EdgeInsets.only(bottom: 5.v),
              child: Column(
                children: [
                  _buildPollCard(context),
                  SizedBox(height: 407.v),
                  _buildAD(context),
                ],
              ),
            ),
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
        imagePath: ImageConstant.imgArrowDownBlack900,
        margin: EdgeInsets.only(
          left: 13.h,
          top: 29.v,
          bottom: 14.v,
        ),
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "Poll ",
      ),
      actions: [
        AppbarTrailingImage(
          imagePath: ImageConstant.imgFrame236,
          margin: EdgeInsets.fromLTRB(13.h, 21.v, 13.h, 6.v),
        ),
      ],
      styleType: Style.bgOutline_1,
    );
  }

  /// Section Widget
  Widget _buildPollCard(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10.h),
      decoration: AppDecoration.outlineBlack9001,
      child: Column(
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
          CustomTextFormField(
            controller: pythonController,
            hintText: "Python",
            borderDecoration: TextFormFieldStyleHelper.fillGray,
            fillColor: appTheme.gray900,
          ),
          SizedBox(height: 14.v),
          CustomTextFormField(
            controller: javascriptController,
            hintText: "Javascript",
            textInputAction: TextInputAction.done,
            borderDecoration: TextFormFieldStyleHelper.fillGray,
            fillColor: appTheme.gray900,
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
            alignment: Alignment.center,
          ),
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
}
