import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/connect_provider.dart';
import 'package:twogeda/widgets/custom_checkbox_button.dart';
import 'package:twogeda/widgets/custom_text_form_field.dart';

class FilterScreen extends StatefulWidget {
  const FilterScreen({super.key});

  @override
  State<FilterScreen> createState() => _FilterScreenState();
}

class _FilterScreenState extends State<FilterScreen> {
  RangeValues _currentRangeValues = const RangeValues(14, 100);
  TextEditingController locationController = TextEditingController();
  String gender = 'Male';
  bool verifiedAccount = false;
  @override
  Widget build(BuildContext context) {
    return Container(
      //height: 490.v,
      width: double.maxFinite,
      padding: EdgeInsets.all(24.h),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildFrameTwenty(context),
          SizedBox(height: 10.v),
          Text(
            "Gender",
            style: CustomTextStyles.bodyLargeBlack900,
          ),
          SizedBox(height: 9.v),
          _buildFrame(context),
          const Divider(
            thickness: 1,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Age range',
                style: theme.textTheme.titleMedium!.copyWith(
                  color: appTheme.black900,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text.rich(
                TextSpan(
                  text: '${_currentRangeValues.start.ceil()} ',
                  children: [
                    TextSpan(
                      text: ' to  ',
                      style: theme.textTheme.titleMedium!.copyWith(
                        color: appTheme.black900Cc.withOpacity(0.5),
                      ),
                    ),
                    TextSpan(
                      text: '${_currentRangeValues.end.ceil()}',
                      style: theme.textTheme.titleMedium!.copyWith(
                        color: appTheme.black900,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                style: theme.textTheme.titleMedium!.copyWith(
                  color: appTheme.black900,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
          _buildAgeRange(context),
          const Divider(
            thickness: 1,
          ),
          _buildLocation(context),
          SizedBox(height: 19.v),
          _buildFrameTwentySix(context),
          SizedBox(height: 20.v),
          _buildApply(context),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildFrameTwenty(BuildContext context) {
    return SizedBox(
      //height: 19.v,
      width: double.infinity,
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Sort by",
                style: theme.textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                  color: appTheme.black900,
                ),
              ),
              GestureDetector(
                onTap: () {
                  setState(() {
                    locationController.clear();
                    _currentRangeValues = const RangeValues(14, 100);
                    gender = 'Male';
                    verifiedAccount = false;
                  });
                },
                child: Text(
                  "Reset",
                  style: CustomTextStyles.bodyLargeBlack900,
                ),
              ),
            ],
          ),
          // SizedBox(
          //   height: 15.v,
          // ),
          const Divider(
            thickness: 1,
          ),
        ],
      ),
    );
  }

  /// Section Widget
  Widget _buildFemale(BuildContext context) {
    return CustomElevatedButton(
      onPressed: () {
        setState(() {
          gender = 'Female';
        });
      },
      width: 119.h,
      text: "Female",
      buttonStyle: gender == 'Female'
          ? CustomButtonStyles.fillPurpleTL5
          : CustomButtonStyles.fillOnError,
      buttonTextStyle: gender == 'Female'
          ? CustomTextStyles.bodyMediumWhiteA70013
          : CustomTextStyles.bodyMediumBlack90013,
    );
  }

  /// Section Widget
  Widget _buildMale(BuildContext context) {
    return CustomElevatedButton(
      onPressed: () {
        setState(() {
          gender = 'Male';
        });
      },
      width: 119.h,
      text: "Male",
      margin: EdgeInsets.only(left: 11.h),
      buttonStyle: gender == 'Male'
          ? CustomButtonStyles.fillPurpleTL5
          : CustomButtonStyles.fillOnError,
      buttonTextStyle: gender == 'Male'
          ? CustomTextStyles.bodyMediumWhiteA70013
          : CustomTextStyles.bodyMediumBlack90013,
    );
  }

  /// Section Widget
  Widget _buildOthers(BuildContext context) {
    return CustomElevatedButton(
      onPressed: () {
        setState(() {
          gender = 'Others';
        });
      },
      width: 119.h,
      text: "Others",
      margin: EdgeInsets.only(left: 11.h),
      buttonStyle: gender == 'Others'
          ? CustomButtonStyles.fillPurpleTL5
          : CustomButtonStyles.fillOnError,
      buttonTextStyle: gender == 'Others'
          ? CustomTextStyles.bodyMediumWhiteA70013
          : CustomTextStyles.bodyMediumBlack90013,
    );
  }

  /// Section Widget
  Widget _buildFrame(BuildContext context) {
    return Row(
      children: [
        _buildFemale(context),
        _buildMale(context),
        _buildOthers(context),
      ],
    );
  }

  /// Section Widget
  Widget _buildAgeRange(BuildContext context) {
    return RangeSlider(
      values: _currentRangeValues,
      max: 100,
      min: 14,
      divisions: 86,
      labels: RangeLabels(
        _currentRangeValues.start.round().toString(),
        _currentRangeValues.end.round().toString(),
      ),
      onChanged: (RangeValues values) {
        setState(() {
          _currentRangeValues = values;
        });
      },
    );
  }

  /// Section Widget
  Widget _buildLocation(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          "Location",
          style: CustomTextStyles.bodyLargeBlack900,
        ),
        GestureDetector(
          onTap: () {
            showDialog(
              context: context,
              builder: (context) {
                return AlertDialog(
                  title: Text(
                    'Location',
                    style: theme.textTheme.titleLarge,
                  ),
                  content: CustomTextFormField(
                    controller: locationController,
                    hintText: 'Enter the name of city, state or country',
                    hintStyle: theme.textTheme.bodySmall!.copyWith(
                      color: appTheme.black90004.withOpacity(0.8),
                      fontSize: 15.fSize,
                    ),
                  ),
                  actions: [
                    CustomElevatedButton(
                      onPressed: () {
                        setState(() {});
                        Navigator.pop(context);
                      },
                      height: 45.v,
                      text: "Save",
                      buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                        color: appTheme.whiteA700,
                      ),
                      // margin: EdgeInsets.only(
                      //   left: 54.h,
                      //   right: 55.h,
                      //   bottom: 27.v,
                      // ),
                      buttonStyle: CustomButtonStyles.fillPrimary,
                    ),
                  ],
                );
              },
            );
          },
          child: Row(
            children: [
              Consumer<ConnectProvider>(
                  builder: (context, connectProvider, any) {
                return Text(
                  locationController.text.isNotEmpty
                      ? locationController.text
                      : "Show all",
                  style: CustomTextStyles.bodyMediumBlack900,
                );
              }),
              CustomImageView(
                imagePath: ImageConstant.imgArrowRightPrimary,
                height: 16.v,
                width: 19.h,
                margin: EdgeInsets.only(left: 18.h),
              ),
            ],
          ),
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildFrameTwentySix(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 6.v),
          child: Text(
            "Verified Account",
            style: CustomTextStyles.bodyLargeBlack900,
          ),
        ),
        CustomCheckboxButton(
          value: verifiedAccount,
          onChange: (value) {
            setState(() {
              verifiedAccount = value;
            });
          },
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildApply(BuildContext context) {
    return CustomElevatedButton(
      onPressed: () {
        Provider.of<ConnectProvider>(context, listen: false).filterUsers(
          gender,
          _currentRangeValues,
          locationController.text,
          verifiedAccount,
        );
        Navigator.pop(context);
      },
      height: 45.v,
      text: "Apply",
      margin: EdgeInsets.only(
        left: 54.h,
        right: 55.h,
        bottom: 27.v,
      ),
      buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
        color: appTheme.whiteA700,
      ),
      buttonStyle: CustomButtonStyles.fillPrimary,
    );
  }
}
