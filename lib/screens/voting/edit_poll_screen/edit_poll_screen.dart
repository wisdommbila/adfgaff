import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/app_bar/appbar_trailing_image.dart';
import '../../../widgets/custom_icon_button.dart';
import '../../../widgets/custom_text_form_field.dart';

class EditPollScreen extends StatefulWidget {
  const EditPollScreen({super.key});

  @override
  State<EditPollScreen> createState() => _EditPollScreenState();
}

class _EditPollScreenState extends State<EditPollScreen> {
  TextEditingController inputController = TextEditingController();

  TextEditingController inputController1 = TextEditingController();

  TextEditingController inputController2 = TextEditingController();

  List<String> dropdownItemList = [
    "Item One",
    "Item Two",
    "Item Three",
  ];

  List<String> dropdownItemList1 = [
    "Item One",
    "Item Two",
    "Item Three",
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: double.maxFinite,
          child: Column(
            children: [
              //SizedBox(height: 20.v),
              Expanded(
                child: SingleChildScrollView(
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 5.v, top: 5.v),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          height: 447.v,
                          width: 362.h,
                          child: Stack(
                            alignment: Alignment.topLeft,
                            children: [
                              Align(
                                alignment: Alignment.center,
                                child: SingleChildScrollView(
                                  padding: EdgeInsets.only(left: 11.h),
                                  child: Column(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    children: [
                                      _buildInputWithLabel(context),
                                      SizedBox(height: 18.v),
                                      _buildInputWithLabel1(context),
                                      SizedBox(height: 18.v),
                                      _buildInputWithLabel2(context),
                                      SizedBox(height: 18.v),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          CustomImageView(
                                            imagePath:
                                                ImageConstant.imgGridiconsAdd,
                                            height: 16.adaptSize,
                                            width: 16.adaptSize,
                                            margin:
                                                EdgeInsets.only(bottom: 1.v),
                                          ),
                                          Padding(
                                            padding: EdgeInsets.only(left: 5.h),
                                            child: Text(
                                              "Add option",
                                              style: CustomTextStyles
                                                  .titleSmallPrimary,
                                            ),
                                          ),
                                        ],
                                      ),
                                      SizedBox(height: 17.v),
                                      _buildInputWithLabel3(context),
                                      SizedBox(height: 18.v),
                                      _buildInputWithLabel4(context),
                                    ],
                                  ),
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.only(top: 47.v),
                                child: CustomIconButton(
                                  height: 41.v,
                                  width: 35.h,
                                  padding: EdgeInsets.all(4.h),
                                  alignment: Alignment.topLeft,
                                  child: CustomImageView(
                                    imagePath: ImageConstant.imgArrowRight,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 40.v),
                        Padding(
                          padding: EdgeInsets.only(left: 21.h),
                          child: Row(
                            children: [
                              CustomImageView(
                                imagePath: ImageConstant.imgRiImageFill,
                                height: 24.adaptSize,
                                width: 24.adaptSize,
                              ),
                              Padding(
                                padding: EdgeInsets.only(
                                  left: 10.h,
                                  top: 4.v,
                                  bottom: 2.v,
                                ),
                                child: Text(
                                  "Add image or video",
                                  style: CustomTextStyles.bodyMediumPrimary,
                                ),
                              ),
                            ],
                          ),
                        ),
                        SizedBox(height: 29.v),
                        CustomImageView(
                          imagePath: ImageConstant.imgRectangle402,
                          height: 45.adaptSize,
                          width: 45.adaptSize,
                          margin: EdgeInsets.only(left: 11.h),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: _buildSavePoll(context),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 37.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgArrowDown,
        margin: EdgeInsets.only(
          left: 13.h,
          top: 29.v,
          bottom: 14.v,
        ),
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "Edit poll",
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
  Widget _buildInputWithLabel(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Poll question",
          style: theme.textTheme.titleSmall,
        ),
        SizedBox(height: 6.v),
        CustomTextFormField(
          controller: inputController,
          hintText: "Whats the best programming language",
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.h,
            vertical: 15.v,
          ),
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildInputWithLabel1(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Option 1",
          style: theme.textTheme.titleSmall,
        ),
        SizedBox(height: 6.v),
        CustomTextFormField(
          controller: inputController1,
          hintText: "Java",
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.h,
            vertical: 15.v,
          ),
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildInputWithLabel2(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Option 2",
          style: theme.textTheme.titleSmall,
        ),
        SizedBox(height: 6.v),
        CustomTextFormField(
          controller: inputController2,
          hintText: "CSS",
          textInputAction: TextInputAction.done,
          contentPadding: EdgeInsets.symmetric(
            horizontal: 14.h,
            vertical: 15.v,
          ),
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildInputWithLabel3(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Poll duration",
          style: theme.textTheme.titleSmall,
        ),
        SizedBox(height: 7.v),
        CustomDropDown(
          icon: Container(
            margin: EdgeInsets.fromLTRB(30.h, 14.v, 14.h, 14.v),
            child: CustomImageView(
              imagePath: ImageConstant.imgArrowdownErrorcontainer,
              height: 16.adaptSize,
              width: 16.adaptSize,
            ),
          ),
          hintText: "24 hours",
          items: dropdownItemList,
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildInputWithLabel4(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Poll type",
          style: theme.textTheme.titleSmall,
        ),
        SizedBox(height: 6.v),
        CustomDropDown(
          icon: Container(
            margin: EdgeInsets.fromLTRB(30.h, 14.v, 14.h, 14.v),
            child: CustomImageView(
              imagePath: ImageConstant.imgArrowdownErrorcontainer,
              height: 16.adaptSize,
              width: 16.adaptSize,
            ),
          ),
          hintText: "Free",
          items: dropdownItemList1,
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildSavePoll(BuildContext context) {
    return CustomElevatedButton(
      text: "Save poll",
      margin: EdgeInsets.only(
        left: 17.h,
        right: 19.h,
        bottom: 54.v,
      ),
      buttonStyle: CustomButtonStyles.fillPrimary,
      buttonTextStyle: CustomTextStyles.bodyMediumOnErrorContainer,
    );
  }
}
