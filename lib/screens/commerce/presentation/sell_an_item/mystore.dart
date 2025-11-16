import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/utils/size_utils.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/myorder.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/sell_an_item.dart';
import 'package:twogeda/screens/commerce/widgets/store_card.dart';
import 'package:twogeda/screens/home/widget/home_shimmers.dart';

import '../../../../widgets/admob_widget.dart';
import '../../../../widgets/adverts_widget.dart';
import '../../../home/widget/error_widget.dart';
import '../../provider/commerce_provider.dart';
import '../../widgets/product_card.dart';
import '../../widgets/product_group.dart';

class MyStore extends StatefulWidget {
  const MyStore({super.key, required this.storeid});
  final int storeid;

  @override
  State<MyStore> createState() => _MyStoreState();
}

class _MyStoreState extends State<MyStore> {
  @override
  void showMarkasSolddialogy() {
    showDialog(
      useSafeArea: false,
      context: context,
      builder: (context) {
        return AlertDialog(
          //clipBehavior: Clip.hardEdge,
          contentPadding: EdgeInsets.zero,
          actionsAlignment: MainAxisAlignment.spaceBetween,
          title: const Center(child: Text("Mark as sold?")),
          actions: [
            TextButton(
              onPressed: () {},
              child: const Text("Cancel",
                  style: TextStyle(
                      color: Colors.grey, fontWeight: FontWeight.bold)),
            ),
            TextButton(
              onPressed: () {},
              child: const Text("Mark as sold",
                  style: TextStyle(
                    color: Colors.red,
                    fontWeight: FontWeight.bold,
                  )),
            )
          ],
          content: const Padding(
            padding: EdgeInsets.all(8.0),
            child: Text(
              "Marking this item as sold will remove it from the \n product pages and can only be viewed by you.\n Are you sure you want to mark as sold?",
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.grey),
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
        backgroundColor: Colors.grey.shade200,
        appBar: AppBar(
            iconTheme: const IconThemeData(color: Colors.white),
            backgroundColor: const Color(0xff4e0ca2),
            title: const Text(
              "My Store",
              style: TextStyle(color: Colors.white),
            ),
            centerTitle: true,
            surfaceTintColor: Colors.white,
            elevation: 1.0,
            actions: [
              Padding(
                padding: const EdgeInsets.all(4.0),
                child: Image.asset(whiteIcon),
              ),
            ]),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const SellAnItem(),
              ),
            );
          },
          backgroundColor: const Color(0xff4e0ca2),
          shape: const CircleBorder(),
          child: const Icon(Icons.add, color: Colors.white),
        ),
        body: SingleChildScrollView(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) => const MyOrders(),
                      ),
                    );
                  },
                  child: Container(
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(9.0),
                        border: Border.all()),
                    padding: const EdgeInsets.all(4),
                    child: const ListTile(
                      leading: Icon(
                        Icons.feed_outlined,
                        size: 18,
                      ),
                      title: Text(
                        "My Orders",
                        style: TextStyle(fontSize: 18),
                      ),
                      subtitle:
                          Text("View order history and perform fulfilments"),
                    ),
                  ),
                ),
              ),
              const Padding(
                padding: EdgeInsets.all(8.0),
                child: Row(children: [
                  Text(
                    "My products",
                    style: TextStyle(fontWeight: FontWeight.bold),
                  )
                ]),
              ),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: StaggeredGrid.count(
                  crossAxisCount: 4,
                  axisDirection: AxisDirection.down,
                  mainAxisSpacing: 10,
                  crossAxisSpacing: 10,
                  children: [
                    ...List.generate(
                      100,
                      (index) {
                        if (index == 0) {
                          return StaggeredGridTile.count(
                              crossAxisCellCount: 2,
                              mainAxisCellCount: 3,
                              child: StoreCard(
                                // width: size.width * .9,
                                networkimage:
                                    "https://2geda-backend.s3.amazonaws.com/media/product-images/product_bg-Minimal_Chair-1_1720768485099.jpg?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA47CRZUEMQHNTUPU5%2F20240805%2Feu-north-1%2Fs3%2Faws4_request&X-Amz-Date=20240805T203858Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=d7ad6cb5856f5c380dc4d02a07c4681dcd1d4fbe0bfc9aa95dcccacc294fee6d",
                                name: "Minimal chair",
                                soldout: false,
                                markassoldOut: showMarkasSolddialogy,
                                price: 2200,
                                // onshoppingCartTapped: () {
                                //   Provider.of<CommerceProvider>(context,
                                //           listen: false)
                                //       .addtoCart(products.);
                                // },
                              ));
                        }
                        if (index % 5 == 0) {
                          return StaggeredGridTile.count(
                            crossAxisCellCount: 4,
                            mainAxisCellCount: 1,
                            child: _buildAdvertsWidget(),
                          );
                        } else {
                          return StaggeredGridTile.count(
                              crossAxisCellCount: 2,
                              mainAxisCellCount: 3,
                              child: StoreCard(
                                // width: size.width * .9,
                                networkimage:
                                    "https://2geda-backend.s3.amazonaws.com/media/product-images/product_bg-Minimal_Chair-1_1720768485099.jpg?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA47CRZUEMQHNTUPU5%2F20240731%2Feu-north-1%2Fs3%2Faws4_request&X-Amz-Date=20240731T130434Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=1b3c268b0038359d0d72c730e135bc4a61ec3df17a2ec7b2b6c4dc488875b9f9",
                                name: "Minimal chair",
                                soldout: true,
                                markassoldOut: showMarkasSolddialogy,
                                price: 2200,
                              ));
                        }
                      },
                    ),
                  ],
                ),
              )
            ],
          ),
        ));
  }

  Widget _buildAdvertsWidget() {
    return SizedBox();
      // MyBannerAdWidget(adSize: AdSize.largeBanner,);
  }
}
