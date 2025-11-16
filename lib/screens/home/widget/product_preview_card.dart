import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class ProductPreviewCard extends StatelessWidget {
  final String imageUrl;
  final String productName;
  final double productPrice;
  final double rating;

  const ProductPreviewCard({
    super.key,
    required this.imageUrl,
    required this.productName,
    required this.productPrice,
    required this.rating,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 0,
      child: Column(
        children: [
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.all(
                Radius.circular(4),
              ),
            ),
            padding: const EdgeInsets.all(8),
            child: InkWell(
              onTap: () {},
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    height: 150,
                    width: 100,
                    decoration: BoxDecoration(
                        image: DecorationImage(
                          image: CachedNetworkImageProvider(imageUrl,
                              cacheKey: productName),
                          fit: BoxFit.contain,
                        ),
                        color: Colors.white,
                        borderRadius:
                            const BorderRadius.all(Radius.circular(16))),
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
                        Positioned(
                          top: 10,
                          right: 10,
                          child: CircleAvatar(
                            backgroundColor: Colors.purple[100],
                            child: IconButton(
                              icon: const Icon(
                                Icons.shopping_cart_checkout_outlined,
                                color: Colors.grey,
                              ),
                              onPressed: () {},
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                ],
              ),
            ),
          ),
          Text(productName,
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text('\$$productPrice',
              style: const TextStyle(fontSize: 16, color: Colors.grey)),
        ],
      ),
    );
  }
}
