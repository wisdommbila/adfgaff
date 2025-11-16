import 'package:dotted_button/dotted_button.dart';
import 'package:flutter/material.dart' hide Preview;
import 'package:provider/provider.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/review_product.dart';
import 'package:twogeda/screens/commerce/sort_by_category.dart';

import '../../../../constants/app_constants.dart';
import '../../provider/commerce_provider.dart';
import '../../sort_by_location.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custombutton.dart';
import '../../widgets/custominput.dart';
import 'productinfo_1.dart';
import 'productinfo_2.dart';

class SellAnItem extends StatefulWidget {
  const SellAnItem({super.key});

  @override
  _SellAnItemState createState() => _SellAnItemState();
}

class _SellAnItemState extends State<SellAnItem> {
  final PageController _pageController = PageController();

  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final gap = SizedBox(
      height: size.height * .02,
    );
    return Scaffold(
        appBar: AppBar(
          title: const Text('Sell an item'),
          leading: IconButton(
            icon: const Icon(Icons.arrow_back),
            onPressed: () {
              if (_currentIndex == 0) {
                Navigator.of(context).pop();
              } else {
                _pageController.jumpToPage(0);
              }
            },
          ),
          centerTitle: true,
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          surfaceTintColor: Colors.white,
          shadowColor: Colors.grey,
          elevation: 1.0,
          actions: [
            IconButton(
              icon: Image.asset("assets/Storefront.png"),
              onPressed: () {},
            )
          ],
        ),
        body: Padding(
          padding: const EdgeInsets.only(top: 8.0),
          child: Stack(
            children: [
              Positioned.fill(
                child: PageView(
                  controller: _pageController,
                  onPageChanged: (index) {
                    setState(() {
                      _currentIndex = index;
                    });
                  },
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Consumer<CommerceProvider>(
                          builder: (context, commerceProvider, child) {
                        return SetProductinfo(
                          gap: gap,
                          currency: commerceProvider.currenys,
                          descriptionController:
                              commerceProvider.descriptionController,
                          itemPriceController:
                              commerceProvider.itemPriceController,
                          onChangedCurrency: commerceProvider.onchangeCurrency,
                          productNameController:
                              commerceProvider.productNameController,
                          selectedCurrency: commerceProvider.selectedCurrency,
                          size: size,
                        );
                      }),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 8.0),
                      child: Consumer<CommerceProvider>(
                          builder: (context, commerceProvider, child) {
                        return SetProductinfotwo(
                          currency: commerceProvider.currenys,
                          gap: gap,
                          size: size,
                          // showVariationDialog: showvariationdialogy(),
                        );
                      }),
                    ),
                    const Preview()
                  ],
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: Container(
                  color: Colors.white,
                  width: MediaQuery.of(context).size.width,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Consumer<CommerceProvider>(
                          builder: (context, formProvider, child) {
                        return ElevatedButton(
                          onPressed: formProvider.validatepage(_currentIndex)
                              ? () {
                                  if (_currentIndex < 1) {
                                    _pageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.ease,
                                    );
                                  } else {
                                    _pageController.nextPage(
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.ease,
                                    );
                                    // Handle publish action
                                  }
                                }
                              : null,
                          style: ElevatedButton.styleFrom(
                              fixedSize:
                                  Size(size.width * .8, size.width * .09),
                              textStyle: const TextStyle(color: Colors.white)),
                          child: Text(
                              _currentIndex < 2 ? 'Next' : 'Publish this item',
                              style: const TextStyle(color: Colors.white)),
                        );
                      }),
                      gap,
                      SizedBox(
                        width: size.width * .8,
                        child: LinearProgressIndicator(
                          borderRadius: BorderRadius.circular(4),
                          minHeight: .01 * size.height,
                          value: (_currentIndex + 1) / 3,
                          backgroundColor: Colors.grey.shade100,
                        ),
                      ),
                      gap,
                      gap,
                    ],
                  ),
                ),
              ),
            ],
          ),
        ));
  }
}
