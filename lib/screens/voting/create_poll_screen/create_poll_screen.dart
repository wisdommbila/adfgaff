// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:twogeda/core/app_export.dart';
// import 'package:repository/polls/polls.dart';
// import 'package:motion_toast/motion_toast.dart';
//
// import '../../../widgets/app_bar/appbar_title.dart';
// import '../../../widgets/app_bar/appbar_trailing_image.dart';
// import '../../../widgets/app_bar/custom_app_bar.dart';
// import '../../../widgets/custom_elevated_button.dart';
// import '../../../widgets/custom_icon_button.dart';
// import '../../../widgets/custom_text_form_field.dart';
//
// class CreatePollScreen extends StatefulWidget {
//   CreatePollScreen({Key? key}) : super(key: key);
//
//   @override
//   State<CreatePollScreen> createState() => _CreatePollScreenState();
// }
//
// class _CreatePollScreenState extends State<CreatePollScreen> {
//   final TextEditingController _inputController = TextEditingController();
//
//   final TextEditingController _inputController1 = TextEditingController();
//
//   final TextEditingController _inputController2 = TextEditingController();
//
//   final List<String> _dropdownItemList = [
//     "Item One",
//     "Item Two",
//     "Item Three",
//   ];
//
//   bool isLoading = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         resizeToAvoidBottomInset: false,
//         appBar: _buildAppBar(context),
//         body: BlocListener<PollsBloc, PollsState>(
//           listener: (context, state){
//             if(state is PollsCreatedState){
//               setState(() {
//                 isLoading = false;
//               });
//               MotionToast.success(
//                 title:  const Text("SUCCESS"),
//                 description:  const Text("Poll created successfully"),
//               ).show(context);
//             } else if (state is PollsErrorState){
//               setState(() {
//                 isLoading = false;
//               });
//               MotionToast.error(
//                 title:  const Text("SUCCESS"),
//                 description:  const Text("Poll created successfully"),
//               ).show(context);
//             }
//           },
//           child: SizedBox(
//             width: double.maxFinite,
//             child: Column(
//               children: [
//                 SizedBox(height: 20.v),
//                 Expanded(
//                   child: SingleChildScrollView(
//                     child: Padding(
//                       padding: EdgeInsets.only(bottom: 5.v),
//                       child: Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           _buildInputSection(context),
//                           SizedBox(height: 29.v),
//                           CustomImageView(
//                             imagePath: ImageConstant.imgRectangle402,
//                             height: 45.adaptSize,
//                             width: 45.adaptSize,
//                             margin: EdgeInsets.only(left: 11.h),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//         bottomNavigationBar: _buildCreatePollButton(context),
//       ),
//     );
//   }
//
//   PreferredSizeWidget _buildAppBar(BuildContext context) {
//     return CustomAppBar(
//       leadingWidth: 37.h,
//       leading: AppbarLeadingImage(
//         imagePath: ImageConstant.imgArrowDown,
//         margin: EdgeInsets.only(
//           left: 13.h,
//           top: 29.v,
//           bottom: 14.v,
//         ),
//       ),
//       centerTitle: true,
//       title: AppbarTitle(
//         text: "Create poll",
//       ),
//       actions: [
//         AppbarTrailingImage(
//           imagePath: ImageConstant.imgFrame236,
//           margin: EdgeInsets.fromLTRB(13.h, 21.v, 13.h, 6.v),
//         ),
//       ],
//       styleType: Style.bgOutline_1,
//     );
//   }
//
//   Widget _buildInputSection(BuildContext context) {
//     return SizedBox(
//       height: 497.v,
//       width: 362.h,
//       child: Stack(
//         alignment: Alignment.topLeft,
//         children: [
//           Align(
//             alignment: Alignment.center,
//             child: SingleChildScrollView(
//               padding: EdgeInsets.only(left: 11.h),
//               child: Column(
//                 mainAxisSize: MainAxisSize.min,
//                 children: [
//                   _buildInputWithLabel(
//                     context,
//                     "Poll question",
//                     "Enter your question",
//                     _inputController,
//                   ),
//                   SizedBox(height: 18.v),
//                   _buildInputWithLabel(
//                     context,
//                     "Option 1",
//                     "Type option",
//                     _inputController1,
//                   ),
//                   SizedBox(height: 18.v),
//                   _buildInputWithLabel(
//                     context,
//                     "Option 2",
//                     "Type option",
//                     _inputController2,
//                     textInputAction: TextInputAction.done,
//                   ),
//                   SizedBox(height: 18.v),
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.end,
//                       children: [
//                         CustomImageView(
//                           imagePath: ImageConstant.imgGridiconsAdd,
//                           height: 16.adaptSize,
//                           width: 16.adaptSize,
//                           margin: EdgeInsets.only(bottom: 1.v),
//                         ),
//                         Padding(
//                           padding: EdgeInsets.only(left: 5.h),
//                           child: Text(
//                             "Add option",
//                             style: CustomTextStyles.titleSmallPrimary,
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   SizedBox(height: 17.v),
//                   _buildDropdownWithLabel(
//                     context,
//                     "Poll duration",
//                     "Select one",
//                     _dropdownItemList,
//                   ),
//                   SizedBox(height: 18.v),
//                   _buildDropdownWithLabel(
//                     context,
//                     "Poll type",
//                     "Select one",
//                     _dropdownItemList,
//                   ),
//                   SizedBox(height: 26.v),
//                   Align(
//                     alignment: Alignment.centerLeft,
//                     child: Padding(
//                       padding: EdgeInsets.only(left: 10.h),
//                       child: Row(
//                         children: [
//                           CustomImageView(
//                             imagePath: ImageConstant.imgRiImageFill,
//                             height: 24.adaptSize,
//                             width: 24.adaptSize,
//                           ),
//                           Padding(
//                             padding: EdgeInsets.only(
//                               left: 10.h,
//                               top: 4.v,
//                               bottom: 2.v,
//                             ),
//                             child: Text(
//                               "Add image or video",
//                               style: CustomTextStyles.bodyMediumPrimary,
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(top: 47.v),
//             child: CustomIconButton(
//               height: 41.v,
//               width: 35.h,
//               padding: EdgeInsets.all(4.h),
//               alignment: Alignment.topLeft,
//               child: CustomImageView(
//                 imagePath: ImageConstant.imgArrowRight,
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   Widget _buildInputWithLabel(
//     BuildContext context,
//     String labelText,
//     String hintText,
//     TextEditingController controller, {
//     TextInputAction textInputAction = TextInputAction.next,
//   }) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           labelText,
//           style: theme.textTheme.titleSmall,
//         ),
//         SizedBox(height: 6.v),
//         CustomTextFormField(
//           controller: controller,
//           hintText: hintText,
//           textInputAction: textInputAction,
//           contentPadding: EdgeInsets.symmetric(
//             horizontal: 14.h,
//             vertical: 15.v,
//           ),
//         ),
//       ],
//     );
//   }
//
//   Widget _buildDropdownWithLabel(
//     BuildContext context,
//     String labelText,
//     String hintText,
//     List<String> items,
//   ) {
//     return Column(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         Text(
//           labelText,
//           style: theme.textTheme.titleSmall,
//         ),
//         SizedBox(height: 7.v),
//         CustomDropDown(
//           icon: Container(
//             margin: EdgeInsets.fromLTRB(
//               30.h,
//               14.v,
//               14.h,
//               14.v,
//             ),
//             child: CustomImageView(
//               imagePath: ImageConstant.imgArrowdownErrorcontainer,
//               height: 16.adaptSize,
//               width: 16.adaptSize,
//             ),
//           ),
//           hintText: hintText,
//           items: items,
//         ),
//       ],
//     );
//   }
//
//   Widget _buildCreatePollButton(BuildContext context) {
//     return CustomElevatedButton(
//       width: 211.h,
//       text: "Create poll",
//       margin: EdgeInsets.only(
//         left: 82.h,
//         right: 82.h,
//         bottom: 51.v,
//       ),
//       buttonStyle: CustomButtonStyles.fillPrimary,
//       buttonTextStyle: CustomTextStyles.bodyMediumOnErrorContainer,
//     );
//   }
// }
