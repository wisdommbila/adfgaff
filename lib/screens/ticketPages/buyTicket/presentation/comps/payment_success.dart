import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../../widgets/SideBar/sidebar_layout.dart';

class PaymentSuccess extends StatelessWidget {
  const PaymentSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/success.png'),
            const Padding(
              padding: EdgeInsets.all(32.0),
              child: Text(
                  textAlign: TextAlign.center,
                  "Your ticket purchase was successful You will receive a mail containing your ticket soon.",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w400,
                  )),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const SideBarLayout(),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(500, 60),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(15),
                ),
              ),
              child: Text(
                "Back to home",
                style: TextStyle(
                  fontSize: 17,
                  fontWeight: FontWeight.w500,
                  color: appTheme.whiteA700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
