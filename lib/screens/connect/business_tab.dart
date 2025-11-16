import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:repository/connect/connect.dart';
import 'package:shimmer/shimmer.dart';

import '../../widgets/custom_icon_button.dart';
import '../../widgets/custom_text_form_field.dart';
import '../auth/token_manager.dart';
import '../home/widget/error_widget.dart';

class BusinessTab extends StatefulWidget {
  const BusinessTab({super.key});
  @override
  State<BusinessTab> createState() => _BusinessTabState();
}

class _BusinessTabState extends State<BusinessTab> {
  TextEditingController searchController = TextEditingController();
  @override
  void initState() {
    // TODO: implement initState
    getConnectBusinesses();
    super.initState();
  }

  void getConnectBusinesses() async {
    final connectBloc = BlocProvider.of<ConnectBloc>(context);
    final authToken = await TokenManager().getToken();
    connectBloc.add(FetchNearbyBusinesses(
      token: authToken!,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.maxFinite,
      height: SizeUtils.height * 0.66,
      child: BlocBuilder<ConnectBloc, ConnectState>(
        buildWhen: (prev, current) {
          return prev is FetchingNearbyBusinesses &&
                  current is NearbyBusinessesFetched ||
              prev is FetchingNearbyBusinesses && current is ConnectError ||
              current is FetchingNearbyBusinesses;
        },
        builder: (context, state) {
          if (state is NearbyBusinessesFetched) {
            final businesses = state.businesses.data;
            if (businesses.isEmpty) {
              return const CustomErrorWidget(
                title: "No businesses found",
              );
            }
            return ListView.builder(
                itemCount: businesses.length,
                itemBuilder: (context, i) {
                  return _buildYellowPage1(businesses[i]);
                });
          } else if (state is FetchingNearbyBusinesses) {
            return ListView.builder(
              itemBuilder: (context, i) {
                return Shimmer.fromColors(
                  baseColor: Colors.grey[200]!,
                  highlightColor: Colors.white,
                  child: Container(
                    height: 250.v,
                    margin: EdgeInsets.all(10.adaptSize),
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadiusStyle.circleBorder20,
                    ),
                  ),
                );
              },
            );
          } else if (state is ConnectError) {
            return CustomErrorWidget(
              title: state.message,
              onRefresh: () {
                getConnectBusinesses();
              },
              refresh: true,
            );
          } else {
            return const SizedBox();
          }
        },
      ),
    );
  }

  /// Section Widget
  Widget _buildSearch(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 4.h),
      child: CustomTextFormField(
        controller: searchController,
        hintText: "Search users",
        textInputAction: TextInputAction.done,
        prefix: Container(
          margin: EdgeInsets.fromLTRB(14.h, 12.v, 5.h, 13.v),
          child: CustomImageView(
            imagePath: ImageConstant.imgRewind,
            height: 18.adaptSize,
            width: 18.adaptSize,
          ),
        ),
        prefixConstraints: BoxConstraints(
          maxHeight: 45.v,
        ),
      ),
    );
  }

  /// Section Widget
  Widget _buildBusinessesNearby(BuildContext context) {
    return CustomElevatedButton(
      height: 36.v,
      width: 189.h,
      text: "Businesses nearby",
      buttonStyle: CustomButtonStyles.fillPurple,
      buttonTextStyle: CustomTextStyles.bodyMediumGray100,
    );
  }

  /// Section Widget
  Widget _buildMail(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        height: 40.v,
        text: "Mail",
        margin: EdgeInsets.only(right: 5.h),
        leftIcon: Container(
          margin: EdgeInsets.only(right: 5.h),
          child: CustomImageView(
            imagePath: ImageConstant.imgIcbaselinemail,
            height: 20.adaptSize,
            width: 20.adaptSize,
          ),
        ),
        buttonTextStyle: theme.textTheme.bodySmall!,
      ),
    );
  }

  /// Section Widget
  Widget _buildCall(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        height: 40.v,
        text: "Call",
        margin: EdgeInsets.symmetric(horizontal: 5.h),
        leftIcon: Container(
          margin: EdgeInsets.only(right: 5.h),
          child: CustomImageView(
            imagePath: ImageConstant.imgFluentcall28filled,
            height: 20.adaptSize,
            width: 20.adaptSize,
          ),
        ),
        buttonTextStyle: theme.textTheme.bodySmall!,
      ),
    );
  }

  /// Section Widget
  Widget _buildView(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        height: 40.v,
        text: "View",
        margin: EdgeInsets.only(left: 5.h),
        leftIcon: Container(
          margin: EdgeInsets.only(right: 5.h),
          child: CustomImageView(
            imagePath: ImageConstant.imgMdiweb,
            height: 20.adaptSize,
            width: 20.adaptSize,
          ),
        ),
        buttonTextStyle: theme.textTheme.bodySmall!,
      ),
    );
  }

  /// Section Widget
  Widget _buildClaimBusiness(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Claim business",
        margin: EdgeInsets.only(right: 5.h),
        buttonStyle: CustomButtonStyles.fillPrimaryContainer,
        buttonTextStyle: CustomTextStyles.bodySmallGray100,
      ),
    );
  }

  /// Section Widget
  Widget _buildVisitPage(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Visit page",
        margin: EdgeInsets.only(left: 5.h),
        buttonStyle: CustomButtonStyles.fillPurpleTL51,
        buttonTextStyle: CustomTextStyles.bodySmallWhiteA700,
      ),
    );
  }

  /// Section Widget
  Widget _buildYellowPage(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 13.h,
        vertical: 17.v,
      ),
      decoration: AppDecoration.outlinePurple900.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder15,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 87.h),
            child: _buildFrame(
              context,
              happyBurgerJoint: "Happy Burger Joint",
              mainStreet: "123 Main Street Los Angeles, CA 90001",
            ),
          ),
          SizedBox(height: 8.v),
          Container(
            width: 339.h,
            margin: EdgeInsets.only(right: 10.h),
            child: Text(
              "Happy Burger Joint is a family-friendly restaurant specializing in delicious, gourmet burgers and hand-cut fries. We offer a wide range of burger options, from classic beef to vegetarian and vegan choices. ",
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: CustomTextStyles.bodySmallPrimaryContainer_1,
            ),
          ),
          SizedBox(height: 7.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildMail(context),
              _buildCall(context),
              _buildView(context),
            ],
          ),
          SizedBox(height: 10.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildClaimBusiness(context),
              _buildVisitPage(context),
            ],
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildMail1(BuildContext context) {
    return CustomElevatedButton(
      height: 40.v,
      width: 110.h,
      text: "Mail",
      leftIcon: CustomImageView(
        imagePath: ImageConstant.imgIcbaselinemail,
        height: 20.adaptSize,
        width: 20.adaptSize,
      ),
      buttonStyle: CustomButtonStyles.fillWhite,
      buttonTextStyle: theme.textTheme.bodySmall!,
    );
  }

  /// Section Widget
  Widget _buildCall1(BuildContext context) {
    return CustomElevatedButton(
      height: 40.v,
      width: 110.h,
      text: "Call",
      leftIcon: Container(
        margin: EdgeInsets.only(right: 5.h),
        child: CustomImageView(
          imagePath: ImageConstant.imgFluentcall28filled,
          height: 20.adaptSize,
          width: 20.adaptSize,
        ),
      ),
      buttonStyle: CustomButtonStyles.fillWhite,
      buttonTextStyle: theme.textTheme.bodySmall!,
    );
  }

  /// Section Widget
  Widget _buildView1(BuildContext context) {
    return CustomElevatedButton(
      height: 40.v,
      width: 110.h,
      text: "View",
      margin: EdgeInsets.only(left: 10.h),
      leftIcon: Container(
        margin: EdgeInsets.only(right: 5.h),
        child: CustomImageView(
          imagePath: ImageConstant.imgMdiweb,
          height: 20.adaptSize,
          width: 20.adaptSize,
        ),
      ),
      buttonStyle: CustomButtonStyles.fillWhite,
      buttonTextStyle: theme.textTheme.bodySmall!,
    );
  }

  /// Section Widget
  Widget _buildClaimBusiness1(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Claim business",
        margin: EdgeInsets.only(right: 5.h),
        buttonStyle: CustomButtonStyles.fillDark,
        buttonTextStyle: CustomTextStyles.bodySmallGray100,
      ),
    );
  }

  /// Section Widget
  Widget _buildVisitPage1(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Visit page",
        margin: EdgeInsets.only(left: 5.h),
        buttonStyle: CustomButtonStyles.fillPurpleTL51,
        buttonTextStyle: CustomTextStyles.bodySmallWhiteA700,
      ),
    );
  }

  /// Section Widget
  Widget _buildYellowPage1(BusinessAccount business) {
    return Container(
      margin: EdgeInsets.all(10.h),
      padding: EdgeInsets.symmetric(
        horizontal: 13.h,
        vertical: 17.v,
      ),
      decoration: AppDecoration.outlinePurple900.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder15,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 87.h),
            child: _buildFrame(
              context,
              happyBurgerJoint: business.businessName ?? '',
              mainStreet: business.address ?? '',
            ),
          ),
          SizedBox(height: 8.v),
          Container(
            width: 339.h,
            margin: EdgeInsets.only(right: 10.h),
            child: Text(
              business.bio ?? '',
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          // SizedBox(height: 7.v),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //   children: [
          //     _buildMail1(context),
          //     Row(
          //       mainAxisAlignment: MainAxisAlignment.center,
          //       children: [
          //         _buildCall1(context),
          //         _buildView1(context),
          //       ],
          //     ),
          //   ],
          // ),
          // SizedBox(height: 10.v),
          // Row(
          //   mainAxisAlignment: MainAxisAlignment.center,
          //   children: [
          //     _buildClaimBusiness1(context),
          //     _buildVisitPage1(context),
          //   ],
          // ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildClaimBusiness2(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Claim business",
        margin: EdgeInsets.only(right: 5.h),
        buttonStyle: CustomButtonStyles.fillBlueGray,
        buttonTextStyle: CustomTextStyles.bodySmallGray100,
      ),
    );
  }

  /// Section Widget
  Widget _buildVisitPage2(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Visit page",
        margin: EdgeInsets.only(left: 5.h),
        buttonStyle: CustomButtonStyles.fillPurpleTL51,
        buttonTextStyle: CustomTextStyles.bodySmallWhiteA700,
      ),
    );
  }

  /// Section Widget
  Widget _buildYellowPage2(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 13.h,
        vertical: 17.v,
      ),
      decoration: AppDecoration.outlinePurple900.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder15,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(right: 87.h),
            child: _buildFrame(
              context,
              happyBurgerJoint: "Happy Burger Joint",
              mainStreet: "123 Main Street Los Angeles, CA 90001",
            ),
          ),
          SizedBox(height: 8.v),
          Container(
            width: 339.h,
            margin: EdgeInsets.only(right: 10.h),
            child: Text(
              "Happy Burger Joint is a family-friendly restaurant specializing in delicious, gourmet burgers and hand-cut fries. We offer a wide range of burger options, from classic beef to vegetarian and vegan choices. ",
              maxLines: 4,
              overflow: TextOverflow.ellipsis,
              style: CustomTextStyles.bodySmallPrimaryContainer_1,
            ),
          ),
          SizedBox(height: 11.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.only(right: 5.h),
                child: _buildFrame1(
                  context,
                  fluentCallFilled: ImageConstant.imgIcbaselinemail,
                  call: "Mail",
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.h),
                child: _buildFrame1(
                  context,
                  fluentCallFilled: ImageConstant.imgFluentcall28filled,
                  call: "Call",
                ),
              ),
              Padding(
                padding: EdgeInsets.only(left: 5.h),
                child: _buildFrame1(
                  context,
                  fluentCallFilled: ImageConstant.imgMdiweb,
                  call: "View",
                ),
              ),
            ],
          ),
          SizedBox(height: 10.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              _buildClaimBusiness2(context),
              _buildVisitPage2(context),
            ],
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildClaimBusiness3(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Claim business",
        margin: EdgeInsets.only(right: 5.h),
        buttonStyle: CustomButtonStyles.fillPrimaryContainer,
        buttonTextStyle: CustomTextStyles.bodySmallGray100,
      ),
    );
  }

  /// Section Widget
  Widget _buildVisitPage3(BuildContext context) {
    return Expanded(
      child: CustomElevatedButton(
        text: "Visit page",
        margin: EdgeInsets.only(left: 5.h),
        buttonStyle: CustomButtonStyles.fillPurpleTL51,
        buttonTextStyle: CustomTextStyles.bodySmallWhiteA700,
      ),
    );
  }

  /// Common widget
  Widget _buildFrame(
    BuildContext context, {
    required String happyBurgerJoint,
    required String mainStreet,
  }) {
    return Row(
      children: [
        CustomIconButton(
          height: 50.adaptSize,
          width: 50.adaptSize,
          padding: EdgeInsets.all(10.h),
          decoration: IconButtonStyleHelper.fillGray,
          child: CustomImageView(
            imagePath: ImageConstant.imgFrame676,
          ),
        ),
        Expanded(
          child: Padding(
            padding: EdgeInsets.only(
              left: 10.h,
              top: 5.v,
              bottom: 3.v,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  happyBurgerJoint,
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 8.v),
                Text(
                  mainStreet,
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  /// Common widget
  Widget _buildFrame1(
    BuildContext context, {
    required String fluentCallFilled,
    required String call,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 31.h,
          vertical: 10.v,
        ),
        decoration: AppDecoration.fillWhiteA.copyWith(
          borderRadius: BorderRadiusStyle.circleBorder11,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: fluentCallFilled,
              height: 20.adaptSize,
              width: 20.adaptSize,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 5.h,
                top: 3.v,
                bottom: 3.v,
              ),
              child: Text(
                call,
                style: theme.textTheme.bodySmall!.copyWith(
                  color: appTheme.purple900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  /// Common widget
  Widget _buildFrame2(
    BuildContext context, {
    required String fluentCallFilled,
    required String call,
  }) {
    return Expanded(
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 17.h,
          vertical: 10.v,
        ),
        decoration: AppDecoration.fillWhiteA.copyWith(
          borderRadius: BorderRadiusStyle.circleBorder11,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: fluentCallFilled,
              height: 20.adaptSize,
              width: 20.adaptSize,
            ),
            Padding(
              padding: EdgeInsets.only(
                left: 5.h,
                top: 3.v,
                bottom: 3.v,
              ),
              child: Text(
                call,
                style: theme.textTheme.bodySmall!.copyWith(
                  color: appTheme.purple900,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
