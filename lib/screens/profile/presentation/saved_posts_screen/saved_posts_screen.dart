// import 'package:flutter/material.dart';
// import 'package:twogeda/core/app_export.dart';
//
// class SavedPostsScreen extends StatelessWidget {
//   const SavedPostsScreen({Key? key})
//       : super(
//           key: key,
//         );
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: appTheme.gray200,
//         appBar: _buildAppBar(context),
//         body: SizedBox(
//           width: SizeUtils.width,
//           child: SingleChildScrollView(
//             padding: EdgeInsets.only(top: 25.v),
//             child: Padding(
//               padding: EdgeInsets.only(bottom: 5.v),
//               child: Column(
//                 children: [
//                   _buildBygoneShared(context),
//                   _buildSalemLawal(context),
//                   SizedBox(height: 23.v),
//                   _buildJoeBiden(context),
//                 ],
//               ),
//             ),
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Section Widget
//   PreferredSizeWidget _buildAppBar(BuildContext context) {
//     return CustomAppBar(
//       leadingWidth: 43.h,
//       leading: AppbarLeadingImage(
//         imagePath: ImageConstant.imgArrowDownBlack9000426x25,
//         margin: EdgeInsets.only(
//           left: 18.h,
//           top: 35.v,
//           bottom: 12.v,
//         ),
//       ),
//       centerTitle: true,
//       title: AppbarSubtitle(
//         text: "Saved posts",
//         margin: EdgeInsets.only(
//           top: 37.v,
//           bottom: 15.v,
//         ),
//       ),
//       actions: [
//         Container(
//           height: 30.adaptSize,
//           width: 30.adaptSize,
//           margin: EdgeInsets.fromLTRB(26.h, 26.v, 26.h, 17.v),
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               CustomImageView(
//                 imagePath: ImageConstant.imgStar130x30,
//                 height: 30.adaptSize,
//                 width: 30.adaptSize,
//                 alignment: Alignment.center,
//               ),
//               CustomImageView(
//                 imagePath: ImageConstant.imgCheckCircle,
//                 height: 17.adaptSize,
//                 width: 17.adaptSize,
//                 alignment: Alignment.center,
//                 margin: EdgeInsets.all(6.h),
//               ),
//             ],
//           ),
//         ),
//       ],
//       styleType: Style.bgShadow,
//     );
//   }
//
//   /// Section Widget
//   Widget _buildBygoneShared(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.symmetric(horizontal: 11.h),
//       padding: EdgeInsets.symmetric(
//         horizontal: 19.h,
//         vertical: 7.v,
//       ),
//       decoration: AppDecoration.fillPrimary.copyWith(
//         borderRadius: BorderRadiusStyle.customBorderTL20,
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           Padding(
//             padding: EdgeInsets.only(bottom: 2.v),
//             child: RichText(
//               text: TextSpan(
//                 children: [
//                   TextSpan(
//                     text: "Bygone",
//                     style: CustomTextStyles.labelLargeffffffff,
//                   ),
//                   TextSpan(
//                     text: " ",
//                   ),
//                   TextSpan(
//                     text: "shared",
//                     style: CustomTextStyles.bodySmallffdbafff,
//                   ),
//                 ],
//               ),
//               textAlign: TextAlign.left,
//             ),
//           ),
//           Padding(
//             padding: EdgeInsets.only(bottom: 2.v),
//             child: Text(
//               "1 min ago",
//               style: CustomTextStyles.bodySmallWhiteA700,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// Section Widget
//   Widget _buildSalemLawal(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(left: 3.h),
//       padding: EdgeInsets.symmetric(
//         horizontal: 15.h,
//         vertical: 9.v,
//       ),
//       decoration: AppDecoration.fillWhiteA,
//       child: Column(
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           SizedBox(height: 4.v),
//           Padding(
//             padding: EdgeInsets.only(left: 2.h),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.center,
//               children: [
//                 CustomImageView(
//                   imagePath: ImageConstant.imgEllipse1742x42,
//                   height: 42.adaptSize,
//                   width: 42.adaptSize,
//                   radius: BorderRadius.circular(
//                     21.h,
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(
//                     left: 8.h,
//                     top: 3.v,
//                     bottom: 3.v,
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text(
//                         "Salem Lawal",
//                         style: CustomTextStyles.titleMediumBlack90004Medium16,
//                       ),
//                       SizedBox(height: 2.v),
//                       Align(
//                         alignment: Alignment.center,
//                         child: Text(
//                           "Product designer",
//                           style: CustomTextStyles.bodySmallBlack9000412,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacer(),
//                 Padding(
//                   padding: EdgeInsets.only(
//                     top: 4.v,
//                     bottom: 23.v,
//                   ),
//                   child: Text(
//                     "30 Minutes ago",
//                     style: CustomTextStyles.bodySmallBlack90004,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 11.v),
//           Divider(
//             color: appTheme.black90004.withOpacity(0.2),
//           ),
//           SizedBox(height: 14.v),
//           SizedBox(
//             width: 324.h,
//             child: ReadMoreText(
//               "This is the Opportunity to Join the World Leading Tech Professionals in 2022. All you  need do is to register with the link below.........",
//               trimLines: 3,
//               colorClickableText: appTheme.black90004.withOpacity(0.3),
//               trimMode: TrimMode.Line,
//               trimCollapsedText: " Read more",
//               moreStyle: CustomTextStyles.bodyMediumBlack90004Light13.copyWith(
//                 height: 1.49,
//               ),
//               lessStyle: CustomTextStyles.bodyMediumBlack90004Light13.copyWith(
//                 height: 1.49,
//               ),
//             ),
//           ),
//           SizedBox(height: 10.v),
//           CustomImageView(
//             imagePath: ImageConstant.imgUnsplashSq5p00l7lxc,
//             height: 123.v,
//           ),
//           SizedBox(height: 13.v),
//           _buildFavorite(
//             context,
//             k: "3.2K",
//             oneHundredFifteen: "115",
//             k1: "1.3K",
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// Section Widget
//   Widget _buildJoeBiden(BuildContext context) {
//     return Container(
//       margin: EdgeInsets.only(left: 2.h),
//       padding: EdgeInsets.symmetric(
//         horizontal: 16.h,
//         vertical: 13.v,
//       ),
//       decoration: AppDecoration.fillWhiteA,
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         mainAxisAlignment: MainAxisAlignment.center,
//         children: [
//           Padding(
//             padding: EdgeInsets.only(
//               left: 2.h,
//               right: 1.h,
//             ),
//             child: Row(
//               children: [
//                 CustomImageView(
//                   imagePath: ImageConstant.imgEllipse1842x42,
//                   height: 42.adaptSize,
//                   width: 42.adaptSize,
//                   radius: BorderRadius.circular(
//                     21.h,
//                   ),
//                 ),
//                 Padding(
//                   padding: EdgeInsets.only(
//                     left: 8.h,
//                     top: 3.v,
//                     bottom: 4.v,
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Row(
//                         children: [
//                           Text(
//                             "Joe Biden",
//                             style:
//                                 CustomTextStyles.titleMediumBlack90004Medium16,
//                           ),
//                           CustomImageView(
//                             imagePath: ImageConstant.imgCheckmark,
//                             height: 18.adaptSize,
//                             width: 18.adaptSize,
//                             margin: EdgeInsets.only(left: 2.h),
//                           ),
//                         ],
//                       ),
//                       SizedBox(height: 1.v),
//                       Align(
//                         alignment: Alignment.center,
//                         child: Text(
//                           "46th US President",
//                           style: CustomTextStyles.bodySmallBlack9000412,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 Spacer(),
//                 Padding(
//                   padding: EdgeInsets.only(
//                     top: 4.v,
//                     bottom: 23.v,
//                   ),
//                   child: Text(
//                     "45 Minutes ago",
//                     style: CustomTextStyles.bodySmallBlack90004,
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 11.v),
//           Divider(
//             color: appTheme.black90004.withOpacity(0.2),
//             indent: 1.h,
//           ),
//           SizedBox(height: 14.v),
//           Container(
//             width: 313.h,
//             margin: EdgeInsets.only(left: 2.h),
//             child: ReadMoreText(
//               "On Monday, Arroyo groused to prime-time personality Laura Ingraham: “The turkey pardon had barely happened, Laura........",
//               trimLines: 3,
//               colorClickableText: appTheme.black90004.withOpacity(0.3),
//               trimMode: TrimMode.Line,
//               trimCollapsedText: " Read more",
//               moreStyle: CustomTextStyles.bodyMediumBlack90004Light13.copyWith(
//                 height: 1.49,
//               ),
//               lessStyle: CustomTextStyles.bodyMediumBlack90004Light13.copyWith(
//                 height: 1.49,
//               ),
//             ),
//           ),
//           SizedBox(height: 11.v),
//           CustomImageView(
//             imagePath: ImageConstant.imgUnsplashSq5p00l7lxc123x337,
//             height: 123.v,
//             margin: EdgeInsets.only(left: 2.h),
//           ),
//           SizedBox(height: 9.v),
//           Padding(
//             padding: EdgeInsets.symmetric(horizontal: 1.h),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 CustomImageView(
//                   imagePath: ImageConstant.imgUnsplashSq5p00l7lxc101x109,
//                   height: 101.v,
//                 ),
//                 SizedBox(
//                   height: 101.v,
//                   width: 109.h,
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       CustomImageView(
//                         imagePath: ImageConstant.imgUnsplashSq5p00l7lxc1,
//                         height: 101.v,
//                         alignment: Alignment.center,
//                       ),
//                       CustomIconButton(
//                         height: 24.adaptSize,
//                         width: 24.adaptSize,
//                         padding: EdgeInsets.all(3.h),
//                         decoration: IconButtonStyleHelper.fillDeepPurpleA,
//                         alignment: Alignment.center,
//                         child: CustomImageView(
//                           imagePath: ImageConstant.imgContrast,
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//                 SizedBox(
//                   height: 101.v,
//                   width: 109.h,
//                   child: Stack(
//                     alignment: Alignment.centerLeft,
//                     children: [
//                       CustomImageView(
//                         imagePath: ImageConstant.imgUnsplashSq5p00l7lxc,
//                         height: 101.v,
//                         alignment: Alignment.center,
//                       ),
//                       Align(
//                         alignment: Alignment.centerLeft,
//                         child: Padding(
//                           padding: EdgeInsets.only(left: 39.h),
//                           child: Text(
//                             "+2",
//                             style: CustomTextStyles.titleLargeWhiteA700,
//                           ),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           SizedBox(height: 18.v),
//           Padding(
//             padding: EdgeInsets.only(right: 1.h),
//             child: _buildFavorite(
//               context,
//               k: "3.2K",
//               oneHundredFifteen: "115",
//               k1: "1.3K",
//             ),
//           ),
//           SizedBox(height: 5.v),
//         ],
//       ),
//     );
//   }
//
//   /// Common widget
//   Widget _buildFavorite(
//     BuildContext context, {
//     required String k,
//     required String oneHundredFifteen,
//     required String k1,
//   }) {
//     return Row(
//       crossAxisAlignment: CrossAxisAlignment.start,
//       children: [
//         CustomImageView(
//           imagePath: ImageConstant.imgFavorite,
//           height: 28.adaptSize,
//           width: 28.adaptSize,
//           margin: EdgeInsets.only(
//             top: 1.v,
//             bottom: 3.v,
//           ),
//         ),
//         Padding(
//           padding: EdgeInsets.only(
//             left: 2.h,
//             top: 8.v,
//             bottom: 11.v,
//           ),
//           child: Text(
//             k,
//             style: theme.textTheme.bodySmall!.copyWith(
//               color: appTheme.black90004,
//             ),
//           ),
//         ),
//         Container(
//           height: 28.v,
//           width: 74.h,
//           margin: EdgeInsets.only(
//             left: 8.h,
//             top: 1.v,
//             bottom: 3.v,
//           ),
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               Align(
//                 alignment: Alignment.center,
//                 child: Row(
//                   mainAxisAlignment: MainAxisAlignment.center,
//                   children: [
//                     CustomImageView(
//                       imagePath: ImageConstant.imgBookmark,
//                       height: 28.adaptSize,
//                       width: 28.adaptSize,
//                     ),
//                     Padding(
//                       padding: EdgeInsets.only(
//                         left: 3.h,
//                         top: 7.v,
//                         bottom: 8.v,
//                       ),
//                       child: Text(
//                         oneHundredFifteen,
//                         style: theme.textTheme.bodySmall!.copyWith(
//                           color: appTheme.black90004,
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               CustomImageView(
//                 imagePath: ImageConstant.imgGroup177,
//                 height: 24.v,
//                 alignment: Alignment.center,
//               ),
//             ],
//           ),
//         ),
//         CustomImageView(
//           imagePath: ImageConstant.imgSend,
//           height: 28.adaptSize,
//           width: 28.adaptSize,
//           margin: EdgeInsets.only(
//             left: 8.h,
//             top: 1.v,
//             bottom: 3.v,
//           ),
//         ),
//         Padding(
//           padding: EdgeInsets.only(
//             left: 2.h,
//             top: 7.v,
//             bottom: 12.v,
//           ),
//           child: Text(
//             k1,
//             style: theme.textTheme.bodySmall!.copyWith(
//               color: appTheme.black90004,
//             ),
//           ),
//         ),
//         Spacer(),
//         CustomImageView(
//           imagePath: ImageConstant.imgSettingsBlack90004,
//           height: 32.adaptSize,
//           width: 32.adaptSize,
//         ),
//       ],
//     );
//   }
// }
