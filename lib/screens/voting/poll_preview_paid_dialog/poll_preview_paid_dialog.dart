import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../widgets/custom_text_form_field.dart';

// ignore_for_file: must_be_immutable
class PollPreviewPaidDialog extends StatelessWidget {
  PollPreviewPaidDialog({super.key});

  TextEditingController inputController = TextEditingController();

  List<String> dropdownItemList = ["Item One", "Item Two", "Item Three"];

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(child: _buildPaid(context));
  }

  /// Section Widget
  Widget _buildPaid(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(left: 12.h, right: 12.h, bottom: 251.v),
      padding: EdgeInsets.symmetric(horizontal: 11.h, vertical: 20.v),
      decoration: AppDecoration.fillOnErrorContainer,
      child: Column(
        children: [
          Text("Paid Poll", style: CustomTextStyles.titleMediumBlack900_1),
          SizedBox(height: 17.v),
          Container(
              width: 288.h,
              margin: EdgeInsets.only(left: 20.h, right: 19.h),
              child: Text(
                  "This is a paid poll, your contribution ensures meaningful insights. Participate now to support quality content and exclusive results",
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  textAlign: TextAlign.center,
                  style: CustomTextStyles.bodyMedium_1.copyWith(height: 1.43))),
          SizedBox(height: 14.v),
          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Expanded(
              child: CustomTextFormField(
                  width: 210.h,
                  controller: inputController,
                  hintText: "Number of votes",
                  textInputAction: TextInputAction.done,
                  textInputType: TextInputType.number,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 14.h, vertical: 15.v)),
            ),
            SizedBox(
              width: 10.h,
            ),
            Expanded(
              child: CustomDropDown(
                  width: 103.h,
                  icon: Container(
                      margin: EdgeInsets.only(right: 20.h),
                      child: CustomImageView(
                          imagePath: ImageConstant.imgArrowdownBlueGray500,
                          height: 20.adaptSize,
                          width: 20.adaptSize)),
                  hintText: "USD",
                  items: dropdownItemList),
            )
          ]),
          SizedBox(height: 16.v),
          CustomOutlinedButton(
              text: "Proceed to pay",
              buttonStyle: CustomButtonStyles.outlineBlueGray,
              buttonTextStyle: CustomTextStyles.bodyLargeOnErrorContainer_1),
          SizedBox(height: 10.v),
          CustomOutlinedButton(
            text: "Go back",
            onPressed: () {
              onTapGoBack(context);
            },
          ),
        ],
      ),
    );
  }

  /// Navigates to the pollPreviewThreeScreen when the action is triggered.
  onTapGoBack(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.pollPreviewThreeScreen);
  }
}
