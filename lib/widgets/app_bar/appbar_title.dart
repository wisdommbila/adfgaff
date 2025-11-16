import 'package:flutter/material.dart';

import '../../theme/custom_text_style.dart';
import '../../theme/theme_helper.dart';

class AppbarTitle extends StatelessWidget {
  const AppbarTitle({
    super.key,
    required this.text,
    this.titleTextColor,
    this.margin,
    this.onTap,
  });

  final String text;

  final Color? titleTextColor;

  final EdgeInsetsGeometry? margin;

  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: margin ?? EdgeInsets.zero,
        child: Text(
          text,
          style: CustomTextStyles.titleLargePrimary.copyWith(
            color: titleTextColor ?? theme.colorScheme.primary,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
