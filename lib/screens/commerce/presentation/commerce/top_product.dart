import 'package:api/models/commerce/product/product_sub_image.dart';
import 'package:api/models/commerce/product/product_variation.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/utils/size_utils.dart';
import 'package:twogeda/screens/business/presentation/business.dart';
import 'package:twogeda/screens/commerce/presentation/commerce/product_information.dart';
import 'package:twogeda/screens/commerce/widgets/product_card.dart';
import 'package:api/models/commerce/product/product.dart';
import 'package:twogeda/screens/commerce/widgets/product_group.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/home/widget/home_shimmers.dart';

import '../../../../widgets/admob_widget.dart';
import '../../../../widgets/adverts_widget.dart';
import '../../../auth/token_manager.dart';
import '../../provider/commerce_provider.dart';

class TopProduct extends StatefulWidget {
  const TopProduct({super.key});

  @override
  State<TopProduct> createState() => _TopProductState();
}

class _TopProductState extends State<TopProduct> {
  void getCommerceProducts() async {
    final commerceProvider =
        Provider.of<CommerceProvider>(context, listen: false);
    final authToken = await TokenManager().getToken();
    commerceProvider.fetchProducts(authToken!);
  }

  @override
  void initState() {
    super.initState();
    getCommerceProducts();
  }

  @override
  Widget build(BuildContext context) {
    const Color color = Colors.black;
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return ListView(
      children: [
        _buildBusinessDirectoryBanner(width, color),
        const SizedBox(height: 10),
        _buildProductListWithAdverts(context, width, height),
        const SizedBox(height: 100),
      ],
    );
  }

  Widget _buildBusinessDirectoryBanner(double width, Color color) {
    return SizedBox(
      width: width,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: width * .05),
        child: Container(
          width: width * .90,
          height: width * .90 / 2.9,
          decoration: BoxDecoration(
            color: Colors.blueAccent[100],
            borderRadius: const BorderRadius.all(Radius.circular(8)),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                Text(
                  "Business Directory",
                  style: TextStyle(
                    color: color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  "Explore our comprehensive business directory that contains all businesses around the world",
                  style: TextStyle(color: color),
                  textAlign: TextAlign.center,
                ),
                TextButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute<void>(
                        builder: (BuildContext context) =>
                            const BusinessDirectorycreen(),
                      ),
                    );
                  },
                  child: const Text("Explore now"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildProductListWithAdverts(
      BuildContext context, double width, double height) {
    return Consumer<CommerceProvider>(
        builder: (context, commerceProvider, child) {
      if (commerceProvider.isLoading) {
        return const HomeShimmers();
        // return const Center(child: CircularProgressIndicator());
      } else if (commerceProvider.productsapi.isEmpty) {
        return Column(
          children: [
            const CustomErrorWidget(title: 'No products available'),
            IconButton(
                onPressed: () {
                  getCommerceProducts();
                },
                icon: const Icon(Icons.replay))
          ],
        );
      } else {
        final int totalCategories = commerceProvider.categories.length;
        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: (totalCategories / 2).ceil() * 3,
          itemBuilder: (context, index) {
            if (index % 3 == 2) {
              return _buildAdvertsWidget();
            } else {
              final categoryIndex = (index ~/ 3) * 2 + (index % 3);
              if (categoryIndex < totalCategories) {
                final int category = commerceProvider.categorizedProducts.keys
                    .elementAt(categoryIndex);
                return ProductGroup(
                  width: width,
                  height: height * 0.6,
                  title:
                      commerceProvider.categoryMap.values.elementAt(category) ??
                          '',
                  hasmore: commerceProvider.categorizedProducts.keys.length > 2,
                  category: category,
                  count: 2,
                );
              } else {
                return const SizedBox.shrink();
              }
            }
          },
        );
      }
    });
  }

  Widget _buildAdvertsWidget() {
    return SizedBox();
      // MyBannerAdWidget(adSize: AdSize.largeBanner,);
  }
}
