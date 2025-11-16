import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProductCard extends StatelessWidget {
  const ProductCard({
    super.key,
    required this.width,
    this.mystore = false,
    required this.networkimage,
    required this.name,
    required this.price,
    this.onshoppingCartTapped, this.onTap,
  });

  final double width;
  final bool mystore;
  final String networkimage;
  final String name;
  final double price;
  final void Function()? onshoppingCartTapped;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(
          Radius.circular(4),
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: width * 0.45,
              height: width * 0.45,
              decoration: BoxDecoration(
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(networkimage),
                    fit: BoxFit.contain,
                  ),
                  color: Colors.white,
                  borderRadius: const BorderRadius.all(Radius.circular(16))),
              child: Stack(
                children: [
                  Positioned(
                    bottom: 10,
                    left: 10,
                    child: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 5),
                      decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(50.0)),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          Icon(
                            Icons.star,
                            color: Colors.yellow[800],
                            size: 20,
                          ),
                          const Text("4.5")
                        ],
                      ),
                    ),
                  ),
                  mystore
                      ? Container()
                      : Positioned(
                          top: 10,
                          right: 10,
                          child: CircleAvatar(
                            backgroundColor: Colors.purple[100],
                            child: IconButton(
                              icon: const Icon(
                                Icons.shopping_cart_checkout_outlined,
                                color: Colors.grey,
                              ),
                              onPressed: onshoppingCartTapped,
                            ),
                          ),
                        ),
                ],
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontSize: 15, color: Colors.grey),
                ),
                mystore
                    ? IconButton(
                        icon: const Icon(Icons.more_horiz),
                        onPressed: () {},
                      )
                    : Container(),
              ],
            ),
            const SizedBox(
              height: 5,
            ),
            Text(
              "₦$price",
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(
              height: 5,
            ),
            mystore
                ? Container()
                : ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0)),
                      fixedSize: Size(width * 0.45, width * 0.075),
                    ),
                    child: const Text(
                      "Buy Now",
                      style: TextStyle(color: Colors.white),
                    ))
          ],
        ),
      ),
    );
  }
}
