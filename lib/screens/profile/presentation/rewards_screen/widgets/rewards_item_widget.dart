import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class RewardsItemWidget extends StatelessWidget {
  const RewardsItemWidget({
    super.key,
    this.onSelected,
    required this.isLordCoin,
    required this.selected,
  });
  final bool isLordCoin;
  final bool selected;
  final VoidCallback? onSelected;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelected,
      child: Container(
        padding: EdgeInsets.symmetric(
          horizontal: 12.h,
          vertical: 10.v,
        ),
        decoration: AppDecoration.outlineOnPrimary.copyWith(
          color: selected ? theme.primaryColor : appTheme.purple900.withOpacity(0.1),
          borderRadius: BorderRadiusStyle.roundedBorder10,
        ),
        width: 168.h,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CustomImageView(
              imagePath: isLordCoin
                  ? ImageConstant.imgLordCoinFront
                  : ImageConstant.imgOoniCoinF1,
              height: 70.adaptSize,
              width: 70.adaptSize,
            ),
            SizedBox(
              height: 2.v,
            ),
            Text(
              "${isLordCoin ? 'Lord' : 'Ooni'} coin",
              style: theme.textTheme.titleMedium!.copyWith(
                fontSize: 16,
                color: selected ? appTheme.whiteA700 : appTheme.black900,
              ),
            ),
            SizedBox(height: 1.v),
            Text(
              "ONC",
              style: theme.textTheme.titleMedium!.copyWith(
                fontSize: 10,
                color: selected ? appTheme.whiteA700 : appTheme.black900,
              ),
            ),
            SizedBox(height: 17.v),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  isLordCoin ? '£' : 'O',
                  style: theme.textTheme.titleMedium!.copyWith(
                    fontSize: 12.8,
                    color: selected ? appTheme.lightGreen : appTheme.blackGray,
                    decoration: isLordCoin ? TextDecoration.none : TextDecoration.lineThrough,
                  ),
                ),
                const SizedBox(width: 3),
                Text(
                  '0.10',
                  style: theme.textTheme.titleMedium!.copyWith(
                    fontSize: 12.8,
                    color: selected ? appTheme.lightGreen : appTheme.blackGray,
                  ),
                ),
              ],
            ),
            SizedBox(
              height: 10.v,
            ),
            Text(
              "Today’s rate",
              style: theme.textTheme.titleMedium!.copyWith(
                fontSize: 12,
                color: selected ? appTheme.whiteA700 : appTheme.black900,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
