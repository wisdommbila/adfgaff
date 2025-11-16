import 'package:twogeda/core/app_export.dart';
import 'package:shimmer/shimmer.dart';
import 'package:flutter/material.dart';

class HomeShimmers extends StatelessWidget {
  const HomeShimmers({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(20, (i) {
        return Shimmer.fromColors(
          baseColor: appTheme.gray300,
          highlightColor: appTheme.whiteA700,
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Column(
              children: [
                Row(
                  children: [
                    Container(
                      height: 35.0,
                      width: 35.0,
                      decoration: BoxDecoration(
                        color: appTheme.whiteA700,
                        borderRadius: BorderRadius.circular(70),
                      ),
                    ),
                    SizedBox(
                      width: 10.h,
                    ),
                    Container(
                      height: 35,
                      width: SizeUtils.width * 0.75,
                      decoration: BoxDecoration(
                        color: appTheme.whiteA700,
                        borderRadius: BorderRadius.circular(12),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: 10.v,
                ),
                Container(
                  height: 250.v,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: appTheme.whiteA700,
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                SizedBox(
                  height: 10.v,
                ),
                // Container(
                //   height: 35,
                //   width: double.infinity,
                //   decoration: BoxDecoration(
                //     color: appTheme.whiteA700,
                //     borderRadius: BorderRadius.circular(12),
                //   ),
                // ),
              ],
            ),
          ),
        );
      }),
    );
  }
}
