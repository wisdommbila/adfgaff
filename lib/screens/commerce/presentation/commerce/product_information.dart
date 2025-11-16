import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart' hide CarouselController;
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:rich_readmore/rich_readmore.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/app_export.dart';
// import 'package:api/models/commerce/product/product.dart';

import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/commerce/provider/commerce_provider.dart';
import 'package:twogeda/screens/commerce/widgets/salers_card.dart';

import '../../../../widgets/admob_widget.dart';
import '../../../../widgets/adverts_widget.dart';
import '../../model/product.dart';
import '../../model/product_variation.dart';
import '../../widgets/product_card.dart';

class ProductInformation extends StatefulWidget {
  const ProductInformation({super.key, required this.productid});
  final int productid;

  @override
  State<ProductInformation> createState() => _ProductInformationState();
}

enum ColorLabel {
  blue('Blue', Colors.blue),
  pink('Pink', Colors.pink),
  green('Green', Colors.green),
  yellow('Orange', Colors.orange),
  grey('Grey', Colors.grey);

  const ColorLabel(this.label, this.color);
  final String label;
  final Color color;
}

class _ProductInformationState extends State<ProductInformation> {
  void getCommerceProducts() async {
    final commerceProvider =
        Provider.of<CommerceProvider>(context, listen: false);
    commerceProvider.getproduct(widget.productid);
  }

  @override
  void initState() {
    super.initState();
    // WidgetsBinding.instance.addPostFrameCallback((_) {
    //   getCommerceProducts();
    // });
  }

  CarouselSliderController carouselController = CarouselSliderController();
  final TextEditingController stateController = TextEditingController();
  ColorLabel? selectedColor;
  String? selectedState;
  int _currentIndex = 0;
  double rating = 4.0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        shadowColor: Colors.black,
        elevation: 2,
        scrolledUnderElevation: 8.0,
        centerTitle: true,
        title: const Text(
          "Product Infomation",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
              onPressed: () {},
              icon: const RotatedBox(
                  quarterTurns: 1, child: Icon(Icons.more_horiz_rounded))),
        ],
      ),
      body: Consumer<CommerceProvider>(
          builder: (context, commerceProvider, child) {
        print(commerceProvider.aProductapi);
        List<String> productImg = [commerceProvider.aProductapi!.productImage!];
        if (commerceProvider.aProductapi != null) {
          productImg.addAll(commerceProvider.aProductapi!.subImages!
              .map((e) => e.image!)
              .toList());
        }
        if (commerceProvider.productisloading) {
          return const Center(child: CircularProgressIndicator());
        } else if (commerceProvider.aProductapi == null) {
          return const Center(
              child: Text('Check you internet or Product does not exist'));
        } else {
          final Product? product = commerceProvider.aProductapi;
          return ListView(
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 10,
                    ),
                    Stack(children: [
                      CarouselSlider(
                        carouselController: carouselController,
                        options: CarouselOptions(
                          height: 200,

                          viewportFraction: 1,
                          animateToClosest: true,

                          // onScrolled: ,
                          onPageChanged: (index, reason) {
                            _currentIndex = index;
                            setState(() {});
                          },
                          autoPlay: false,
                        ),
                        items: productImg.map((i) {
                          return Builder(builder: (BuildContext context) {
                            return Container(
                              height: 100.v,
                              width: 400.h,
                              decoration: BoxDecoration(
                                borderRadius:
                                    const BorderRadius.all(Radius.circular(8)),
                                image: DecorationImage(
                                  fit: BoxFit.cover,
                                  image: CachedNetworkImageProvider(i),
                                ),
                              ),
                            );
                          });
                        }).toList(),
                      ),
                      Positioned(
                        bottom: 10,
                        right: 10,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ...List.generate(
                                productImg.length,
                                (int index) => Builder(
                                      builder: (context) {
                                        return Padding(
                                          padding: const EdgeInsets.all(1.0),
                                          child: CircleAvatar(
                                            radius: 3,
                                            backgroundColor:
                                                _currentIndex == index
                                                    ? mypurple
                                                    : mypurple.withOpacity(0.4),
                                            child: Text("$index"),
                                          ),
                                        );
                                      },
                                    ))
                          ],
                        ),
                      ),
                    ]),
                    const SizedBox(
                      height: 10,
                    ),
                    // Text("$_currentIndex"),
                    SizedBox(
                      width: 400.h,
                      height: 70.v,
                      child: ListView.separated(
                        itemBuilder: (context, index) {
                          final gap = size.width * .1 / 5;
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: InkWell(
                              onTap: () {
                                carouselController.animateToPage(index);
                              },
                              child: Container(
                                height: 40.h,
                                width: 60.h,
                                decoration: BoxDecoration(
                                  border: _currentIndex == index
                                      ? Border.all(
                                          color: Colors.purple,
                                          width: 2,
                                        )
                                      : const Border.fromBorderSide(
                                          BorderSide.none),
                                  borderRadius: const BorderRadius.all(
                                      Radius.circular(8)),
                                  image: DecorationImage(
                                    fit: BoxFit.fill,
                                    image: CachedNetworkImageProvider(
                                        productImg[index]),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            height: 20,
                          );
                        },
                        shrinkWrap: true,
                        physics: const BouncingScrollPhysics(),
                        scrollDirection: Axis.horizontal,
                        itemCount: productImg.length,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        Container(
                          color: mypurple,
                          child: Text(commerceProvider.categoryMap.values
                              .elementAt(product!.category)),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      product.name,
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 25),
                    ),
                    const SizedBox(height: 10),

                    Text(
                      "₦${product.price}",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                    Text(
                      "Sale Location: Lagos NG",
                      style: TextStyle(color: Colors.yellow[600]),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Text(
                        "Shipping cost will be calculated based on location"),
                    const SizedBox(height: 10),

                    Row(
                      children: [
                        Row(
                          children: [
                            ...List.generate(
                                5,
                                (int index) => Builder(builder: (context) {
                                      return Icon(
                                        index < rating
                                            ? Icons.star
                                            : Icons.star_border,
                                        color: index < rating
                                            ? Colors.yellow[800]
                                            : Colors.grey,
                                        size: 17,
                                      );
                                    }))
                          ],
                        ),
                        const SizedBox(width: 10),
                        const Text("(15 ratings)"),
                      ],
                    ),
                    const SalersCard(),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const ProductDivider(
                title: "DELIVERY AND RETURNS",
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    const Text(
                      "Choose location",
                      style: TextStyle(fontWeight: FontWeight.w700),
                    ),
                    const SizedBox(height: 10),
                    DropdownMenu(
                      width: 450,
                      initialSelection: "Lagos",
                      controller: stateController,
                      requestFocusOnTap: true,
                      enableFilter: true,
                      enableSearch: true,
                      inputDecorationTheme: const InputDecorationTheme(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                        ),
                      ),

                      // label: const Text('Color'),
                      onSelected: (String? state) {
                        setState(() {
                          selectedState = state;
                        });
                      },
                      dropdownMenuEntries: ["Abuja", "Lagos", "Jos"]
                          .map<DropdownMenuEntry<String>>((String state) {
                        return DropdownMenuEntry(
                          value: state,
                          label: state,
                          enabled: true,
                          style: MenuItemButton.styleFrom(),
                        );
                      }).toList(),
                    ),
                    const SizedBox(height: 10),
                    DropdownMenu(
                      width: 450,
                      initialSelection: "Lagos",
                      controller: stateController,
                      requestFocusOnTap: true,
                      enableFilter: true,
                      enableSearch: true,
                      inputDecorationTheme: const InputDecorationTheme(
                        border: OutlineInputBorder(
                          borderSide: BorderSide(
                            width: 1,
                            style: BorderStyle.solid,
                          ),
                        ),
                      ),

                      // label: const Text('Color'),
                      onSelected: (String? state) {
                        setState(() {
                          selectedState = state;
                        });
                      },
                      dropdownMenuEntries: ["Abuja", "Lagos", "Jos"]
                          .map<DropdownMenuEntry<String>>((String state) {
                        return DropdownMenuEntry(
                          value: state,
                          label: state,
                          enabled: true,
                          style: MenuItemButton.styleFrom(),
                        );
                      }).toList(),
                    ),
                  ],
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    Icon(Icons.speed),
                    SizedBox(height: 10),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text("Door Delivery"),
                        Text("Delivery fee N2950"),
                        Text(
                          "Delivery to be completed within 2 weeks of making purchase",
                          style: TextStyle(fontSize: 9),
                        ),
                      ],
                    )
                  ],
                ),
              ),
              const SizedBox(height: 10),
              const ProductDivider(
                title: "Product Description",
              ),
              const SizedBox(height: 10),
              Builder(builder: (context) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: RichReadMoreText.fromString(
                    text: product.description,
                    textStyle: const TextStyle(color: Colors.black),
                    settings: LengthModeSettings(
                      trimLength: 400,
                      trimCollapsedText: 'Read more',
                      trimExpandedText: ' show less ',
                      onPressReadMore: () {
                        /// specific method to be called on press to show more
                      },
                      onPressReadLess: () {
                        /// specific method to be called on press to show less
                      },
                      lessStyle: const TextStyle(color: Colors.grey),
                      moreStyle: const TextStyle(color: Colors.grey),
                    ),
                  ),
                );
              }),
              const SizedBox(height: 10),
              const ProductDivider(
                title: "Product Variations",
              ),
              const SizedBox(height: 10),
              Container(
                color: Colors.white,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 200,
                      child: ListView.builder(
                        itemCount:
                            commerceProvider.aProductapi!.variations!.length,
                        itemBuilder: (context, index) {
                          print(commerceProvider.variation[index]);
                          final ProductVariation variation =
                              commerceProvider.aProductapi!.variations![index];
                          return ListTile(
                            title: Text('Product ID: ${variation.id}'),
                            subtitle: Text(
                                'Size: ${variation.size ?? 'N/A'}, Color: ${variation.color ?? 'N/A'}, Weight: ${variation.weight ?? 'N/A'}'),
                          );
                        },
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 100,
              ),
              Container(
                color: Colors.grey[100],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          const Text(
                            "REVIEWS(15)",
                            style: TextStyle(
                                fontWeight: FontWeight.bold, fontSize: 16),
                          ),
                          TextButton(
                              onPressed: () {},
                              child: const Text("view reviews"))
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    Container(
                      color: Colors.white,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16.0),
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            final gap = size.width * .1 / 5;
                            return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text("${5 - index}"),

                                  Icon(
                                    Icons.star,
                                    color: Colors.yellow[800],
                                  ),

                                  // Slider(
                                  //   value: .6,
                                  //   onChanged: (value) {},
                                  // ),
                                  SizedBox(
                                    width: size.width * .7,
                                    child: const LinearProgressIndicator(
                                      value: .6,
                                    ),
                                  ),

                                  const Text("60%")
                                ]);
                          },
                          separatorBuilder: (context, index) {
                            return const SizedBox(
                              height: 4,
                            );
                          },
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.vertical,
                          itemCount: 5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                color: Colors.grey[100],
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 10),
                    // MyBannerAdWidget(adSize: AdSize.largeBanner,),
                    const SizedBox(height: 10),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.0),
                      child: Text(
                        "Similar Items",
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 16),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: SizedBox(
                        height: size.width * .9,
                        child: ListView.separated(
                          itemBuilder: (context, index) {
                            return ProductCard(
                              width: size.width * .9,
                              networkimage:
                                  "https://2geda-backend.s3.amazonaws.com/media/product-images/product_bg-Minimal_Chair-1_1720768485099.jpg?X-Amz-Algorithm=AWS4-HMAC-SHA256&X-Amz-Credential=AKIA47CRZUEMQHNTUPU5%2F20240726%2Feu-north-1%2Fs3%2Faws4_request&X-Amz-Date=20240726T132458Z&X-Amz-Expires=3600&X-Amz-SignedHeaders=host&X-Amz-Signature=d9e69717200be2b58f70cbb8dcd7fd1eceb8b6545c9b3fc708eedbf3075acdbc",
                              name: "Minimal Chair",
                              price: 2000.0,
                            );
                          },
                          separatorBuilder: (context, index) {
                            return SizedBox(
                              width: size.width * .1,
                            );
                          },
                          shrinkWrap: true,
                          physics: const BouncingScrollPhysics(),
                          scrollDirection: Axis.horizontal,
                          itemCount: 100,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 100)
            ],
          );
        }
      }),
    );
  }

  String? youCanTemporarilyDeactivate = "";

  List<String> radioList = [
    "lbl_24_hours",
    "lbl_7_days",
    "lbl_1_month2",
    "lbl_6_months"
  ];

  Widget _buildYouCanTemporarilyDeactivate(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 248.h),
      child: Column(
        children: [
          Padding(
              padding: EdgeInsets.only(right: 5.h),
              child: CustomRadioButton(
                  text: "24 hours",
                  value: radioList[0],
                  groupValue: youCanTemporarilyDeactivate,
                  padding: EdgeInsets.symmetric(vertical: 2.v),
                  onChange: (value) {
                    youCanTemporarilyDeactivate = value;
                  })),
          Padding(
              padding: EdgeInsets.only(top: 12.v, right: 21.h),
              child: CustomRadioButton(
                  text: "7 days",
                  value: radioList[1],
                  groupValue: youCanTemporarilyDeactivate,
                  padding: EdgeInsets.symmetric(vertical: 1.v),
                  onChange: (value) {
                    youCanTemporarilyDeactivate = value;
                  })),
          Padding(
              padding: EdgeInsets.only(top: 12.v, right: 7.h),
              child: CustomRadioButton(
                  text: "1 month",
                  value: radioList[2],
                  groupValue: youCanTemporarilyDeactivate,
                  padding: EdgeInsets.symmetric(vertical: 2.v),
                  onChange: (value) {
                    youCanTemporarilyDeactivate = value;
                  })),
          Padding(
            padding: EdgeInsets.only(top: 12.v),
            child: CustomRadioButton(
              text: "6 months",
              value: radioList[3],
              groupValue: youCanTemporarilyDeactivate,
              padding: EdgeInsets.symmetric(vertical: 2.v),
              onChange: (value) {
                youCanTemporarilyDeactivate = value;
              },
            ),
          ),
        ],
      ),
    );
  }
}

class ProductDivider extends StatelessWidget {
  const ProductDivider({
    super.key,
    required this.title,
  });
  final String title;

  @override
  Widget build(BuildContext context) {
    return Container(
        color: Colors.grey[200],
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
        ));
  }
}
