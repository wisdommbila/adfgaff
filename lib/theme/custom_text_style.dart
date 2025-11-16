import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

/// A collection of pre-defined text styles for customizing text appearance,
/// categorized by different font families and weights.
/// Additionally, this class includes extensions on [TextStyle] to easily apply specific font families to text.

class CustomTextStyles {
  // Body text style
  static get bodyLargeBlack900 => theme.textTheme.bodyLarge!.copyWith(
        color: appTheme.black900,
      );
  static get bodyLargePrimaryContainer => theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.primaryContainer,
      );
  static get bodyLargePrimaryContainer_1 => theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.primaryContainer,
      );
  static get bodyMediumBlack900 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black900,
        fontSize: 15.fSize,
      );
  static get bodyMediumBlack90013 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black900,
        fontSize: 13.fSize,
      );
  static get bodyMediumGray100 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray100,
      );
  static get bodyMediumPrimary => theme.textTheme.bodyMedium!.copyWith(
        color: theme.colorScheme.primary.withOpacity(0.4),
        fontSize: 15.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodyMediumWhiteA700 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.whiteA700,
      );
  static get bodyMediumWhiteA70013 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.whiteA700,
        fontSize: 13.fSize,
      );
  static get bodySmallGray100 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.gray100,
      );
  static get bodySmallPrimary => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.primary.withOpacity(0.4),
      );
  static get bodySmallPrimaryContainer => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.primaryContainer,
      );
  static get bodySmallPrimaryContainer_1 => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.primaryContainer,
      );
  static get bodySmallWhiteA700 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.whiteA700,
      );
  // Roboto text style
  static get robotoWhiteA700 => TextStyle(
        color: appTheme.whiteA700,
        fontSize: 15.fSize,
        fontWeight: FontWeight.w900,
      ).roboto;
  // Title text style
  static get titleLargePrimary => theme.textTheme.titleLarge!.copyWith(
        color: theme.colorScheme.primary,
        fontWeight: FontWeight.w400,
      );

  static get bodyLargeErrorContainer => theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.errorContainer,
      );
  static get bodyLargeGray10001 => theme.textTheme.bodyLarge!.copyWith(
        color: appTheme.gray10001,
      );
  static get bodyLargeOnErrorContainer => theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.onErrorContainer,
      );
  static get bodyLargeOnErrorContainer_1 => theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.onErrorContainer,
      );
  static get bodyLargePrimary => theme.textTheme.bodyLarge!.copyWith(
        color: theme.colorScheme.primary,
      );
  static get bodyMedium13 => theme.textTheme.bodyMedium!.copyWith(
        fontSize: 13.fSize,
      );
  static get bodyMediumErrorContainer => theme.textTheme.bodyMedium!.copyWith(
        color: theme.colorScheme.errorContainer,
      );
  static get bodyMediumGray10001 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray10001,
      );
  static get bodyMediumOnErrorContainer => theme.textTheme.bodyMedium!.copyWith(
        color: theme.colorScheme.onErrorContainer,
      );
  static get bodyMediumOnErrorContainer_1 =>
      theme.textTheme.bodyMedium!.copyWith(
        color: theme.colorScheme.onErrorContainer,
      );

  static get bodyMedium_1 => theme.textTheme.bodyMedium!;
  static get bodyMediumff000000 => theme.textTheme.bodyMedium!.copyWith(
        color: const Color(0XFF000000),
        fontSize: 13.fSize,
      );
  static get bodySmallBlack900 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black900.withOpacity(0.6),
      );
  static get bodySmallBlack900_1 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black900.withOpacity(0.4),
      );
  static get bodySmallErrorContainer => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.errorContainer,
        fontSize: 10.fSize,
      );
  static get bodySmallErrorContainerLight =>
      theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.errorContainer,
        fontSize: 10.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodySmallErrorContainer_1 => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.errorContainer,
      );
  static get bodySmallGray900 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.gray900,
      );
  static get bodySmallLight => theme.textTheme.bodySmall!.copyWith(
        fontWeight: FontWeight.w300,
      );
  static get bodySmallOnErrorContainer => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.onErrorContainer,
      );
  static get bodySmallOnErrorContainer10 => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.onErrorContainer,
        fontSize: 10.fSize,
      );
  static get bodySmallOnErrorContainerLight =>
      theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.onErrorContainer,
        fontSize: 10.fSize,
        fontWeight: FontWeight.w300,
      );

  // Headline text style
  static get headlineSmallPrimary => theme.textTheme.headlineSmall!.copyWith(
        color: theme.colorScheme.primary,
      );
  // Label text style
  static get labelLargeBlack900 => theme.textTheme.labelLarge!.copyWith(
        color: appTheme.black900,
        fontWeight: FontWeight.w700,
      );
  static get labelLargeRobotoErrorContainer =>
      theme.textTheme.labelLarge!.roboto.copyWith(
        color: theme.colorScheme.errorContainer,
        fontWeight: FontWeight.w700,
      );
  static get labelLargeff000000 => theme.textTheme.labelLarge!.copyWith(
        color: const Color(0XFF000000),
        fontWeight: FontWeight.w700,
      );
  // Title text style
  static get titleMediumBlack900 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black900,
        fontWeight: FontWeight.w700,
      );
  static get titleMediumBlack900_1 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black900,
      );
  static get titleMediumBlack900_2 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black900,
      );
  static get titleMediumRobotoBlack900 =>
      theme.textTheme.titleMedium!.roboto.copyWith(
        color: appTheme.black900,
        fontWeight: FontWeight.w700,
      );
  static get titleSmallBlack900 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.black900,
      );
  static get titleSmallPrimary => theme.textTheme.titleSmall!.copyWith(
        color: theme.colorScheme.primary,
      );

  // Body text style
  static get bodyLargeBlack90004 => theme.textTheme.bodyLarge!.copyWith(
        color: appTheme.black90004,
      );
  static get bodyLargeBlack90004Regular => theme.textTheme.bodyLarge!.copyWith(
        color: appTheme.black90004,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodyLargeBlack90004_1 => theme.textTheme.bodyLarge!.copyWith(
        color: appTheme.black90004.withOpacity(0.6),
      );
  static get bodyLargeDMSansGray900 =>
      theme.textTheme.bodyLarge!.dMSans.copyWith(
        color: appTheme.gray900,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w400,
      );
  static get bodyLargeRegular => theme.textTheme.bodyLarge!.copyWith(
        fontSize: 16.fSize,
        fontWeight: FontWeight.w400,
      );

  static get bodyMedium14 => theme.textTheme.bodyMedium!.copyWith(
        fontSize: 17.fSize,
      );
  static get bodyMedium663b3740 => theme.textTheme.bodyMedium!.copyWith(
        color: const Color(0X663B3740),
        fontSize: 14.fSize,
      );

  static get bodyMediumBlack90002 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90002,
      );
  static get bodyMediumBlack90004 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.6),
        fontSize: 14.fSize,
      );
  static get bodyMediumBlack9000413 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 14.fSize,
      );
  static get bodyMediumBlack90004Light => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.4),
        fontSize: 14.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodyMediumBlack90004Light13 =>
      theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.6),
        fontSize: 13.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodyMediumBlack90004Light13_1 =>
      theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.4),
        fontSize: 13.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodyMediumBlack90004Light14 =>
      theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 14.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodyMediumBlack90004_1 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
      );

  static get bodyMediumDeeporangeA700 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.deepOrangeA700,
      );
  static get bodyMediumGray800 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray800.withOpacity(0.6),
        fontSize: 14.fSize,
      );
  static get bodyMediumGray80014 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray800.withOpacity(0.49),
        fontSize: 14.fSize,
      );
  static get bodyMediumGray80014_1 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray800,
        fontSize: 14.fSize,
      );
  static get bodyMediumGray800Light => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray800.withOpacity(0.49),
        fontSize: 14.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodyMediumGray900 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray900,
        fontSize: 14.fSize,
      );
  static get bodyMediumGray90001 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray90001,
        fontSize: 14.fSize,
      );
  static get bodyMediumGray90002 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.gray90002,
        fontSize: 13.fSize,
      );
  static get bodyMediumLightgreen900 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.lightGreen900,
        fontSize: 14.fSize,
      );
  static get bodyMediumPurple900 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.purple900,
      );
  static get bodyMediumPurple90013 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.purple900,
        fontSize: 13.fSize,
      );
  static get bodyMediumRoboto => theme.textTheme.bodyMedium!.roboto.copyWith(
        fontSize: 13.fSize,
      );

  static get bodyMediumWhiteA70014 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.whiteA700,
        fontSize: 14.fSize,
      );
  static get bodyMediumWhiteA70014_1 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.whiteA700,
        fontSize: 14.fSize,
      );
  static get bodyMediumWhiteA700_1 => theme.textTheme.bodyMedium!.copyWith(
        color: appTheme.whiteA700,
      );

  static get bodyMediumb2000000 => theme.textTheme.bodyMedium!.copyWith(
        color: const Color(0XB2000000),
        fontSize: 13.fSize,
      );
  static get bodyMediumff3b3740 => theme.textTheme.bodyMedium!.copyWith(
        color: const Color(0XFF3B3740),
        fontSize: 14.fSize,
      );
  static get bodySmall12 => theme.textTheme.bodySmall!.copyWith(
        fontSize: 12.fSize,
      );

  static get bodySmallBlack90001 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90001,
        fontSize: 12.fSize,
      );
  static get bodySmallBlack90004 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004,
        fontSize: 12.fSize,
      );
  static get bodySmallBlack9000412 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.4),
        fontSize: 12.fSize,
      );
  static get bodySmallBlack9000412_1 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 12.fSize,
      );
  static get bodySmallBlack90004Light => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.6),
        fontWeight: FontWeight.w300,
      );
  static get bodySmallBlack90004Light12 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 12.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodySmallBlack90004Light12_1 =>
      theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.6),
        fontSize: 12.fSize,
        fontWeight: FontWeight.w300,
      );
  static get bodySmallBlack90004_1 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.6),
      );
  static get bodySmallBlack90004_2 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
      );
  static get bodySmallBlack900cc => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.black900Cc,
        fontSize: 12.fSize,
        fontWeight: FontWeight.w300,
      );

  static get bodySmallGray10001 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.gray10001,
      );

  static get bodySmallLightgreen300 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.lightGreen300,
      );
  static get bodySmallOnPrimaryContainer => theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.onPrimaryContainer,
        fontSize: 12.fSize,
      );
  static get bodySmallOnPrimaryContainer_1 =>
      theme.textTheme.bodySmall!.copyWith(
        color: theme.colorScheme.onPrimaryContainer,
      );
  static get bodySmallPoppinsWhiteA700 =>
      theme.textTheme.bodySmall!.poppins.copyWith(
        color: appTheme.whiteA700,
        fontSize: 12.fSize,
      );
  static get bodySmallPurple900 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.purple900,
      );
  static get bodySmallPurple90012 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.purple900,
        fontSize: 12.fSize,
      );
  static get bodySmallRedA700 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.redA700,
      );

  static get bodySmallWhiteA70012 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.whiteA700,
        fontSize: 12.fSize,
      );
  static get bodySmallWhiteA700Light => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.whiteA700,
        fontWeight: FontWeight.w300,
      );
  static get bodySmallWhiteA700_1 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.whiteA700.withOpacity(0.8),
      );
  static get bodySmallWhiteA700_2 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.whiteA700,
      );
  static get bodySmallYellow900 => theme.textTheme.bodySmall!.copyWith(
        color: appTheme.yellow900,
        fontSize: 15.fSize,
      );
  static get bodySmallff000000 => theme.textTheme.bodySmall!.copyWith(
        color: const Color(0XFF000000),
        fontSize: 12.fSize,
      );
  static get bodySmallffdbafff => theme.textTheme.bodySmall!.copyWith(
        color: const Color(0XFFDBAFFF),
        fontSize: 12.fSize,
        fontWeight: FontWeight.w300,
      );
  // Label text style
  static get labelLargeBlack90004 => theme.textTheme.labelLarge!.copyWith(
        color: appTheme.black90004,
        fontSize: 12.fSize,
        fontWeight: FontWeight.w700,
      );
  static get labelLargeGray900 => theme.textTheme.labelLarge!.copyWith(
        color: appTheme.gray900,
        fontSize: 12.fSize,
        fontWeight: FontWeight.w700,
      );
  static get labelLargeWhiteA700 => theme.textTheme.labelLarge!.copyWith(
        color: appTheme.whiteA700,
        fontSize: 12.fSize,
        fontWeight: FontWeight.w700,
      );

  static get labelLargeffffffff => theme.textTheme.labelLarge!.copyWith(
        color: const Color(0XFFFFFFFF),
        fontSize: 12.fSize,
      );
  static get labelLargeffffffffBold => theme.textTheme.labelLarge!.copyWith(
        color: const Color(0XFFFFFFFF),
        fontSize: 12.fSize,
        fontWeight: FontWeight.w700,
      );
  // Roboto text style

  static get robotoWhiteA700Black => TextStyle(
        color: appTheme.whiteA700,
        fontSize: 6.fSize,
        fontWeight: FontWeight.w900,
      ).roboto;
  // Title text style
  static get titleLargeBlack90004 => theme.textTheme.titleLarge!.copyWith(
        color: appTheme.black90004,
        fontWeight: FontWeight.w700,
      );
  static get titleLargeBlack90004Regular =>
      theme.textTheme.titleLarge!.copyWith(
        color: appTheme.black90004,
        fontWeight: FontWeight.w400,
      );
  static get titleLargeGray10001 => theme.textTheme.titleLarge!.copyWith(
        color: appTheme.gray10001,
        fontWeight: FontWeight.w700,
      );
  static get titleLargeGray900 => theme.textTheme.titleLarge!.copyWith(
        color: appTheme.gray900,
        fontWeight: FontWeight.w700,
      );
  static get titleLargeOnError => theme.textTheme.titleLarge!.copyWith(
        color: theme.colorScheme.onError,
      );
  static get titleLargeRedA700 => theme.textTheme.titleLarge!.copyWith(
        color: appTheme.redA700,
        fontWeight: FontWeight.w400,
      );
  static get titleLargeWhiteA700 => theme.textTheme.titleLarge!.copyWith(
        color: appTheme.whiteA700,
      );
  static get titleMediumBlack90004 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 16.fSize,
      );
  static get titleMediumBlack90004Medium =>
      theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 17.fSize,
        fontWeight: FontWeight.w500,
      );
  static get titleMediumBlack90004Medium16 =>
      theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
      );
  static get titleMediumBlack90004Medium16_1 =>
      theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black90004,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
      );
  static get titleMediumBlack900cc => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.black900Cc,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
      );
  static get titleMediumGray800 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.gray800,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
      );
  static get titleMediumGray900 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.gray900,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
      );
  static get titleMediumGray900_1 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.gray900,
      );
  static get titleMediumPoppinsWhiteA700 =>
      theme.textTheme.titleMedium!.poppins.copyWith(
        color: appTheme.whiteA700,
        fontSize: 16.fSize,
        fontWeight: FontWeight.w500,
      );
  static get titleMediumWhiteA700 => theme.textTheme.titleMedium!.copyWith(
        color: appTheme.whiteA700,
      );
  static get titleSmall15 => theme.textTheme.titleSmall!.copyWith(
        fontSize: 15.fSize,
      );

  static get titleSmallBlack90002 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.black90002,
        fontSize: 15.fSize,
        fontWeight: FontWeight.w700,
      );
  static get titleSmallBlack90004 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.black90004.withOpacity(0.8),
        fontSize: 15.fSize,
      );
  static get titleSmallBlack90015 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.black900.withOpacity(0.6),
        fontSize: 15.fSize,
      );
  static get titleSmallGray800 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.gray800,
      );
  static get titleSmallGray90003 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.gray90003,
        fontSize: 15.fSize,
      );
  static get titleSmallWhiteA700 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.whiteA700,
        fontSize: 15.fSize,
      );
  static get titleSmallWhiteA700Bold => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.whiteA700,
        fontSize: 15.fSize,
        fontWeight: FontWeight.w700,
      );
  static get titleSmallWhiteA700_1 => theme.textTheme.titleSmall!.copyWith(
        color: appTheme.whiteA700,
      );
  // Ubuntu text style
  static get ubuntuGray100 => TextStyle(
        color: appTheme.gray100,
        fontSize: 6.fSize,
        fontWeight: FontWeight.w400,
      ).ubuntu;
  static get ubuntuPurple900 => TextStyle(
        color: appTheme.purple900,
        fontSize: 6.fSize,
        fontWeight: FontWeight.w400,
      ).ubuntu;
}

extension on TextStyle {
  TextStyle get dMSans {
    return copyWith(
      fontFamily: 'DM Sans',
    );
  }

  TextStyle get roboto {
    return copyWith(
      fontFamily: 'Roboto',
    );
  }

  TextStyle get ubuntu {
    return copyWith(
      fontFamily: 'Ubuntu',
    );
  }

  TextStyle get poppins {
    return copyWith(
      fontFamily: 'Poppins',
    );
  }
}
