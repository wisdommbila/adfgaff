import 'package:twogeda/core/app_export.dart';

import 'widgets/serialnumber_item_widget.dart';
import 'package:flutter/material.dart';

class SerialNumberScreen extends StatelessWidget {
  const SerialNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
        child: Scaffold(
            appBar: _buildAppBar(context),
            body: Padding(
                padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 21.v),
                child: ListView.separated(
                    physics: const NeverScrollableScrollPhysics(),
                    shrinkWrap: true,
                    separatorBuilder: (context, index) {
                      return SizedBox(height: 10.v);
                    },
                    itemCount: 3,
                    itemBuilder: (context, index) {
                      return const SerialnumberItemWidget();
                    })),
            floatingActionButton: _buildFloatingActionButton(context)));
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
        leadingWidth: 42.h,
        leading: AppbarLeadingImage(
            imagePath: ImageConstant.imgArrowDownBlack9000426x25,
            margin: EdgeInsets.only(left: 17.h, top: 37.v, bottom: 10.v),
            onTap: () {
              onTapArrowDown(context);
            }),
        centerTitle: true,
        title: AppbarSubtitle(text: "Serial number"),
        styleType: Style.bgShadow);
  }

  /// Section Widget
  Widget _buildFloatingActionButton(BuildContext context) {
    return CustomFloatingButton(
        height: 50,
        width: 50,
        backgroundColor: appTheme.purple900,
        child: CustomImageView(
            imagePath: ImageConstant.imgGrid, height: 25.0.v, width: 25.0.h));
  }

  /// Navigates to the phoneImeiSerialNumberScreen when the action is triggered.
  onTapArrowDown(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.phoneImeiSerialNumberScreen);
  }
}
