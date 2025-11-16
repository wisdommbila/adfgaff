import 'package:flutter/material.dart';

class WalletInfo extends StatelessWidget {
  final double balance;

  const WalletInfo({
    super.key,
    required this.balance,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Pay from wallet', style: TextStyle(fontSize: 16)),
            Text('₦$balance',
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
          ],
        ),
        Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(16))),
                    textStyle: const TextStyle(color: Colors.white)),
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Text('Fund wallet',
                      style: TextStyle(color: Colors.white)),
                ),
              ),
            ]),
      ],
    );
  }
}
