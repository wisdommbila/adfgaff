import 'package:twogeda/core/app_export.dart';

import 'widgets/managebusinesses_item_widget.dart';
import 'package:flutter/material.dart';

class ManageBusinessesScreen extends StatelessWidget {
  const ManageBusinessesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: Padding(
          padding: EdgeInsets.symmetric(vertical: 24.v),
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
            separatorBuilder: (
              context,
              index,
            ) {
              return SizedBox(
                height: 6.v,
              );
            },
            itemCount: 3,
            itemBuilder: (context, index) {
              return const ManagebusinessesItemWidget();
            },
          ),
        ),
        floatingActionButton: _buildFloatingActionButton(context),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 42.h,
      leading: AppbarLeadingImage(
        imagePath: ImageConstant.imgArrowDownBlack9000426x25,
        margin: EdgeInsets.only(
          left: 17.h,
          top: 37.v,
          bottom: 10.v,
        ),
      ),
      centerTitle: true,
      title: AppbarSubtitle(
        text: "Manage Businesses",
        margin: EdgeInsets.only(
          top: 37.v,
          bottom: 15.v,
        ),
      ),
      styleType: Style.bgShadow,
    );
  }

  /// Section Widget
  Widget _buildFloatingActionButton(BuildContext context) {
    return CustomFloatingButton(
      height: 62,
      width: 62,
      backgroundColor: appTheme.purple900,
      decoration: FloatingButtonStyleHelper.fillPurple,
      child: CustomImageView(
        imagePath: ImageConstant.imgAntDesignPlusOutlined,
        height: 31.0.v,
        width: 31.0.h,
      ),
    );
  }
}
