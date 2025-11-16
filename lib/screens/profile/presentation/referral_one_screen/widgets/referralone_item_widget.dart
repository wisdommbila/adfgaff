import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../../widgets/custom_icon_button.dart';

// ignore: must_be_immutable
class ReferraloneItemWidget extends StatelessWidget {
  const ReferraloneItemWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: 10.h,
        vertical: 20.v,
      ),
      decoration: AppDecoration.fillWhiteA.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(vertical: 7.v),
            child: CustomIconButton(
              height: 26.adaptSize,
              width: 26.adaptSize,
              padding: EdgeInsets.all(5.h),
              child: CustomImageView(
                imagePath: ImageConstant.imgMaterialSymbolsLoginSharp,
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 19.h,
              top: 1.v,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Login",
                      style: theme.textTheme.titleSmall,
                    ),
                    CustomImageView(
                      imagePath: ImageConstant.imgOoniCoinF1,
                      height: 12.adaptSize,
                      width: 12.adaptSize,
                      margin: EdgeInsets.only(
                        left: 10.h,
                        bottom: 3.v,
                      ),
                    ),
                    Padding(
                      padding: EdgeInsets.only(bottom: 3.v),
                      child: Text(
                        "+5",
                        style: CustomTextStyles.bodySmallLightgreen300,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 8.v),
                Text(
                  "Daily login bonus",
                  style: CustomTextStyles.bodySmall12,
                ),
              ],
            ),
          ),
          const Spacer(),
          _buildClaim(context),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildClaim(BuildContext context) {
    return CustomOutlinedButton(
      width: 66.h,
      text: "Claim",
      margin: EdgeInsets.only(
        top: 9.v,
        right: 5.h,
        bottom: 9.v,
      ),
    );
  }
}
