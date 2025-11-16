import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/commerce/presentation/product_detail/cart.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/mystore.dart';
import 'package:twogeda/screens/commerce/provider/commerce_provider.dart';
import 'package:twogeda/screens/commerce/widgets/cartegory_widget.dart';
import 'package:twogeda/screens/commerce/presentation/commerce/manage_store.dart';

import '../../../../constants/app_constants.dart';
import '../../widgets/selectedcategory_screen.dart';
import 'top_product.dart';

class CommerceDirectoryScreen extends StatefulWidget {
  const CommerceDirectoryScreen({super.key, this.selectedtab = 0});
  final int selectedtab;

  @override
  State<CommerceDirectoryScreen> createState() =>
      _CommerceDirectoryScreenState();
}

class _CommerceDirectoryScreenState extends State<CommerceDirectoryScreen> {
  late int selectedTab = widget.selectedtab;

  @override
  void initState() {
    super.initState();
    selectedTab = widget.selectedtab;
  }

  void changeTab(int index) {
    setState(() {
      selectedTab = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final width = size.width;

    return Scaffold(
      backgroundColor: Colors.grey.shade100,
      appBar: AppBar(
        backgroundColor: const Color(0xff4e0ca2),
        leading: Padding(
          padding: const EdgeInsets.all(4.0),
          child: Image.asset(whiteIcon),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.white),
        titleTextStyle: const TextStyle(color: Colors.white),
        title: const Text("Commerce"),
        actions: [
          IconButton(
            onPressed: () {
              // Navigator.of(context).push(
              //   MaterialPageRoute(
              //     builder: (_) => const SearchPage(),
              //   ),
              // );
            },
            icon: const Icon(
              Icons.search,
            ),
          ),
          IconButton(
            onPressed: () {
              Provider.of<CommerceProvider>(context, listen: false).fetchCart();
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) {
                    return const CartScreen();
                  },
                ),
              );
            },
            icon: const Icon(
              Icons.shopping_cart,
              // color: Colors.black,
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const Divider(height: 2, color: Colors.grey),
            Container(
              color: const Color(0xff4e0ca2),
              child: SizedBox(
                height: width * .25,
                child: Consumer<CommerceProvider>(
                    builder: (context, commerceProvider, child) {
                  return Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          return CategoryComponent(
                            onTap: () {
                              commerceProvider.setselectedcategory(index);
                            },
                            radius: width * .05,
                            imgUrl: commerceProvider.categoryMap.keys
                                .elementAt(index),
                            // imgUrl: clothingimg,
                            cartName: commerceProvider.categoryMap.values
                                .elementAt(index),
                            isonline: false,
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            width: 10,
                          );
                        },
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        itemCount: commerceProvider.categoryMap.keys.length,
                      ));
                }),
              ),
            ),
            Consumer<CommerceProvider>(
                builder: (context, commerceProvider, child) {
              return commerceProvider.selectedcategor == null
                  ? Column(
                      children: [
                        Row(
                          children: [
                            InkWell(
                              onTap: () {
                                changeTab(0);
                              },
                              child: Container(
                                width: size.width * .5,
                                padding: EdgeInsets.zero,
                                height: 50.v,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(8.0)),
                                  color: selectedTab == 0
                                      ? Colors.orange
                                      : Colors.grey.shade300,
                                ),
                                child: Center(
                                    child: Text(
                                  "Top Products",
                                  style: TextStyle(
                                      color: selectedTab == 0
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.bold),
                                )),
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                changeTab(1);
                              },
                              child: Container(
                                width: size.width * .5,
                                height: 50.v,
                                padding: EdgeInsets.zero,
                                decoration: BoxDecoration(
                                  borderRadius: const BorderRadius.only(
                                      bottomRight: Radius.circular(8.0)),
                                  color: selectedTab == 1
                                      ? Colors.orange
                                      : Colors.grey.shade300,
                                ),
                                child: Center(
                                    child: Text(
                                  "Manage store",
                                  style: TextStyle(
                                      color: selectedTab == 1
                                          ? Colors.white
                                          : Colors.black,
                                      fontWeight: FontWeight.bold),
                                )),
                              ),
                            )
                          ],
                        ),
                        SizedBox(
                          height: 20.v,
                        ),
                        SizedBox(
                          height: size.height * .9,
                          child: selectedTab == 0
                              ? const TopProduct()
                              : const ManageStore(),
                        )
                      ],
                    )
                  : (commerceProvider.selectedcategor! <
                          commerceProvider.categoryMap.length)
                      ? SelectedcategoryScreen(
                          categoryindex: commerceProvider.selectedcategor!,
                        )
                      : MyStore(storeid: commerceProvider.storeid,);
            }),
          ],
        ),
      ),
    );
  }
}
