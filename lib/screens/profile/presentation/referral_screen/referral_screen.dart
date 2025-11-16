import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/app_bar/appbar_title.dart';
import '../../../../widgets/app_bar/appbar_trailing_image.dart';
import 'widgets/referral_item_widget.dart';
import 'package:flutter/material.dart';

class ReferralScreen extends StatelessWidget {
  const ReferralScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appTheme.gray10001,
        appBar: _buildAppBar(context),
        body: Padding(
          padding: EdgeInsets.only(
            left: 12.h,
            top: 11.v,
            right: 12.h,
          ),
          child: ListView.separated(
            physics: const BouncingScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (
              context,
              index,
            ) {
              return Padding(
                padding: EdgeInsets.symmetric(vertical: 7.0.v),
                child: SizedBox(
                  width: 326.h,
                  child: Divider(
                    height: 6.v,
                    thickness: 6.v,
                    color: appTheme.purple900,
                  ),
                ),
              );
            },
            itemCount: 15,
            itemBuilder: (context, index) {
              return const ReferralItemWidget();
            },
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      height: 75.v,
      leadingWidth: 39.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgArrowDownBlack90004,
        margin: EdgeInsets.only(
          left: 15.h,
          top: 33.v,
          bottom: 18.v,
        ),
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "Rewards",
      ),
      actions: [
        AppbarTrailingImage(
          imagePath: ImageConstant.imgUser40x40,
          margin: EdgeInsets.fromLTRB(13.h, 25.v, 13.h, 10.v),
        ),
      ],
      styleType: Style.bgOutline,
    );
  }
}
