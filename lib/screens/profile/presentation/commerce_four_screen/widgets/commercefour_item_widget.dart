import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class CommercefourItemWidget extends StatelessWidget {
  const CommercefourItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        CustomImageView(
          imagePath: ImageConstant.imgBookmarkDeepOrange700,
          width: 29.h,
        ),
        Padding(
          padding: EdgeInsets.only(
            left: 20.h,
            top: 5.v,
            bottom: 6.v,
          ),
          child: Text(
            "Phones",
            style: CustomTextStyles.bodyMediumBlack90002,
          ),
        ),
        const Spacer(),
        Container(
          height: 24.v,
          width: 25.h,
          margin: EdgeInsets.only(top: 5.v),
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
