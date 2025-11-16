import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/screens/commerce/provider/commerce_provider.dart';
import 'package:twogeda/screens/home/widget/wallet_info.dart';

import '../../../../constants/app_constants.dart';
import '../../../home/widget/payment_summary.dart';
import '../../../home/widget/product_preview_card.dart';

class PayScreen extends StatelessWidget {
  const PayScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Pay",
          style: TextStyle(color: mypurple),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 1.0,
        actions: [
          IconButton(
            icon: Image.asset(lightlightenIcon),
            onPressed: () {},
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            const Expanded(
              child: Column(
                children: [
                  ProductPreviewCard(
                    imageUrl:
                        "https://2geda-backend.s3.amazonaws.com/media/product-images/product_bg-Minimal_Chair-1_1720768485099.jpg?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA47CRZUEMQHNTUPU5%2F20240805%2Feu-north-1%2Fs3%2Faws4_request&X-Amz-Date=20240805T203858Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=d7ad6cb5856f5c380dc4d02a07c4681dcd1d4fbe0bfc9aa95dcccacc294fee6d",
                    productName: 'Minimal chair',
                    productPrice: 239,
                    rating: 4.5,
                  ),
                  SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: PaymentSummary(
                          amount: 59.99,
                          description: 'Being payment for Product promotion',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                  WalletInfo(
                    balance: 0.0,
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
            Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Provider.of<CommerceProvider>(context, listen: false)
                            .showpreviewDialogy(context);
                      },
                      style: ElevatedButton.styleFrom(
                          shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(4))),
                          textStyle: const TextStyle(color: Colors.white)),
                      child: const Padding(
                        padding: EdgeInsets.all(8.0),
                        child: Text('Pay Now',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ),
                ]),
          ],
        ),
      ),
    );
  }
}
