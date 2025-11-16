import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../../widgets/custom_icon_button.dart';

// ignore: must_be_immutable
class NotificationstwoItemWidget extends StatelessWidget {
  const NotificationstwoItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.only(
            top: 2.v,
            bottom: 3.v,
          ),
          child: Text(
            "You don’t stick",
            style: theme.textTheme.bodyMedium,
          ),
        ),
        CustomIconButton(
          height: 24.adaptSize,
          width: 24.adaptSize,
          padding: EdgeInsets.all(4.h),
          decoration: IconButtonStyleHelper.fillPurple,
          child: CustomImageView(
            imagePath: ImageConstant.imgMdiTick,
          ),
        ),
      ],
    );
  }
}
