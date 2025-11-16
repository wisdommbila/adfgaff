import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class StoreCard extends StatelessWidget {
  const StoreCard({
    super.key,
    this.soldout = false,
    required this.networkimage,
    required this.name,
    required this.price,
    this.onmoreoptions,
    this.onTap,
    this.markassoldOut,
  });

  final bool soldout;
  final String networkimage;
  final String name;
  final double price;
  final void Function()? onmoreoptions;
  final void Function()? onTap;
  final void Function()? markassoldOut;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.all(
          Radius.circular(8),
        ),
      ),
      padding: const EdgeInsets.all(8),
      child: InkWell(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            AspectRatio(
              aspectRatio: 1, // Set your desired aspect ratio here
              child: Container(
                decoration: BoxDecoration(
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(networkimage),
                      fit: BoxFit.cover,
                    ),
                    color: Colors.white,
                    borderRadius: const BorderRadius.all(Radius.circular(8))),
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
                          icon: const RotatedBox(
                            quarterTurns: 1,
                            child: Icon(Icons.more_horiz),
                          ),
                          color: Colors.grey,
                          onPressed: onmoreoptions,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(
              height: 8,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  name,
                  style: const TextStyle(fontSize: 15, color: Colors.grey),
                ),
              ],
            ),
            const SizedBox(
              height: 8,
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
              height: 8,
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                      onPressed: soldout ? null : markassoldOut,
                      style: ElevatedButton.styleFrom(
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      child: Text(
                        soldout ? "Sold out" : "Mark as sold",
                        style: TextStyle(
                            color: soldout ? Colors.grey : Colors.white,
                            fontWeight: FontWeight.bold),
                      )),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
