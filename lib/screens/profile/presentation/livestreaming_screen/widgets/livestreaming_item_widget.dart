import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

// ignore: must_be_immutable
class LivestreamingItemWidget extends StatelessWidget {
  LivestreamingItemWidget({super.key});

  String radioGroup = "";

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 40.h),
          child: Text(
            "Auto (recommended)",
            style: theme.textTheme.bodyMedium,
          ),
        ),
        CustomRadioButton(
          text: "Adjusts to give you the best experience for your conditions",
          value: "Adjusts to give you the best experience for your conditions",
          groupValue: radioGroup,
          textStyle: CustomTextStyles.bodyMediumRoboto,
          onChange: (value) {
            radioGroup = value;
          },
        ),
      ],
    );
  }
}
