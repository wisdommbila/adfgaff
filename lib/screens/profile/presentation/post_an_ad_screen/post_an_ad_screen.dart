// import 'package:twogeda/core/app_export.dart';
//
// import '../../../../widgets/custom_text_form_field.dart';
// import '../post_an_ad_screen/widgets/hours_item_widget.dart';
// import 'package:flutter/material.dart';
//
// // ignore_for_file: must_be_immutable
// class PostAnAdScreen extends StatelessWidget {
//   PostAnAdScreen({super.key});
//
//   TextEditingController inputFieldController = TextEditingController();
//
//   List<String> dropdownItemList = ["Item One", "Item Two", "Item Three"];
//
//   TextEditingController inputFieldController1 = TextEditingController();
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//         child: Scaffold(
//             resizeToAvoidBottomInset: false,
//             appBar: _buildAppBar(context),
//             body: SizedBox(
//                 width: SizeUtils.width,
//                 child: SingleChildScrollView(
//                     padding: EdgeInsets.only(top: 14.v),
//                     child: Container(
//                         margin: EdgeInsets.only(bottom: 5.v),
//                         padding: EdgeInsets.symmetric(horizontal: 14.h),
//                         child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               _buildTwentyEight(context),
//                               SizedBox(height: 18.v),
//                               Padding(
//                                   padding: EdgeInsets.only(left: 7.h),
//                                   child: Text("Advert information",
//                                       style:
//                                           CustomTextStyles.titleMediumGray800)),
//                               SizedBox(height: 9.v),
//                               _buildInputField(context),
//                               SizedBox(height: 3.v),
//                               Padding(
//                                   padding: EdgeInsets.only(left: 7.h),
//                                   child: Text(
//                                       "*This will not be visible to others",
//                                       style: CustomTextStyles
//                                           .bodySmallBlack90004_1)),
//                               SizedBox(height: 16.v),
//                               Padding(
//                                   padding:
//                                       EdgeInsets.symmetric(horizontal: 7.h),
//                                   child: CustomDropDown(
//                                       icon: Container(
//                                           margin: EdgeInsets.fromLTRB(
//                                               30.h, 15.v, 18.h, 16.v),
//                                           child: CustomImageView(
//                                               imagePath: ImageConstant
//                                                   .imgArrowdownBlack900041,
//                                               height: 21.adaptSize,
//                                               width: 21.adaptSize)),
//                                       hintText: "Select Advert Category",
//                                       hintStyle: CustomTextStyles
//                                           .bodyMediumBlack90004Light,
//                                       items: dropdownItemList,
//                                       borderDecoration:
//                                           DropDownStyleHelper.outlineGrayF)),
//                               SizedBox(height: 30.v),
//                               Padding(
//                                   padding: EdgeInsets.only(left: 7.h),
//                                   child: Text("Duration",
//                                       style:
//                                           CustomTextStyles.titleMediumGray800)),
//                               SizedBox(height: 16.v),
//                               _buildHours(context),
//                               SizedBox(height: 24.v),
//                               Padding(
//                                   padding: EdgeInsets.only(left: 7.h),
//                                   child: Text("Set Custom Duration",
//                                       style:
//                                           CustomTextStyles.titleSmallGray800)),
//                               SizedBox(height: 2.v),
//                               Padding(
//                                   padding: EdgeInsets.only(left: 7.h),
//                                   child: RichText(
//                                       text: TextSpan(children: [
//                                         TextSpan(
//                                             text: "01-01-2023 ",
//                                             style: CustomTextStyles
//                                                 .bodyMediumff3b3740),
//                                         TextSpan(
//                                             text: "to 25-04-2023",
//                                             style: CustomTextStyles
//                                                 .bodyMedium663b3740)
//                                       ]),
//                                       textAlign: TextAlign.left)),
//                               SizedBox(height: 26.v),
//                               Padding(
//                                   padding: EdgeInsets.only(left: 7.h),
//                                   child: Text("Upload advert image",
//                                       style:
//                                           CustomTextStyles.titleSmallGray800)),
//                               SizedBox(height: 4.v),
//                               Padding(
//                                   padding: EdgeInsets.only(left: 7.h),
//                                   child: Row(children: [
//                                     _buildSelectFile(context),
//                                     Opacity(
//                                         opacity: 0.4,
//                                         child: Padding(
//                                             padding: EdgeInsets.only(
//                                                 left: 8.h,
//                                                 top: 8.v,
//                                                 bottom: 8.v),
//                                             child: Text("filename.jpg",
//                                                 style: CustomTextStyles
//                                                     .bodyMediumGray800Light)))
//                                   ])),
//                               SizedBox(height: 27.v),
//                               _buildInputField1(context),
//                               SizedBox(height: 27.v),
//                               _buildPreviewCost(context)
//                             ]))))));
//   }
//
//   /// Section Widget
//   PreferredSizeWidget _buildAppBar(BuildContext context) {
//     return CustomAppBar(
//         leadingWidth: 43.h,
//         leading: AppbarLeadingImage(
//             imagePath: ImageConstant.imgArrowDownBlack9000426x25,
//             margin: EdgeInsets.only(left: 18.h, top: 30.v, bottom: 17.v)),
//         centerTitle: true,
//         title: AppbarSubtitle(text: "Post an Advert"),
//         styleType: Style.bgShadow);
//   }
//
//   /// Section Widget
//   Widget _buildTwentyEight(BuildContext context) {
//     return Container(
//         margin: EdgeInsets.only(left: 4.h),
//         padding: EdgeInsets.symmetric(horizontal: 6.h, vertical: 12.v),
//         decoration: AppDecoration.outlineDeepPurpleA
//             .copyWith(borderRadius: BorderRadiusStyle.circleBorder21),
//         child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
//           Container(
//               height: 34.adaptSize,
//               width: 34.adaptSize,
//               margin: EdgeInsets.only(top: 2.v),
//               child: Stack(alignment: Alignment.centerLeft, children: [
//                 CustomImageView(
//                     imagePath: ImageConstant.imgStar13,
//                     height: 34.adaptSize,
//                     width: 34.adaptSize,
//                     alignment: Alignment.center),
//                 CustomImageView(
//                     imagePath: ImageConstant.imgMaximize,
//                     height: 22.adaptSize,
//                     width: 22.adaptSize,
//                     alignment: Alignment.centerLeft,
//                     margin: EdgeInsets.only(left: 5.h))
//               ])),
//           Expanded(
//               child: Container(
//                   width: 279.h,
//                   margin: EdgeInsets.only(left: 8.h, top: 2.v),
//                   child: Text(
//                       "Reach out to World Audience in Large Numbers\nwhile you Pay Less.",
//                       maxLines: 2,
//                       overflow: TextOverflow.ellipsis,
//                       style: CustomTextStyles.bodyMediumWhiteA700)))
//         ]));
//   }
//
//   /// Section Widget
//   Widget _buildInputField(BuildContext context) {
//     return Padding(
//         padding: EdgeInsets.symmetric(horizontal: 7.h),
//         child: CustomTextFormField(
//             controller: inputFieldController,
//             hintText: "Advert Title",
//             hintStyle: CustomTextStyles.bodyMediumBlack90004Light,
//             borderDecoration: TextFormFieldStyleHelper.outlineGrayFTL8,
//             filled: true,
//             fillColor: appTheme.gray4000c));
//   }
//
//   /// Section Widget
//   Widget _buildHours(BuildContext context) {
//     return Padding(
//         padding: EdgeInsets.only(left: 7.h),
//         child: Wrap(
//             runSpacing: 33.51.v,
//             spacing: 33.51.h,
//             children: List<Widget>.generate(8, (index) => const HoursItemWidget())));
//   }
//
//   /// Section Widget
//   Widget _buildSelectFile(BuildContext context) {
//     return CustomElevatedButton(
//         height: 34.v,
//         width: 141.h,
//         text: "Select file",
//         leftIcon: Container(
//             margin: EdgeInsets.only(right: 5.h),
//             child: CustomImageView(
//                 imagePath: ImageConstant.imgCamera,
//                 height: 25.adaptSize,
//                 width: 25.adaptSize)),
//         buttonStyle: CustomButtonStyles.fillBlack,
//         buttonTextStyle: CustomTextStyles.bodyMediumWhiteA700_1);
//   }
//
//   /// Section Widget
//   Widget _buildInputField1(BuildContext context) {
//     return Padding(
//         padding: EdgeInsets.symmetric(horizontal: 7.h),
//         child: CustomTextFormField(
//             controller: inputFieldController1,
//             hintText: "Add a note(optional)",
//             hintStyle: CustomTextStyles.bodyMediumBlack90004Light,
//             textInputAction: TextInputAction.done,
//             maxLines: 4,
//             borderDecoration: TextFormFieldStyleHelper.outlineGrayFTL81));
//   }
//
//   /// Section Widget
//   Widget _buildPreviewCost(BuildContext context) {
//     return CustomElevatedButton(
//         text: "Preview cost",
//         margin: EdgeInsets.symmetric(horizontal: 5.h),
//         buttonStyle: CustomButtonStyles.fillYellow,
//         onPressed: () {
//           onTapPreviewCost(context);
//         });
//   }
//
//   /// Navigates to the advertPreviewScreen when the action is triggered.
//   onTapPreviewCost(BuildContext context) {
//     // Navigator.pushNamed(context, AppRoutes.advertPreviewScreen);
//   }
// }
