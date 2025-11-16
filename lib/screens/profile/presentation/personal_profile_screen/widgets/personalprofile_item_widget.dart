import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class PersonalprofileItemWidget extends StatelessWidget {
  const PersonalprofileItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomImageView(
      imagePath: ImageConstant.imgFrame1367,
      height: 76.v,
      radius: BorderRadius.circular(
        5.h,
      ),
    );
  }
}
