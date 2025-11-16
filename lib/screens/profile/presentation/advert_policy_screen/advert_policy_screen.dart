import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/custom_text_form_field.dart';

// ignore_for_file: must_be_immutable
class AdvertPolicyScreen extends StatelessWidget {
  AdvertPolicyScreen({super.key});

  TextEditingController xEightyController = TextEditingController();

  TextEditingController allscreenController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: SizeUtils.width,
          child: SingleChildScrollView(
            padding: EdgeInsets.only(top: 22.v),
            child: Container(
              margin: EdgeInsets.only(bottom: 5.v),
              padding: EdgeInsets.symmetric(horizontal: 20.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 318.h,
                    margin: EdgeInsets.only(left: 5.h, right: 11.h),
                    child: RichText(
                      text: TextSpan(
                        children: [
                          TextSpan(
                              text:
                                  "Our Adverts Policy are the rules guiding posting of Ads on 2geda as a Platform to reach out to Potential Clients and Investors.\n",
                              style: CustomTextStyles.labelLargeff000000),
                          TextSpan(
                              text: "\n",
                              style: CustomTextStyles.bodySmallff000000),
                          TextSpan(
                              text: "(1) Our Audience\n\n",
                              style: theme.textTheme.labelLarge),
                          TextSpan(
                              text:
                                  "Our Community of users are Elites and they have right to tailor the content they prefer to see per time and how it is being shown.\n\n",
                              style: CustomTextStyles.bodyMediumb2000000),
                          TextSpan(
                              text: "(2) Content\n\n",
                              style: theme.textTheme.labelLarge),
                          TextSpan(
                              text:
                                  "Being a curated platform : we are concerned about the content of the Adverts that’ll be shown to users.\nThis assure the users that we have them in mind always.\n\n",
                              style: CustomTextStyles.bodyMediumb2000000),
                          TextSpan(
                              text: "(3) Ad sizes\n\n",
                              style: theme.textTheme.labelLarge),
                          TextSpan(
                            text:
                                "Our Community of users are Elites and they have right to tailor the content they prefer to see per time and how it is being shown.\n\n",
                            style: CustomTextStyles.bodyMediumb2000000,
                          ),
                          TextSpan(
                            text: "(4) Prices\n\n",
                            style: theme.textTheme.labelLarge,
                          ),
                          TextSpan(
                            text:
                                "Our Community of users are Elites and they have right to tailor the content they prefer to see per time and how it is being shown.",
                            style: CustomTextStyles.bodyMediumb2000000,
                          ),
                        ],
                      ),
                      textAlign: TextAlign.left,
                    ),
                  ),
                  SizedBox(height: 19.v),
                  Padding(
                    padding: EdgeInsets.only(left: 5.h),
                    child: Text(
                      "Homepage Leader Board",
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                  SizedBox(height: 4.v),
                  _buildX68(context),
                  SizedBox(height: 16.v),
                  Padding(
                    padding: EdgeInsets.only(left: 5.h),
                    child: Text(
                      "In-page Ad",
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                  SizedBox(height: 3.v),
                  _buildXEighty(context),
                  SizedBox(height: 22.v),
                  Padding(
                    padding: EdgeInsets.only(left: 5.h),
                    child: Text(
                      "Pop-Up Ads",
                      style: theme.textTheme.labelMedium,
                    ),
                  ),
                  SizedBox(height: 3.v),
                  _buildAllscreen(context),
                  SizedBox(height: 73.v),
                  _buildPostAnAdvert(context),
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
        leadingWidth: 43.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgArrowDownBlack9000426x25,
            margin: EdgeInsets.only(left: 18.h, top: 30.v, bottom: 17.v),
            onTap: () {
              onTapArrowDown(context);
            }),
        centerTitle: true,
        title: AppbarSubtitle(
            text: "Advert Policy",
            margin: EdgeInsets.only(top: 37.v, bottom: 15.v)),
        actions: [
          Container(
              height: 34.000004.v,
              width: 34.h,
              margin: EdgeInsets.fromLTRB(22.h, 26.v, 22.h, 13.v),
              child: Stack(alignment: Alignment.centerLeft, children: [
                CustomImageView(
                    imagePath: ImageConstant.imgStar12,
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
  Widget _buildX68(BuildContext context) {
    return CustomElevatedButton(
        height: 68.v,
        text: "308 x 68",
        margin: EdgeInsets.only(left: 5.h, right: 2.h),
        buttonStyle: CustomButtonStyles.fillGrayC,
        buttonTextStyle: CustomTextStyles.bodySmallBlack9000412);
  }

  /// Section Widget
  Widget _buildXEighty(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(left: 5.h, right: 2.h),
        child: CustomTextFormField(
            controller: xEightyController,
            hintText: "1200X80",
            hintStyle: CustomTextStyles.bodySmallBlack9000412,
            maxLines: 8,
            contentPadding: EdgeInsets.all(30.h),
            borderDecoration: TextFormFieldStyleHelper.fillGray,
            filled: true,
            fillColor: appTheme.gray20001));
  }

  /// Section Widget
  Widget _buildAllscreen(BuildContext context) {
    return Padding(
        padding: EdgeInsets.only(left: 5.h, right: 2.h),
        child: CustomTextFormField(
            controller: allscreenController,
            hintText: "All screen",
            hintStyle: CustomTextStyles.bodySmallBlack9000412,
            textInputAction: TextInputAction.done,
            maxLines: 9,
            contentPadding: EdgeInsets.all(30.h),
            borderDecoration: TextFormFieldStyleHelper.fillGray,
            filled: true,
            fillColor: appTheme.gray20001));
  }

  /// Section Widget
  Widget _buildPostAnAdvert(BuildContext context) {
    return CustomElevatedButton(
        text: "Post an Advert",
        onPressed: () {
          onTapPostAnAdvert(context);
        });
  }

  /// Navigates to the manageAdsScreen when the action is triggered.
  onTapArrowDown(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.manageAdsScreen);
  }

  /// Navigates to the postAnAdScreen when the action is triggered.
  onTapPostAnAdvert(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.postAnAdScreen);
  }
}
