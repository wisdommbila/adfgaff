import 'package:flutter/material.dart';
import 'package:twogeda/widgets/custom_text_form_field.dart';

import '../../../core/utils/image_constant.dart';
import '../../../core/utils/size_utils.dart';
import '../../../theme/app_decoration.dart';
import '../../../theme/custom_text_style.dart';
import '../../../theme/theme_helper.dart';
import '../../../widgets/custom_image_view.dart';

class PollsHomeThreePage extends StatefulWidget {
  const PollsHomeThreePage({super.key});

  @override
  PollsHomeThreePageState createState() => PollsHomeThreePageState();
}

// ignore_for_file: must_be_immutable
class PollsHomeThreePageState extends State<PollsHomeThreePage>
    with AutomaticKeepAliveClientMixin<PollsHomeThreePage> {
  TextEditingController iconamoonshieldyesfillController =
      TextEditingController();

  TextEditingController pythonController = TextEditingController();

  TextEditingController javascriptController = TextEditingController();

  TextEditingController javascriptController1 = TextEditingController();

  TextEditingController javascriptController2 = TextEditingController();

  TextEditingController javascriptController3 = TextEditingController();

  TextEditingController javascriptController4 = TextEditingController();

  TextEditingController javascriptController5 = TextEditingController();

  TextEditingController javascriptController6 = TextEditingController();

  TextEditingController javascriptController7 = TextEditingController();

  TextEditingController iconamoonshieldyesfillController1 =
      TextEditingController();

  TextEditingController iconamoonshieldyesfillController2 =
      TextEditingController();

  TextEditingController iconamoonshieldyesfillController3 =
      TextEditingController();

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            backgroundColor: appTheme.gray10001,
            resizeToAvoidBottomInset: false,
            body: SizedBox(
                width: SizeUtils.width,
                child: SingleChildScrollView(
                    child: Column(children: [
                  SizedBox(height: 20.v),
                  Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.h),
                      child: Column(children: [
                        _buildPollCard(context),
                        SizedBox(height: 16.v),
                        _buildPollCard1(context),
                        SizedBox(height: 16.v),
                        _buildPollCard2(context),
                        SizedBox(height: 16.v),
                        _buildPollCard3(context),
                        SizedBox(height: 16.v),
                        _buildPollCard4(context)
                      ]))
                ])))));
  }

  /// Section Widget
  Widget _buildIconamoonshieldyesfill(BuildContext context) {
    return CustomTextFormField(
        width: 205.h,
        controller: iconamoonshieldyesfillController,
        hintText: "Python",
        suffix: Container(
            margin: EdgeInsets.fromLTRB(30.h, 8.v, 4.h, 8.v),
            child: CustomImageView(
                imagePath: ImageConstant.imgIconamoonshieldyesfill,
                height: 16.adaptSize,
                width: 16.adaptSize)),
        suffixConstraints: BoxConstraints(maxHeight: 32.v),
        contentPadding: EdgeInsets.only(left: 16.h, top: 9.v, bottom: 9.v),
        borderDecoration: TextFormFieldStyleHelper.fillPrimary,
        fillColor: theme.colorScheme.primary);
  }

  /// Section Widget
  Widget _buildPollCard(BuildContext context) {
    return GestureDetector(
        onTap: () {
          onTapPollCard(context);
        },
        child: Container(
            padding: EdgeInsets.all(10.h),
            decoration: AppDecoration.fillOnErrorContainer
                .copyWith(borderRadius: BorderRadiusStyle.roundedBorder25),
            child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFrame(context,
                      kayodeWills: "Kayode Wills", duration: "Today @ 12:09PM"),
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
                            _buildIconamoonshieldyesfill(context),
                            Padding(
                                padding: EdgeInsets.only(
                                    top: 10.v, right: 20.h, bottom: 9.v),
                                child: Text("75%",
                                    style: CustomTextStyles
                                        .bodySmallOnErrorContainer10))
                          ])),
                  SizedBox(height: 14.v),
                  _buildFrame2(context,
                      javascript: "Javascript", twentyFive: "25%"),
                  SizedBox(height: 14.v),
                  _buildFrame1(context,
                      duration: "2 days remaining", votesCounter: "500 votes")
                ])));
  }

  /// Section Widget
  Widget _buildPython(BuildContext context) {
    return CustomTextFormField(
        controller: pythonController,
        hintText: "Python",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript1(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController1,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript2(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController2,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript3(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController3,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript4(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController4,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript5(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController5,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript6(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController6,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildJavascript7(BuildContext context) {
    return CustomTextFormField(
        controller: javascriptController7,
        hintText: "Javascript",
        borderDecoration: TextFormFieldStyleHelper.fillGray,
        fillColor: appTheme.gray900);
  }

  /// Section Widget
  Widget _buildPollCard1(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(10.h),
        decoration: AppDecoration.fillOnErrorContainer
            .copyWith(borderRadius: BorderRadiusStyle.roundedBorder25),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFrame(context,
                  kayodeWills: "Kayode Wills", duration: "Today @ 12:09PM"),
              SizedBox(height: 14.v),
              Text("What is your preferred programming language",
                  style: theme.textTheme.bodySmall),
              SizedBox(height: 13.v),
              _buildPython(context),
              SizedBox(height: 14.v),
              _buildJavascript(context),
              SizedBox(height: 14.v),
              _buildJavascript1(context),
              SizedBox(height: 14.v),
              _buildJavascript2(context),
              SizedBox(height: 14.v),
              _buildJavascript3(context),
              SizedBox(height: 14.v),
              _buildJavascript4(context),
              SizedBox(height: 14.v),
              _buildJavascript5(context),
              SizedBox(height: 14.v),
              _buildJavascript6(context),
              SizedBox(height: 14.v),
              _buildJavascript7(context),
              SizedBox(height: 14.v),
              _buildFrame1(context,
                  duration: "2 days remaining", votesCounter: "500 votes")
            ]));
  }

  /// Section Widget
  Widget _buildIconamoonshieldyesfill1(BuildContext context) {
    return CustomTextFormField(
        width: 205.h,
        controller: iconamoonshieldyesfillController1,
        hintText: "Python",
        suffix: Container(
            margin: EdgeInsets.fromLTRB(30.h, 8.v, 4.h, 8.v),
            child: CustomImageView(
                imagePath: ImageConstant.imgIconamoonshieldyesfill,
                height: 16.adaptSize,
                width: 16.adaptSize)),
        suffixConstraints: BoxConstraints(maxHeight: 32.v),
        contentPadding: EdgeInsets.only(left: 16.h, top: 9.v, bottom: 9.v),
        borderDecoration: TextFormFieldStyleHelper.fillPrimary,
        fillColor: theme.colorScheme.primary);
  }

  /// Section Widget
  Widget _buildPollCard2(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(10.h),
        decoration: AppDecoration.fillOnErrorContainer
            .copyWith(borderRadius: BorderRadiusStyle.roundedBorder25),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFrame(context,
                  kayodeWills: "Kayode Wills", duration: "Today @ 12:09PM"),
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
                        _buildIconamoonshieldyesfill1(context),
                        Padding(
                            padding: EdgeInsets.only(
                                top: 10.v, right: 20.h, bottom: 9.v),
                            child: Text("75%",
                                style: CustomTextStyles
                                    .bodySmallOnErrorContainer10))
                      ])),
              SizedBox(height: 14.v),
              _buildFrame2(context,
                  javascript: "Javascript", twentyFive: "25%"),
              SizedBox(height: 14.v),
              _buildFrame1(context,
                  duration: "2 days remaining", votesCounter: "500 votes")
            ]));
  }

  /// Section Widget
  Widget _buildPollCard3(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(10.h),
        decoration: AppDecoration.fillOnErrorContainer
            .copyWith(borderRadius: BorderRadiusStyle.roundedBorder25),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFrame(context,
                  kayodeWills: "Kayode Wills", duration: "Today @ 12:09PM"),
              SizedBox(height: 14.v),
              Text("What is your preferred programming language",
                  style: theme.textTheme.bodySmall),
              SizedBox(height: 13.v),
              CustomImageView(
                  imagePath: ImageConstant.imgRectangle401,
                  height: 149.v,
                  width: 331.h,
                  radius: BorderRadius.circular(5.h)),
              SizedBox(height: 14.v),
              Container(
                  decoration: AppDecoration.fillGray.copyWith(
                      borderRadius: BorderRadiusStyle.roundedBorder12),
                  child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CustomTextFormField(
                            width: 205.h,
                            controller: iconamoonshieldyesfillController2,
                            hintText: "Python",
                            suffix: Container(
                                margin:
                                    EdgeInsets.fromLTRB(30.h, 8.v, 4.h, 8.v),
                                child: CustomImageView(
                                    imagePath:
                                        ImageConstant.imgIconamoonshieldyesfill,
                                    height: 16.adaptSize,
                                    width: 16.adaptSize)),
                            suffixConstraints: BoxConstraints(maxHeight: 32.v),
                            contentPadding: EdgeInsets.only(
                                left: 16.h, top: 9.v, bottom: 9.v),
                            borderDecoration:
                                TextFormFieldStyleHelper.fillPrimary,
                            fillColor: theme.colorScheme.primary),
                        Padding(
                            padding: EdgeInsets.only(
                                top: 10.v, right: 20.h, bottom: 9.v),
                            child: Text("75%",
                                style: CustomTextStyles
                                    .bodySmallOnErrorContainer10))
                      ])),
              SizedBox(height: 14.v),
              _buildFrame2(context,
                  javascript: "Javascript", twentyFive: "25%"),
              SizedBox(height: 14.v),
              _buildFrame1(context,
                  duration: "2 days remaining", votesCounter: "500 votes")
            ]));
  }

  /// Section Widget
  Widget _buildIconamoonshieldyesfill2(BuildContext context) {
    return CustomTextFormField(
        width: 205.h,
        controller: iconamoonshieldyesfillController3,
        hintText: "Python",
        textInputAction: TextInputAction.done,
        suffix: Container(
            margin: EdgeInsets.fromLTRB(30.h, 8.v, 4.h, 8.v),
            child: CustomImageView(
                imagePath: ImageConstant.imgIconamoonshieldyesfill,
                height: 16.adaptSize,
                width: 16.adaptSize)),
        suffixConstraints: BoxConstraints(maxHeight: 32.v),
        contentPadding: EdgeInsets.only(left: 16.h, top: 9.v, bottom: 9.v),
        borderDecoration: TextFormFieldStyleHelper.fillPrimary,
        fillColor: theme.colorScheme.primary);
  }

  /// Section Widget
  Widget _buildPollCard4(BuildContext context) {
    return Container(
        padding: EdgeInsets.all(10.h),
        decoration: AppDecoration.fillOnErrorContainer
            .copyWith(borderRadius: BorderRadiusStyle.roundedBorder25),
        child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildFrame(context,
                  kayodeWills: "Kayode Wills", duration: "Today @ 12:09PM"),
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
                        _buildIconamoonshieldyesfill2(context),
                        Padding(
                            padding: EdgeInsets.only(
                                top: 10.v, right: 20.h, bottom: 9.v),
                            child: Text("75%",
                                style: CustomTextStyles
                                    .bodySmallOnErrorContainer10))
                      ])),
              SizedBox(height: 14.v),
              _buildFrame2(context,
                  javascript: "Javascript", twentyFive: "25%"),
              SizedBox(height: 14.v),
              _buildFrame1(context,
                  duration: "2 days remaining", votesCounter: "500 votes")
            ]));
  }

  /// Common widget
  Widget _buildFrame(
    BuildContext context, {
    required String kayodeWills,
    required String duration,
  }) {
    return Row(
      children: [
        Container(
            height: 25.adaptSize,
            width: 25.adaptSize,
            decoration: AppDecoration.fillOnPrimary
                .copyWith(borderRadius: BorderRadiusStyle.roundedBorder12),
            child: CustomImageView(
                imagePath: ImageConstant.imgYoungManHolding,
                height: 25.adaptSize,
                width: 25.adaptSize,
                radius: BorderRadius.circular(12.h),
                alignment: Alignment.center)),
        Padding(
          padding: EdgeInsets.only(left: 7.h, top: 4.v, bottom: 3.v),
          child: Text(
            kayodeWills,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: appTheme.black900,
            ),
          ),
        ),
        const Spacer(),
        Padding(
          padding: EdgeInsets.only(top: 7.v, bottom: 5.v),
          child: Text(
            duration,
            style: CustomTextStyles.bodySmallErrorContainerLight.copyWith(
              color: theme.colorScheme.errorContainer,
            ),
          ),
        ),
      ],
    );
  }

  /// Common widget
  Widget _buildFrame1(
    BuildContext context, {
    required String duration,
    required String votesCounter,
  }) {
    return Row(
      children: [
        CustomImageView(
            imagePath: ImageConstant.imgIonTime,
            height: 16.adaptSize,
            width: 16.adaptSize),
        Padding(
          padding: EdgeInsets.only(left: 5.h),
          child: Text(
            duration,
            style: theme.textTheme.bodySmall!.copyWith(
              color: appTheme.black900,
            ),
          ),
        ),
        const Spacer(),
        Text(
          votesCounter,
          style: theme.textTheme.bodySmall!.copyWith(
            color: appTheme.black900,
          ),
        ),
      ],
    );
  }

  /// Common widget
  Widget _buildFrame2(
    BuildContext context, {
    required String javascript,
    required String twentyFive,
  }) {
    return Container(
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
              javascript,
              style: CustomTextStyles.bodySmallOnErrorContainer.copyWith(
                color: theme.colorScheme.onErrorContainer,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 10.v, right: 20.h, bottom: 9.v),
            child: Text(
              twentyFive,
              style: CustomTextStyles.bodySmallOnErrorContainer10.copyWith(
                color: theme.colorScheme.onErrorContainer,
              ),
            ),
          ),
        ],
      ),
    );
  }

  /// Navigates to the pollPreviewThreeScreen when the action is triggered.
  onTapPollCard(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.pollPreviewThreeScreen);
  }
}
