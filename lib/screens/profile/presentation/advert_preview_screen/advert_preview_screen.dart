import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/custom_text_form_field.dart';

// ignore_for_file: must_be_immutable
class AdvertPreviewScreen extends StatelessWidget {
  AdvertPreviewScreen({super.key});

  TextEditingController group369Controller = TextEditingController();

  TextEditingController group360Controller = TextEditingController();

  TextEditingController durationController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(context),
        body: Container(
          height: 617.v,
          width: double.maxFinite,
          padding: EdgeInsets.symmetric(horizontal: 7.h, vertical: 16.v),
          child: Stack(
            alignment: Alignment.topCenter,
            children: [
              _buildEighteen(context),
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 117.v),
                  child: SizedBox(
                    width: 359.h,
                    child: const Divider(),
                  ),
                ),
              ),
              Align(
                alignment: Alignment.topCenter,
                child: Padding(
                  padding: EdgeInsets.only(top: 168.v),
                  child: SizedBox(
                    width: 359.h,
                    child: const Divider(),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildPayNow(context),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 43.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgArrowDownBlack9000426x25,
            margin: EdgeInsets.only(left: 18.h, top: 30.v, bottom: 17.v),
            onTap: () {
              onTapArrowDown(context);
            }),
        centerTitle: true,
        title: AppbarSubtitle(text: "Advert Preview "),
        styleType: Style.bgShadow);
  }

  /// Section Widget
  Widget _buildGroup369(BuildContext context) {
    return CustomTextFormField(
        controller: group369Controller,
        hintText: "2023 General election",
        hintStyle: CustomTextStyles.titleSmallGray800,
        contentPadding: EdgeInsets.symmetric(horizontal: 11.h),
        borderDecoration: TextFormFieldStyleHelper.underLineBlack);
  }

  /// Section Widget
  Widget _buildGroup360(BuildContext context) {
    return CustomTextFormField(
        controller: group360Controller,
        hintText: "Homepage leaderboard",
        hintStyle: CustomTextStyles.titleSmallGray800,
        contentPadding: EdgeInsets.symmetric(horizontal: 10.h),
        borderDecoration: TextFormFieldStyleHelper.underLineBlack);
  }

  /// Section Widget
  Widget _buildDuration(BuildContext context) {
    return CustomTextFormField(
        controller: durationController,
        hintText: "1 month",
        hintStyle: CustomTextStyles.titleSmallGray800,
        textInputAction: TextInputAction.done,
        contentPadding: EdgeInsets.symmetric(horizontal: 10.h),
        borderDecoration: TextFormFieldStyleHelper.underLineBlack);
  }

  /// Section Widget
  Widget _buildEighteen(BuildContext context) {
    return Align(
        alignment: Alignment.topCenter,
        child: Container(
            margin: EdgeInsets.only(right: 1.h),
            padding: EdgeInsets.symmetric(vertical: 14.v),
            decoration: AppDecoration.outlineBlack90004
                .copyWith(borderRadius: BorderRadiusStyle.roundedBorder10),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                      padding: EdgeInsets.only(left: 11.h),
                      child: Text("Advert Title",
                          style: CustomTextStyles.bodyMediumGray800)),
                  SizedBox(height: 3.v),
                  _buildGroup369(context),
                  SizedBox(height: 11.v),
                  Padding(
                      padding: EdgeInsets.only(left: 11.h),
                      child: Text("Category",
                          style: CustomTextStyles.bodyMediumGray800)),
                  SizedBox(height: 3.v),
                  _buildGroup360(context),
                  SizedBox(height: 5.v),
                  Padding(
                      padding: EdgeInsets.only(left: 11.h),
                      child: Text("Duration",
                          style: CustomTextStyles.bodyMediumGray800)),
                  SizedBox(height: 3.v),
                  _buildDuration(context),
                  SizedBox(height: 7.v),
                  Padding(
                      padding: EdgeInsets.only(left: 11.h),
                      child: Text("Advert image",
                          style: CustomTextStyles.bodyMediumGray800)),
                  SizedBox(height: 7.v),
                  CustomImageView(
                      imagePath: ImageConstant.imgImages21,
                      height: 79.v,
                      margin: EdgeInsets.only(left: 8.h)),
                  SizedBox(height: 23.v),
                  const Divider(),
                  SizedBox(height: 5.v),
                  Padding(
                      padding: EdgeInsets.only(left: 11.h),
                      child: Text("Cost",
                          style: CustomTextStyles.bodyMediumGray800)),
                  SizedBox(height: 4.v),
                  Padding(
                      padding: EdgeInsets.only(left: 11.h),
                      child: Text("#350,000",
                          style: CustomTextStyles.titleSmallGray800)),
                  SizedBox(height: 9.v)
                ])));
  }

  /// Section Widget
  Widget _buildPayNow(BuildContext context) {
    return CustomElevatedButton(
        text: "Pay now",
        margin: EdgeInsets.only(left: 20.h, right: 20.h, bottom: 35.v));
  }

  /// Navigates to the postAnAdScreen when the action is triggered.
  onTapArrowDown(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.postAnAdScreen);
  }
}
