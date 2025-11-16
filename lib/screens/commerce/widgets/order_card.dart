import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../model/product.dart';
import '../presentation/product_detail/checkout.dart';

class OrderCard extends StatelessWidget {
  const OrderCard({
    super.key,
    required this.ismessageseller,
    required this.ordercount,
    required this.price,
    required this.productname,
  });
  final bool ismessageseller;
  final Product productname;
  // final String productname;

  final int ordercount;
  final int price;

  // void _incrementcounter() {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(9.0)),
      padding: const EdgeInsets.all(10),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                height: 70,
                width: 100,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    image: DecorationImage(
                        fit: BoxFit.cover,
                        image: CachedNetworkImageProvider(
                            productname.productImage!))),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      productname.name,
                      style: const TextStyle(fontSize: 17),
                    ),
                    Text(
                      "₦$price",
                      style: const TextStyle(fontSize: 17),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // IconButton(
                      //     // onPressed: _incrementcounter,
                      //     icon: const Icon(Icons.remove)),
                      Text("$ordercount"),
                      // IconButton(
                      //     // onPressed: _decrementcounter,
                      //     icon: const Icon(
                      //       Icons.add,
                      //       size: 10,
                      //     )),
                    ],
                  )
                ],
              ),
            ],
          ),
          const SizedBox(
            height: 20,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              TextButton.icon(
                  onPressed: () {},
                  style: TextButton.styleFrom(
                      iconColor: Colors.red,
                      textStyle: const TextStyle(color: Colors.red)),
                  label:
                      const Text("Remove", style: TextStyle(color: Colors.red)),
                  icon: const Icon(Icons.delete)),
              ElevatedButton.icon(
                onPressed: () {
                  ismessageseller
                      ? null
                      : Navigator.push(
                          context,
                          MaterialPageRoute<void>(
                            builder: (BuildContext context) => const Checkout(),
                          ),
                        );
                },
                style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.all(10),
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(4))),
                label: Text(
                  ismessageseller ? "Message seller" : "Buy Now",
                  style: const TextStyle(color: Colors.white, fontSize: 15),
                ),
                icon: Icon(
                  ismessageseller
                      ? Icons.chat_bubble_outline
                      : Icons.shopping_cart_checkout,
                  color: Colors.white,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
