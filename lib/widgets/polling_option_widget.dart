import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class PollOptionWidget extends StatelessWidget {
  final String optionText;
  final int voteCount;
  final int totalVotes;
  final void Function()? onVote;
  const PollOptionWidget({
    super.key,
    required this.optionText,
    required this.voteCount,
    required this.totalVotes,
    this.onVote,
  });

  @override
  Widget build(BuildContext context) {
    final double votePercentage = totalVotes > 0
        ? (voteCount / totalVotes) * 100
        : 0; // Calculate vote percentage

    return GestureDetector(
      onTap: onVote,
      child: Container(
        height: 70.v,
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(optionText),
            const SizedBox(height: 4.0),
            Stack(
              children: [
                Container(
                  height: 20.0,
                  decoration: BoxDecoration(
                    color: appTheme.black900,
                    borderRadius: BorderRadius.circular(10.0),
                  ),
                ),
                FractionallySizedBox(
                  widthFactor: votePercentage / 100,
                  child: Container(
                    height: 20.0,
                    decoration: BoxDecoration(
                      color: theme.primaryColor,
                      borderRadius: BorderRadius.circular(10.0),
                    ),
                  ),
                ),
                Positioned(
                  right: 8.0,
                  top: 2.0,
                  child: Text(
                    '${votePercentage.toStringAsFixed(1)}%',
                    style: theme.textTheme.bodySmall!.copyWith(
                      fontFamily: 'Poppins',
                      color: appTheme.whiteA700,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
