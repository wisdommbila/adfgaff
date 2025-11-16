import 'package:flutter/material.dart';
import '../core/app_export.dart';

class CustomIconButton extends StatelessWidget {
  const CustomIconButton({
    super.key,
    this.alignment,
    this.height,
    this.width,
    this.padding,
    this.decoration,
    this.child,
    this.onTap,
  });

  final Alignment? alignment;

  final double? height;

  final double? width;

  final EdgeInsetsGeometry? padding;

  final BoxDecoration? decoration;

  final Widget? child;

  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return alignment != null
        ? Align(
            alignment: alignment ?? Alignment.center,
            child: iconButtonWidget,
          )
        : iconButtonWidget;
  }

  Widget get iconButtonWidget => SizedBox(
        height: height ?? 0,
        width: width ?? 0,
        child: IconButton(
          padding: EdgeInsets.zero,
          icon: Container(
            height: height ?? 0,
            width: width ?? 0,
            padding: padding ?? EdgeInsets.zero,
            decoration: decoration ??
                BoxDecoration(
                  color: appTheme.purple900,
                  borderRadius: BorderRadius.circular(20.h),
                  boxShadow: [
                    BoxShadow(
                      color: theme.colorScheme.secondaryContainer,
                      spreadRadius: 2.h,
                      blurRadius: 2.h,
                      offset: const Offset(
                        -1,
                        4,
                      ),
                    ),
                  ],
                ),
            child: child,
          ),
          onPressed: onTap,
        ),
      );
}

/// Extension on [CustomIconButton] to facilitate inclusion of all types of border style etc
extension IconButtonStyleHelper on CustomIconButton {
  static BoxDecoration get fillPrimary => BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: BorderRadius.circular(20.h),
      );
  static BoxDecoration get fillGray => BoxDecoration(
        color: appTheme.gray100,
        borderRadius: BorderRadius.circular(10.h),
      );
  static BoxDecoration get fillBlueGray => BoxDecoration(
        color: appTheme.blueGray10001,
        borderRadius: BorderRadius.circular(13.h),
      );
  static BoxDecoration get fillBlueGrayTL20 => BoxDecoration(
        color: appTheme.blueGray10001,
        borderRadius: BorderRadius.circular(20.h),
      );
  static BoxDecoration get outlineGray => BoxDecoration(
        borderRadius: BorderRadius.circular(5.h),
        border: Border.all(
          color: appTheme.gray300,
          width: 1.h,
        ),
      );
  static BoxDecoration get fillDeepPurpleA => BoxDecoration(
        color: appTheme.deepPurpleA70063,
        borderRadius: BorderRadius.circular(12.h),
      );
  static BoxDecoration get fillYellow => BoxDecoration(
        color: appTheme.yellow900,
        borderRadius: BorderRadius.circular(8.h),
      );
  static BoxDecoration get fillBlack => BoxDecoration(
        color: appTheme.black90004.withOpacity(0.2),
        borderRadius: BorderRadius.circular(25.h),
      );
  static BoxDecoration get fillBlueGrayTL28 => BoxDecoration(
        color: appTheme.blueGray100,
        borderRadius: BorderRadius.circular(28.h),
      );
  static BoxDecoration get fillPurple => BoxDecoration(
        color: appTheme.purple900,
      );
}
