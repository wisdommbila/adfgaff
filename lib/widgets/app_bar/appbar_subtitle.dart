import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class AppbarSubtitle extends StatelessWidget {
  AppbarSubtitle({
    super.key,
    required this.text,
    this.margin,
    this.onTap,
  });

  String text;

  EdgeInsetsGeometry? margin;

  Function? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        onTap!.call();
      },
      child: Padding(
        padding: margin ?? EdgeInsets.zero,
        child: Container(
          //width: 22.adaptSize,
          decoration: AppDecoration.fillPurple.copyWith(
            borderRadius: BorderRadiusStyle.circleBorder11,
          ),
          child: Text(
            text,
            style: CustomTextStyles.robotoWhiteA700.copyWith(
              color: appTheme.whiteA700,
            ),
          ),
        ),
      ),
    );
  }
}
