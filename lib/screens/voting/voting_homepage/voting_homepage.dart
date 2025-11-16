import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../widgets/SideBar/bloc_navigation/navigation_bloc.dart';
import '../../../widgets/admob_widget.dart';
import '../../../widgets/adverts_widget.dart';
import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/custom_icon_button.dart';
import '../cast_vote_screen/cast_vote_screen.dart';
import '../my_polls_screen/my_polls_screen.dart';

class VotingHomepage extends StatelessWidget {
  const VotingHomepage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: double.maxFinite,
          child: Column(
            children: [
              SizedBox(height: 22.v),
              Expanded(
                child: SingleChildScrollView(
                  child: _buildSelectOption(context),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 53.h,
      leading: AppbarLeadingImage(
        onTap: () {
          final navigationBloc = BlocProvider.of<NavigationBloc>(context);
          navigationBloc
              .add(NavigationEvents.HomePageClickedEvent);
        },
        imagePath: ImageConstant.imgFrame236,
        margin: EdgeInsets.only(left: 13.h, top: 21.v, bottom: 6.v),
      ),
      centerTitle: true,
      title: const AppbarTitle(text: "Voting"),
      // actions: [
      //   AppbarTrailingImage(
      //     imagePath: ImageConstant.imgIonNotifications,
      //     margin: EdgeInsets.fromLTRB(13.h, 29.v, 13.h, 14.v),
      //     onTap: () => _onTapIonNotifications(context),
      //   ),
      // ],
      styleType: Style.bgOutline_1,
    );
  }

  Widget _buildSelectOption(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 5.v),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 30.v,
          ),
          Padding(
            padding: EdgeInsets.only(left: 13.h),
            child: Text(
              "Hello",
              style: theme.textTheme.titleLarge,
            ),
          ),
          SizedBox(height: 3.v),
          Padding(
            padding: EdgeInsets.only(left: 13.h),
            child: Text(
              "What you want to do today?",
              style: theme.textTheme.titleMedium,
            ),
          ),
          // SizedBox(height: 8.v),
          // MyBannerAdWidget(
          //   adSize: AdSize.largeBanner,
          // ),
          SizedBox(height: 26.v),
          _buildCreatePollButton(context),
          SizedBox(height: 36.v),
          _buildCastVoteButton(context),
        ],
      ),
    );
  }

  Widget _buildHeaderSection() {
    return SizedBox(
      height: 65.v,
      width: 363.h,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          // Align(
          //   alignment: Alignment.topLeft,
          //   child: CustomIconButton(
          //     height: 41.v,
          //     width: 35.h,
          //     padding: EdgeInsets.all(4.h),
          //     alignment: Alignment.topLeft,
          //     child: CustomImageView(
          //       imagePath: ImageConstant.imgArrowRight,
          //     ),
          //   ),
          // ),
          Align(
            alignment: Alignment.bottomCenter,
            child: _buildHeaderImage(),
          ),
        ],
      ),
    );
  }

  Widget _buildHeaderImage() {
    return SizedBox(
      height: 58.v,
      width: 349.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgEasterSales01v3,
            height: 58.v,
            width: 340.h,
            alignment: Alignment.center,
          ),
          CustomImageView(
            imagePath: ImageConstant.imgImages12,
            height: 58.v,
            width: 349.h,
            alignment: Alignment.center,
          ),
        ],
      ),
    );
  }

  Widget _buildCreatePollButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _onTapCreatePoll(context),
      child: Padding(
        padding: EdgeInsets.only(left: 23.h, right: 30.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgBxPoll,
              height: 38.adaptSize,
              width: 38.adaptSize,
            ),
            Padding(
              padding: EdgeInsets.only(left: 10.h, top: 11.v, bottom: 10.v),
              child: Text(
                "Create poll",
                style: CustomTextStyles.labelLargeRobotoErrorContainer,
              ),
            ),
            const Spacer(),
            Padding(
              padding: EdgeInsets.symmetric(vertical: 6.v),
              child: CustomIconButton(
                height: 26.adaptSize,
                width: 26.adaptSize,
                padding: EdgeInsets.all(5.h),
                decoration: IconButtonStyleHelper.fillBlueGray,
                child: CustomImageView(
                  imagePath: ImageConstant.imgVector,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCastVoteButton(BuildContext context) {
    return GestureDetector(
      onTap: () => _onTapCastVote(context),
      child: Padding(
        padding: EdgeInsets.only(left: 23.h, right: 30.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            CustomImageView(
              imagePath: ImageConstant.imgGameIconsVote,
              height: 38.adaptSize,
              width: 38.adaptSize,
            ),
            Padding(
              padding: EdgeInsets.only(left: 10.h, top: 10.v, bottom: 11.v),
              child: Text(
                "Cast vote",
                style: CustomTextStyles.labelLargeRobotoErrorContainer,
              ),
            ),
            // const Spacer(),
            // CustomElevatedButton(
            //   height: 31.v,
            //   width: 77.h,
            //   text: "25 new polls",
            //   margin: EdgeInsets.symmetric(vertical: 3.v),
            //   buttonStyle: CustomButtonStyles.fillPrimaryContainer,
            //   buttonTextStyle: CustomTextStyles.bodySmallOnErrorContainer10,
            // ),
          ],
        ),
      ),
    );
  }

  Widget _buildBottomNavigationBar(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 127.h, right: 127.h, bottom: 10.v),
      decoration: AppDecoration.fillOnErrorContainer,
      child: Divider(color: appTheme.black900),
    );
  }

  void _onTapIonNotifications(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.notificationsScreen);
  }

  void _onTapCreatePoll(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return const MyPollsScreen();
    }));
    //Navigator.pushNamed(context, AppRoutes.pollsHomeTabContainerScreen);
  }

  void _onTapCastVote(BuildContext context) {
    Navigator.push(context, MaterialPageRoute(builder: (context) {
      return const CastVoteScreen();
    }));
    // Navigator.pushNamed(context, AppRoutes.pollsHomeThreeTabContainerScreen);
  }
}
