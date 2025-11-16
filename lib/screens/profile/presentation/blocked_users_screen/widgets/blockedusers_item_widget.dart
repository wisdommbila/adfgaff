import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class BlockedusersItemWidget extends StatelessWidget {
  const BlockedusersItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgEllipse194,
          height: 40.adaptSize,
          width: 40.adaptSize,
          radius: BorderRadius.circular(
            20.h,
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            left: 12.h,
            top: 10.v,
            bottom: 11.v,
          ),
          child: Text(
            "Joe Brendan",
            style: theme.textTheme.bodyMedium,
          ),
        ),
        const Spacer(),
        Padding(
          padding: EdgeInsets.only(
            top: 12.v,
            bottom: 11.v,
          ),
          child: Text(
            "Unblock",
            style: CustomTextStyles.bodyMediumPurple90013,
          ),
        ),
      ],
    );
  }
}
