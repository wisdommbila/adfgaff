import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../theme/theme_helper.dart';

class TicketShimmerLoadingWidget extends StatelessWidget {
  const TicketShimmerLoadingWidget({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TicketShimmer(),
            TicketShimmer(),
            TicketShimmer(),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TicketShimmer(),
            TicketShimmer(),
            TicketShimmer(),
          ],
        ),
        SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TicketShimmer(),
            TicketShimmer(),
            TicketShimmer(),
          ],
        ),
      ],
    );
  }
}

class TicketShimmer extends StatelessWidget {
  const TicketShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: appTheme.gray300,
      highlightColor: appTheme.whiteA700,
      child: Container(
        height: 150,
        width: 120,
        decoration: BoxDecoration(
            color: appTheme.whiteA700,
            borderRadius: BorderRadius.circular(12)
        ),
      ),
    );
  }
}
