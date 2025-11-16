// import 'package:flutter/material.dart';
//
// class AppNavigationScreen extends StatelessWidget {
//   const AppNavigationScreen({Key? key})
//       : super(
//           key: key,
//         );
//
//   @override
//   Widget build(BuildContext context) {
//     return SafeArea(
//       child: Scaffold(
//         backgroundColor: const Color(0XFFFFFFFF),
//         body: SizedBox(
//           width: double.maxFinite,
//           child: Column(
//             children: [
//               _buildAppNavigation(context),
//               Expanded(
//                 child: SingleChildScrollView(
//                   child: Container(
//                     decoration: const BoxDecoration(
//                       color: Color(0XFFFFFFFF),
//                     ),
//                     child: Column(
//                       children: [
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Sucessful One",
//                           onTapScreenTitle: (){
//                             //AppRoutes.sucessfulOneScreen
//                           },
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Sucessful",
//                           onTapScreenTitle: (){
//                             //AppRoutes.sucessfulScreen
//                           },
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Rewards",
//                           onTapScreenTitle: (){
//                             //AppRoutes.rewardsScreen
//                           },
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "referral One",
//                           onTapScreenTitle: () {
//                             //AppRoutes.referralOneScreen
//                           },
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "referral",
//                           onTapScreenTitle: () {},
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "No Buz",
//                           onTapScreenTitle: () {
//                               //onTapScreenTitle(context, AppRoutes.noBuzScreen,
//                               },
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Manage Businesses",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.manageBusinessesScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Change password",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.changePasswordScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Verification",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.verificationScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Saved Posts",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.savedPostsScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Manage Ads",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.manageAdsScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Manage Ads One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.manageAdsOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Advert Policy",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.advertPolicyScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Post an ad",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.postAnAdScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Advert preview",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.advertPreviewScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Settings",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.settingsScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Edit profile info",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.editProfileInfoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Privacy and security",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.privacyAndSecurityScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Privacy and security/Account privacy",
//                           onTapScreenTitle: () => onTapScreenTitle(context,
//                               AppRoutes.privacyAndSecurityAccountPrivacyScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Privacy and security/password One",
//                           onTapScreenTitle: () => onTapScreenTitle(context,
//                               AppRoutes.privacyAndSecurityPasswordOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Privacy and security/password",
//                           onTapScreenTitle: () => onTapScreenTitle(context,
//                               AppRoutes.privacyAndSecurityPasswordScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Privacy and security/password/2FA",
//                           onTapScreenTitle: () => onTapScreenTitle(context,
//                               AppRoutes.privacyAndSecurityPassword2faScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle:
//                               "Privacy and security/password/Account recovery",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context,
//                               AppRoutes
//                                   .privacyAndSecurityPasswordAccountRecoveryScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "General settings",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.generalSettingsScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "General settings Four",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.generalSettingsFourScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "General settings One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.generalSettingsOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "General settings Two",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.generalSettingsTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "General settings Three",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.generalSettingsThreeScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Side menu",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.sideMenuScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Business profile",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.businessProfileScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "DP",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.dpScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Notifications",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.notificationsScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Notifications Two",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.notificationsTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Notifications One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.notificationsOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Notifications Three",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.notificationsThreeScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Notifications Four",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.notificationsFourScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Phone IMEI/serial number",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.phoneImeiSerialNumberScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Phone IMEI ",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.phoneImeiScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Add new",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.addNewScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Serial number",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.serialNumberScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Confirmation",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.confirmationScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "App feature",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.appFeatureScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Chats",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.chatsScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Blocked users",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.blockedUsersScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Commerce",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.commerceScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Commerce Four",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.commerceFourScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Commerce Two",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.commerceTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Commerce Three",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.commerceThreeScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Commerce Five",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.commerceFiveScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Commerce One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.commerceOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tickets One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.ticketsOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tickets Five",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.ticketsFiveScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tickets Four",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.ticketsFourScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tickets Three",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.ticketsThreeScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tickets Two",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.ticketsTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tickets",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.ticketsScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Livestreaming Two",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.livestreamingTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Livestreaming",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.livestreamingScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Livestreaming One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.livestreamingOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Stereo",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.stereoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Stereo One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.stereoOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Stereo Two",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.stereoTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tv",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.tvScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tv Two",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.tvTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Tv One",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.tvOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Upload",
//                           onTapScreenTitle: () =>
//                               onTapScreenTitle(context, AppRoutes.uploadScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Upload Two",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.uploadTwoScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Upload One",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.uploadOneScreen),
//                         ),
//                         _buildScreenTitle(
//                           context,
//                           screenTitle: "Account deactivation",
//                           onTapScreenTitle: () => onTapScreenTitle(
//                               context, AppRoutes.accountDeactivationScreen),
//                         ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
//
//   /// Section Widget
//   Widget _buildAppNavigation(BuildContext context) {
//     return Container(
//       decoration: const BoxDecoration(
//         color: Color(0XFFFFFFFF),
//       ),
//       child: Column(
//         children: [
//           SizedBox(height: 10.v),
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: EdgeInsets.symmetric(horizontal: 20.h),
//               child: Text(
//                 "App Navigation",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: const Color(0XFF000000),
//                   fontSize: 20.fSize,
//                   fontFamily: 'Roboto',
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 10.v),
//           Align(
//             alignment: Alignment.centerLeft,
//             child: Padding(
//               padding: EdgeInsets.only(left: 20.h),
//               child: Text(
//                 "Check your app's UI from the below demo screens of your app.",
//                 textAlign: TextAlign.center,
//                 style: TextStyle(
//                   color: const Color(0XFF888888),
//                   fontSize: 16.fSize,
//                   fontFamily: 'Roboto',
//                   fontWeight: FontWeight.w400,
//                 ),
//               ),
//             ),
//           ),
//           SizedBox(height: 5.v),
//           Divider(
//             height: 1.v,
//             thickness: 1.v,
//             color: const Color(0XFF000000),
//           ),
//         ],
//       ),
//     );
//   }
//
//   /// Common widget
//   Widget _buildScreenTitle(
//     BuildContext context, {
//     required String screenTitle,
//     Function? onTapScreenTitle,
//   }) {
//     return GestureDetector(
//       onTap: () {
//         onTapScreenTitle?.call();
//       },
//       child: Container(
//         decoration: const BoxDecoration(
//           color: Color(0XFFFFFFFF),
//         ),
//         child: Column(
//           children: [
//             SizedBox(height: 10.v),
//             Align(
//               alignment: Alignment.centerLeft,
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: 20.h),
//                 child: Text(
//                   screenTitle,
//                   textAlign: TextAlign.center,
//                   style: TextStyle(
//                     color: const Color(0XFF000000),
//                     fontSize: 20.fSize,
//                     fontFamily: 'Roboto',
//                     fontWeight: FontWeight.w400,
//                   ),
//                 ),
//               ),
//             ),
//             SizedBox(height: 10.v),
//             SizedBox(height: 5.v),
//             Divider(
//               height: 1.v,
//               thickness: 1.v,
//               color: const Color(0XFF888888),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   /// Common click event
//   void onTapScreenTitle(
//     BuildContext context,
//     String routeName,
//   ) {
//     Navigator.pushNamed(context, routeName);
//   }
// }
