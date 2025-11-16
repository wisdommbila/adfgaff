import 'package:flutter/material.dart';

import '../../../../../core/app_export.dart';

// ignore: must_be_immutable
class AppfeatureItemWidget extends StatelessWidget {
  AppfeatureItemWidget({
    super.key,
    this.onTapFrame,
  });

  VoidCallback? onTapFrame;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTapFrame?.call();
      },
      child: Row(
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgUserBlack90004,
            height: 24.adaptSize,
            width: 24.adaptSize,
            margin: EdgeInsets.only(
              top: 22.v,
              bottom: 24.v,
            ),
          ),
          Expanded(
            child: Padding(
              padding: EdgeInsets.only(left: 14.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Chat",
                    style: theme.textTheme.bodyMedium,
                  ),
                  SizedBox(height: 4.v),
                  SizedBox(
                    width: 297.h,
                    child: Text(
                      "Customize your chat experience with tailored push notifications, message storage settings, and user management controls.",
                      maxLines: 3,
                      overflow: TextOverflow.ellipsis,
                      style: CustomTextStyles.bodyMediumBlack9000413,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
