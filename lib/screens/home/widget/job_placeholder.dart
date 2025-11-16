import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class JobPlaceholder extends StatelessWidget {
  const JobPlaceholder({
    super.key,
    this.onEdit,
    this.onRemove,
    required this.location,
    required this.companyName,
    required this.jobTitle,
  });
  final String jobTitle;
  final String companyName;
  final String location;
  final void Function()? onRemove;
  final void Function()? onEdit;
  @override
  Widget build(BuildContext context) {
    return Container(
      height: 120.v,
      width: double.infinity,
      padding: const EdgeInsets.all(15.0),
      margin: const EdgeInsets.symmetric(vertical: 15.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12.0),
        border: Border.all(color: appTheme.gray700),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                jobTitle,
                style: theme.textTheme.titleMedium!.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 17.fSize,
                ),
              ),
              Text(
                companyName,
                style: theme.textTheme.titleMedium!.copyWith(
                    //fontWeight: FontWeight.bold,
                    ),
              ),
              Text(
                location,
                style: theme.textTheme.titleMedium!.copyWith(
                    //fontWeight: FontWeight.bold,
                    ),
              ),
            ],
          ),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomElevatedButton(
                onPressed: onEdit,
                text: 'Edit',
                width: 80.h,
                leftIcon: Icon(
                  Icons.edit,
                  color: appTheme.whiteA700,
                ),
                buttonStyle: CustomButtonStyles.fillPrimaryTL29,
                buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                  color: appTheme.whiteA700,
                ),
              ),
              SizedBox(
                width: 10.h,
              ),
              CustomElevatedButton(
                onPressed: onRemove,
                text: '',
                height: 30,
                width: 30,
                //alignment: Alignment.center,
                leftIcon: Icon(
                  Icons.close,
                  color: appTheme.whiteA700,
                ),
                buttonStyle: CustomButtonStyles.fillPrimaryRounded,
                buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                  color: appTheme.whiteA700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
