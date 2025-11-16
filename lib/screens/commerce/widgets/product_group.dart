import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/screens/commerce/presentation/commerce/product_information.dart';
import 'package:twogeda/screens/commerce/provider/commerce_provider.dart';

import '../model/product.dart';
import 'product_card.dart';

class ProductGroup extends StatelessWidget {
  const ProductGroup({
    super.key,
    required this.width,
    required this.height,
    required this.title,
    required this.hasmore,
    this.count = 1,
    required this.category,
  });

  final double width;
  final double height;
  final String title;
  final bool hasmore;
  final int category;
  final int count;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: width * .05),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                  fontSize: 18,
                ),
              ),
              if (hasmore)
                TextButton(
                  onPressed: () {
                    print(category);
                    Provider.of<CommerceProvider>(context, listen: false)
                        .setselectedcategory(category);
                  },
                  child: const Text("View all", style: TextStyle(fontSize: 14)),
                ),
            ],
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          height: width / height < 0.9 ? height * .5 : height * .9,
          width: width * .9,
          child: Consumer<CommerceProvider>(
            builder: (context, commerceProvider, child) {
              final products =
                  commerceProvider.categorizedProducts[category] ?? [];
              return GridView.builder(
                physics: const NeverScrollableScrollPhysics(),
                itemCount: products.length > 2 ? 2 : products.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  childAspectRatio: 2 / 5,
                  crossAxisSpacing: 8.0,
                  mainAxisSpacing: 8.0,
                ),
                itemBuilder: (context, index) {
                  final product = products[index];
                  return ProductCard(
                    width: width * .9,
                    onTap: () {
                      Provider.of<CommerceProvider>(context, listen: false)
                          .getproduct(product["id"]);
                      Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => ProductInformation(
                          productid: product["id"],
                        ),
                      ));
                    },
                    mystore: false,
                    networkimage: product["product_image"] ?? '',
                    name: product["name"] ?? '',
                    price: product["price"] ?? '',
                    onshoppingCartTapped: () {
                      print(product);
                      Provider.of<CommerceProvider>(context, listen: false)
                          .addtoCart(product, 1);
                    },
                  );
                },
              );
            },
          ),
        ),
      ],
    );
  }
}
