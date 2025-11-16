import 'package:flutter/material.dart';

import '../../../core/app_export.dart';

class CustomErrorWidget extends StatelessWidget {
  const CustomErrorWidget({
    super.key,
    this.height,
    this.refresh = false,
    this.onRefresh,
    required this.title,
  });
  final String title;
  final double? height;
  final bool refresh;
  final void Function()? onRefresh;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomImageView(
          height: height,
          imagePath: ImageConstant.imgIdkPurple1,
        ),
        SizedBox(
          height: 10.v,
        ),
        Text(
          title,
          style: theme.textTheme.titleMedium!.copyWith(
            color: theme.primaryColor,
          ),
        ),
        SizedBox(
          height: 10.v,
        ),
        if (refresh)
          IconButton(
            onPressed: onRefresh,
            icon: const Icon(Icons.refresh),
            color: theme.primaryColor,
          ),
      ],
    );
  }
}
