import 'package:flutter/material.dart';
import 'package:clipboard/clipboard.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/theme/theme_export.dart';
import 'package:twogeda/widgets/adverts_widget.dart';

import '../../../../widgets/SideBar/sidebar_layout.dart';
import '../../../../widgets/admob_widget.dart';

class SuccessPage extends StatelessWidget {
  const SuccessPage({super.key, required this.ticketId});
  final String ticketId;
  void copyToClipboard(BuildContext context, String textToCopy) {
    FlutterClipboard.copy(textToCopy).then((_) {
      final snackBar = SnackBar(
        backgroundColor: const Color(0xff4e0ca2),
        content: Text('Copied to clipboard: $textToCopy'),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    }).catchError((error) {
      final snackBar = SnackBar(
        content: Text('Failed to copy to clipboard: $error'),
      );
      ScaffoldMessenger.of(context).showSnackBar(snackBar);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Spacer(),
              Image.asset('assets/success.png'),
              const Text(
                textAlign: TextAlign.center,
                "Your event has been created",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Text(
                textAlign: TextAlign.center,
                "You can now share your unique ticket links to your attendees",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              Container(
                //width: MediaQuery.of(context).size.width * 0.7,
                decoration: BoxDecoration(
                  color: appTheme.gray300,
                ),
                child: Center(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('https://2geda.net/tickets/$ticketId'),
                      IconButton(
                        onPressed: () {
                          copyToClipboard(
                              context, 'https://2geda.net/tickets/$ticketId');
                        },
                        icon: const Icon(
                          Icons.copy,
                          size: 15,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(
                height: 40,
              ),
              const Spacer(),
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
                  backgroundColor: const Color(0xff4e0ca2),
                  minimumSize: const Size(500, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30),
                  ),
                ),
                child: Text(
                  "Continue to Home",
                  style: theme.textTheme.titleMedium!.copyWith(
                    color: appTheme.whiteA700,
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              // MyBannerAdWidget(
              //   adSize: AdSize.largeBanner,
              // ),
            ],
          ),
        ),
      ),
    );
  }
}
