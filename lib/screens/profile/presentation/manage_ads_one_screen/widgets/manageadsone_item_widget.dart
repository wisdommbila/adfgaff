import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class ManageadsoneItemWidget extends StatelessWidget {
  const ManageadsoneItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.h,
        vertical: 8.v,
      ),
      decoration: AppDecoration.outlineBlack.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            "2023 General election",
            style: CustomTextStyles.titleSmallWhiteA700_1,
          ),
          Text(
            "Ad category : Homepage leaderboard",
            style: CustomTextStyles.bodyMediumGray90001,
          ),
          SizedBox(height: 3.v),
          Text(
            "Expires in 14 days",
            style: CustomTextStyles.bodySmallBlack90001,
          ),
          SizedBox(height: 1.v),
        ],
      ),
    );
  }
}
