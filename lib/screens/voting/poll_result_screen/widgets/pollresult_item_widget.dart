import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class PollVoter extends StatelessWidget {
  const PollVoter({super.key, required this.voter});
  final ProfileInfo voter;
  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.maxFinite,
      padding: EdgeInsets.symmetric(horizontal: 13.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          CustomImageView(
            imagePath: voter.profilePicture != null
                ? voter.profilePicture!.isNotEmpty
                    ? voter.profilePicture
                    : ImageConstant.imgEllipse17
                : ImageConstant.imgEllipse17,
            height: 53.v,
            width: 56.h,
            radius: BorderRadius.circular(
              28.h,
            ),
            margin: EdgeInsets.only(top: 10.v),
          ),
          Padding(
            padding: EdgeInsets.only(
              left: 7.h,
              top: 9.v,
              bottom: 2.v,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "${voter.lastName} ${voter.lastName}",
                  style: theme.textTheme.titleMedium,
                ),
                SizedBox(height: 4.v),
                Text(
                  '@${voter.username}',
                  style: CustomTextStyles.bodySmallBlack900,
                ),
                // Text(
                //   '${voter.}',
                //   style: CustomTextStyles.bodySmallBlack900_1,
                // ),
              ],
            ),
          ),
          const Spacer(),
          CustomElevatedButton(
            // onPressed: ()async {
            //
            // },
            height: 30.v,
            width: 93.h,
            text: "Stick",
            margin: EdgeInsets.only(
              top: 10.v,
              bottom: 21.v,
            ),
            buttonTextStyle: theme.textTheme.labelLarge!,
          ),
        ],
      ),
    );
  }
}
