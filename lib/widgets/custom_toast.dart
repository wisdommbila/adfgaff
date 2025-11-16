import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:toastification/toastification.dart';

// class CustomToast extends StatelessWidget {
//   const CustomToast({super.key, required this.message});
//   final String message;
//   @override
//   Widget build(BuildContext context) {
//     return Placeholder();
//   }
// }

void showToast(BuildContext context, String message, [bool onError = false]) {
  toastification.showCustom(
    context: context,
    autoCloseDuration: const Duration(seconds: 5),
    alignment: Alignment.topCenter,
    builder: (context, item) {
      return Padding(
        padding: const EdgeInsets.all(15.0),
        child: Card(
          elevation: 3.0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12.fSize),
          ),
          color: appTheme.whiteA700,
          child: SizedBox(
            height: 60.v,
            //width: SizeUtils.width * 0.8,
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  CustomImageView(
                    imagePath: onError
                        ? ImageConstant.imgIdkPurple1
                        : ImageConstant.success,
                    //color: appTheme.gray900,
                    fit: BoxFit.contain,
                    height: 50.adaptSize,
                    width: 50.adaptSize,
                    // radius: BorderRadius.circular(
                    //   12.h,
                    // ),
                    //alignment: Alignment.center,
                  ),
                  SizedBox(
                    width: 10.h,
                  ),
                  Expanded(
                    child: Text(
                      message,
                      style: theme.textTheme.bodyLarge,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    },
  );
}
