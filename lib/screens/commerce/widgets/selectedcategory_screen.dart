import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/screens/commerce/widgets/product_card.dart';

import '../provider/commerce_provider.dart';

class SelectedcategoryScreen extends StatelessWidget {
  const SelectedcategoryScreen({super.key, required this.categoryindex});
  final int categoryindex;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Consumer<CommerceProvider>(
        builder: (context, commerceProvider, child) {
      return Column(
        children: [
          ListTile(
            leading: IconButton(
                onPressed: () {
                  commerceProvider.clearselectedcategory();
                },
                icon: const Icon(Icons.arrow_back)),
            title: Text(
              commerceProvider.categoryMap.values.elementAt(categoryindex),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            trailing: const Icon(Icons.search),
          ),
          commerceProvider.categorizedProducts[categoryindex] == null
              ? const Center(child: Text("No Product in this category"))
              : SizedBox(
                  height: size.height * .7,
                  width: size.width * .9,
                  child: GridView.builder(
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        childAspectRatio: 2 / 5,
                        crossAxisSpacing: 8.0,
                        mainAxisSpacing: 8.0,
                      ),
                      itemCount: commerceProvider
                          .categorizedProducts[categoryindex]!.length,
                      itemBuilder: (context, index) {
                        final products = commerceProvider
                            .categorizedProducts[categoryindex]![index];
                        return ProductCard(
                          width: size.width * .9,
                          networkimage: products["product_image"],
                          name: products["name"],
                          mystore: false,
                          price: products["price"],
                          onshoppingCartTapped: () {
                            Provider.of<CommerceProvider>(context,
                                    listen: false)
                                .addtoCart(products, 1);
                          },
                        );
                      }),
                ),
        ],
      );
    });
  }
}
