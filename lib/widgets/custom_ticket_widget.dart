import 'package:flutter/material.dart';
import 'package:marquee/marquee.dart';
import 'package:twogeda/core/app_export.dart';

class ExchangeRateTicker extends StatelessWidget {
  final List<String> exchangeRates;

  const ExchangeRateTicker({super.key, required this.exchangeRates});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 32.0,
      margin: const EdgeInsets.symmetric(horizontal: 10.0),
      padding: const EdgeInsets.all(5.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(5.0),
        color: appTheme.whitePurple10,
      ),
      child: Center(
        child: Marquee(
          text: exchangeRates.join('   🟣   '),
          style: theme.textTheme.bodyMedium,
          scrollAxis: Axis.horizontal,
          crossAxisAlignment: CrossAxisAlignment.start,
          blankSpace: 20.0,
          velocity: 20.0,
          pauseAfterRound: const Duration(seconds: 1),
          startPadding: 10.0,
          accelerationDuration: const Duration(seconds: 1),
          accelerationCurve: Curves.linear,
          decelerationDuration: const Duration(milliseconds: 500),
          decelerationCurve: Curves.easeOut,
        ),
      ),
    );
  }
}
