import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class TicketsfiveItemWidget extends StatelessWidget {
  const TicketsfiveItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgStreamlineEmojisGuitar,
          height: 20.adaptSize,
          width: 20.adaptSize,
        ),
        Padding(
          padding: EdgeInsets.only(left: 20.h),
          child: Text(
            "Festival",
            style: CustomTextStyles.bodyLargeDMSansGray900,
          ),
        ),
        const Spacer(),
        Container(
          height: 24.v,
          width: 25.h,
          decoration: BoxDecoration(
            border: Border.all(
              color: appTheme.black90004,
              width: 1.h,
            ),
          ),
        ),
      ],
    );
  }
}
