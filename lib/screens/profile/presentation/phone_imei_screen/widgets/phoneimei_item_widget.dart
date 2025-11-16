import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/profile/presentation/add_new_screen/add_new_screen.dart';

class PhoneImeiItemWidget extends StatelessWidget {
  const PhoneImeiItemWidget({super.key, required this.phone, this.onDelete});
  final UserPhone phone;
  final void Function()? onDelete;
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(9.h),
      decoration: AppDecoration.outlineOnPrimary2.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder10,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: double.infinity,
            margin: EdgeInsets.symmetric(horizontal: 1.h),
            padding: EdgeInsets.symmetric(
              horizontal: 8.h,
              vertical: 13.v,
            ),
            decoration: AppDecoration.outlineOnPrimary2.copyWith(
              borderRadius: BorderRadiusStyle.roundedBorder5,
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  phone.phoneName!,
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(height: 4.v),
                Text(
                  phone.idNumber!,
                  style: theme.textTheme.titleMedium,
                ),
              ],
            ),
          ),
          SizedBox(height: 13.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: CustomElevatedButton(
                  onPressed: onDelete,
                  height: 36.v,
                  text: "Delete",
                  margin: EdgeInsets.only(right: 5.h),
                  buttonStyle: CustomButtonStyles.fillRedA,
                  buttonTextStyle: CustomTextStyles.bodyMediumWhiteA70014,
                ),
              ),
              Expanded(
                child: CustomElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => AddNewNumberScreen(
                          isEdit: true,
                          phone: phone,
                        ),
                      ),
                    );
                  },
                  height: 36.v,
                  text: "Edit",
                  margin: EdgeInsets.only(left: 5.h),
                  buttonStyle: CustomButtonStyles.fillPurpleTL10,
                  buttonTextStyle: CustomTextStyles.bodyMediumWhiteA70014,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
