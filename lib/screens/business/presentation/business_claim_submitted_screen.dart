import 'package:flutter/material.dart';

class BusinessClaimSubmittedScreen extends StatelessWidget {
  const BusinessClaimSubmittedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          title: const Text("Claim Business"),
          centerTitle: true,
          backgroundColor: Colors.white,
          surfaceTintColor: Colors.white,
          shadowColor: Colors.grey,
          elevation: 8.0,
          leading: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/images/logo.png"),
          )),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Image.asset("assets/images/success.png"),
            const Text(
              "Thank you for submiting your business claim. We are reviewing your details for accuracy and security. Watch your email for confirmation and further instructions.",
              textAlign: TextAlign.center,
            ),
            Center(
              child: MaterialButton(
                minWidth: double.maxFinite,
                onPressed: () => Navigator.of(context).popUntil(
                  (route) => route.isFirst,
                ),
                color: Theme.of(context).primaryColor,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  "Continue",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
