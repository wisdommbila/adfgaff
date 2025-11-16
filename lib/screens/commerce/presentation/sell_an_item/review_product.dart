import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:rich_readmore/rich_readmore.dart';
import 'package:twogeda/core/utils/image_constant.dart';
import 'package:twogeda/core/utils/size_utils.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/promote_sales.dart';

import '../../../../constants/app_constants.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../provider/commerce_provider.dart';
import '../commerce/product_information.dart';

class Preview extends StatefulWidget {
  const Preview({super.key});

  @override
  State<Preview> createState() => _PreviewState();
}

class _PreviewState extends State<Preview> {
  CarouselSliderController carouselController = CarouselSliderController();
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    showpreviewDialogy() {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomImageView(
                  height: 150,
                  imagePath: ImageConstant.success,
                ),
                const SizedBox(height: 10),
                const Text("Product posted successfully!"),
                const Text("Start connecting with buyers now."),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(4)),
                            ),
                          ),
                          onPressed: () {},
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              "View in outlet",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          )),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.all(Radius.circular(4)),
                            ),
                          ),
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Text(
                              "Upload another product",
                              style:
                                  TextStyle(color: Colors.white, fontSize: 12),
                            ),
                          )),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.white,
                            shape: const RoundedRectangleBorder(
                              side: BorderSide(
                                color: mypurple,
                              ),
                              borderRadius:
                                  BorderRadius.all(Radius.circular(4)),
                            ),
                          ),
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute<void>(
                                builder: (BuildContext context) =>
                                    const PromoteSales(),
                              ),
                            );
                          },
                          icon: Image.asset(
                            lightlightenIcon,
                            height: 12,
                          ),
                          label: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 8.0),
                            child: Text(
                              "Promote this item",
                              style: TextStyle(color: mypurple, fontSize: 12),
                            ),
                          )),
                    ),
                  ],
                )
              ],
            ),
          );
        },
      );
    }

    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Review Product'),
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
      body: Consumer<CommerceProvider>(
          builder: (context, commerceProvider, child) {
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
                        autoPlay: true,
                      ),
                      items: commerceProvider.imageFilesList!.map((i) {
                        return Container(
                          height: 100.v,
                          width: 400.h,
                          decoration: BoxDecoration(
                            borderRadius:
                                const BorderRadius.all(Radius.circular(8)),
                            image: DecorationImage(
                              fit: BoxFit.cover,
                              // image: CachedNetworkImageProvider(i),
                              image: kIsWeb
                                  ? CachedNetworkImageProvider(i.path)
                                  : FileImage(File(i.path)) as ImageProvider,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    Positioned(
                      bottom: 10,
                      right: 10,
                      child: Consumer<CommerceProvider>(
                          builder: (context, commerceProvider, child) {
                        return Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            ...List.generate(
                                commerceProvider.imageFilesList!.length,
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
                        );
                      }),
                    ),
                  ]),
                  const SizedBox(
                    height: 10,
                  ),
                  Consumer<CommerceProvider>(
                      builder: (context, commerceProvider, child) {
                    return SizedBox(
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
                                    image: kIsWeb
                                        ? CachedNetworkImageProvider(
                                            commerceProvider
                                                .imageFilesList![index].path)
                                        : FileImage(File(commerceProvider
                                            .imageFilesList![index]
                                            .path)) as ImageProvider,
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
                        itemCount: commerceProvider.imageFilesList!.length,
                      ),
                    );
                  }),
                  const SizedBox(
                    height: 10,
                  ),
                  Consumer<CommerceProvider>(
                      builder: (context, commerceProvider, child) {
                    return Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                              color: mypurple.withOpacity(.4),
                              borderRadius: BorderRadius.circular(
                                4,
                              )),
                          child: commerceProvider.selectedCategoryTitle != null
                              ? Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Text(
                                      commerceProvider.selectedCategoryTitle!))
                              : const Padding(
                                  padding:
                                      EdgeInsets.symmetric(horizontal: 8.0),
                                  child: Text("No Product uploaded yet"),
                                ),
                        ),
                      ],
                    );
                  }),
                  const SizedBox(
                    height: 8,
                  ),
                  Consumer<CommerceProvider>(
                      builder: (context, commerceProvider, child) {
                    return Text(
                      commerceProvider.productNameController.text,
                      // "Toyotoa Camry 07",
                      style: const TextStyle(
                          fontWeight: FontWeight.bold, fontSize: 25),
                    );
                  }),
                  const SizedBox(height: 8),
                  Consumer<CommerceProvider>(
                      builder: (context, commerceProvider, child) {
                    return Text(
                      commerceProvider.itemPriceController.text.isNotEmpty
                          ? "₦${commerceProvider.itemPriceController.text}"
                          : "₦",
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    );
                  }),
                  const SizedBox(height: 8),
                  Consumer<CommerceProvider>(
                      builder: (context, commerceProvider, child) {
                    return Text(
                      commerceProvider.selectedCategoryTitle != null
                          ? "Sale Location: ${commerceProvider.selectedCategoryTitle!}"
                          : "Sale Location: ",
                      style: TextStyle(color: Colors.yellow[600]),
                    );
                  }),
                  const SizedBox(
                    height: 16,
                  ),
                  const Text(
                    "Product Description",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                  ),
                  const SizedBox(height: 10),
                  Consumer<CommerceProvider>(
                      builder: (context, commerceProvider, child) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: RichReadMoreText.fromString(
                        text: commerceProvider.descriptionController.text,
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
                  Consumer<CommerceProvider>(
                      builder: (context, commerceProvider, child) {
                    return const Text(
                      "Product Variations",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
                    );
                  }),
                ],
              ),
            ),
            const SizedBox(height: 10),
            Consumer<CommerceProvider>(
              builder: (context, commerceProvider, child) {
                return Column(
                  children: commerceProvider.selectedvariations.keys.map((key) {
                    return Padding(
                      padding: const EdgeInsets.symmetric(vertical: 8.0),
                      child: Container(
                        decoration: BoxDecoration(
                          color: mypurple.withOpacity(.2),
                        ),
                        child: Column(
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 32),
                                  child: Text(
                                    key,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.bold),
                                  ),
                                ),
                              ],
                            ),
                            Wrap(
                              children: commerceProvider
                                  .selectedvariations[key]!.keys
                                  .map((value) {
                                return Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: <Widget>[
                                    Radio<bool>(
                                      groupValue: true,
                                      toggleable: true,
                                      value: key == "Size"
                                          ? commerceProvider
                                              .selectedSizes[value]!
                                          : commerceProvider
                                              .selectedvariations[key]![value]!,
                                      onChanged: (bool? newValue) {
                                        if (key == "Size") {
                                          commerceProvider.toggleSize(value);
                                        } else {
                                          commerceProvider.toggleWeight(value);
                                        }
                                      },
                                    ),
                                    Text(value.toString()),
                                  ],
                                );
                              }).toList(),
                            ),
                          ],
                        ),
                      ),
                    );
                  }).toList(),
                );
              },
            ),
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: ElevatedButton(
                onPressed: () {
                  showpreviewDialogy();
                },
                style: ElevatedButton.styleFrom(
                    shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(4))),
                    fixedSize: Size(size.width * .8, size.width * .09),
                    textStyle: const TextStyle(color: Colors.white)),
                child: const Text('Publish this item',
                    style: TextStyle(color: Colors.white)),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: TextButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  fixedSize: Size(size.width * .8, size.width * .09),
                ),
                child: const Text(
                  'Cancel',
                ),
              ),
            ),
            const SizedBox(
              height: 100,
            ),
          ],
        );
      }),
    );
  }
}
