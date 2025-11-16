import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';


class PaymentSuccessScreen extends StatelessWidget {
  const PaymentSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: Container(
          width: double.maxFinite,
          padding: EdgeInsets.only(
            left: 46.h,
            top: 112.v,
            right: 46.h,
          ),
          child: Column(
            children: [
              SizedBox(
                height: 303.v,
                width: 240.h,
                child: Stack(
                  alignment: Alignment.bottomCenter,
                  children: [
                    CustomImageView(
                      imagePath: ImageConstant.imgUntitled641,
                      height: 303.v,
                      width: 240.h,
                      alignment: Alignment.center,
                    ),
                    CustomImageView(
                      imagePath: ImageConstant.imgNewWhite11,
                      height: 45.v,
                      width: 50.h,
                      alignment: Alignment.bottomCenter,
                      margin: EdgeInsets.only(bottom: 79.v),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 58.v),
              Text(
                "You payment was successful. ",
                style: theme.textTheme.bodyLarge,
              ),
              SizedBox(height: 76.v),
              CustomElevatedButton(
                height: 43.v,
                text: "Back to events",
                buttonStyle: CustomButtonStyles.fillPrimary,
                buttonTextStyle: CustomTextStyles.bodyMediumOnErrorContainer_1,
              ),
              SizedBox(height: 5.v),
            ],
          ),
        ),
      ),
    );
  }
}
