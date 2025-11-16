import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/screens/commerce/presentation/product_detail/checkout.dart';

import '../../model/product.dart';
import '../../provider/commerce_provider.dart';
import '../../widgets/order_card.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    const gap = SizedBox(height: 10);
    final size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: Colors.grey.shade100.withOpacity(.5),
      appBar: AppBar(
        scrolledUnderElevation: 8.0,
        title: const Text(
          "Cart",
          style: TextStyle(fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            gap,
            Container(
              decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(9.0)),
              padding: const EdgeInsets.all(10),
              child: const ListTile(
                leading: Icon(
                  Icons.feed_outlined,
                  size: 18,
                ),
                title: Text(
                  "Order history",
                  style: TextStyle(fontSize: 18),
                ),
                trailing: Icon(
                  Icons.arrow_forward_ios,
                  size: 15,
                ),
              ),
            ),
            gap,
            SizedBox(
              height: size.height * .7,
              child: Consumer<CommerceProvider>(
                  builder: (context, commerceProvider, child) {
                if (commerceProvider.cartisloading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (commerceProvider.cartapi.isEmpty) {
                  return const Center(
                      child: Text('No products available in cart'));
                } else {
                  return ListView.builder(
                      itemCount: commerceProvider.cartapi.length,
                      itemBuilder: (context, index) {
                        return OrderCard(
                          ismessageseller: false,
                          ordercount: commerceProvider.cartapi[index].quantity,
                          price: commerceProvider.cartapi[index].totalPrice!,
                          productname: commerceProvider.cartapi[index].product,
                        );
                      });
                }
              }),
            )
          ],
        ),
      ),
    );
  }
}
