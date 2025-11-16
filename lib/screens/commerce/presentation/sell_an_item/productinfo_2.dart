import 'dart:io';

import 'package:dotted_button/dotted_button.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/screens/commerce/provider/commerce_provider.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../constants/app_constants.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custominput.dart';

class SetProductinfotwo extends StatefulWidget {
  const SetProductinfotwo({
    super.key,
    required this.gap,
    required this.size,
    required this.currency,
    // this.showVariationDialog,
  });

  final SizedBox gap;
  final Size size;
  // final void Function()? showVariationDialog;
  final List<String> currency;

  @override
  State<SetProductinfotwo> createState() => _SetProductinfotwoState();
}

class _SetProductinfotwoState extends State<SetProductinfotwo> {
  @override
  Widget build(BuildContext context) {
      showvariationdialogy() {
      showDialog(
          context: context,
          builder: (BuildContext context) {
            return AlertDialog(
              title: const Center(child: Text('Add variation')),
              content: Consumer<CommerceProvider>(
                builder: (context, commerceProvider, child) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      CustomDropdown(
                        items: commerceProvider.productVariations,
                        selectedItem: commerceProvider.selectedProductVariation,
                        onChanged: (String? newValue) {
                          commerceProvider
                              .setSelectedProductVariation(newValue!);
                        },
                      ),
                      commerceProvider.selectedProductVariation == "Size"
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Padding(
                                  padding: EdgeInsets.all(8.0),
                                  child: Text(
                                    "Select all that apply",
                                    style:
                                        TextStyle(fontWeight: FontWeight.bold),
                                  ),
                                ),
                                Wrap(
                                  alignment: WrapAlignment.start,
                                  spacing: 0.0,
                                  crossAxisAlignment: WrapCrossAlignment.start,
                                  children: commerceProvider.sizes
                                      .map(
                                        (size) => Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: <Widget>[
                                            Radio<bool>(
                                              groupValue: true,
                                              toggleable: true,
                                              value: commerceProvider
                                                  .selectedSizes[size]!,
                                              onChanged: (bool? newValue) {
                                                commerceProvider
                                                    .toggleSize(size);
                                                // print(selectedSizes[size]!);
                                              },
                                            ),
                                            Text(size.toString()),
                                          ],
                                        ),
                                      )
                                      .toList(),
                                )
                              ],
                            )
                          : commerceProvider.selectedProductVariation ==
                                  "Select Variation"
                              ? Container()
                              : Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Padding(
                                      padding: EdgeInsets.all(8.0),
                                      child: Text(
                                        "Select all that apply",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold),
                                      ),
                                    ),
                                    Wrap(
                                      alignment: WrapAlignment.start,
                                      spacing: 0.0,
                                      crossAxisAlignment:
                                          WrapCrossAlignment.start,
                                      children: commerceProvider
                                                  .selectedProductVariation ==
                                              "Colour"
                                          ? commerceProvider.colors
                                              .map(
                                                (color) => Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: <Widget>[
                                                    Radio<bool>(
                                                      groupValue: true,
                                                      toggleable: true,
                                                      value: commerceProvider
                                                              .selectedColors[
                                                          color]!,
                                                      onChanged:
                                                          (bool? newValue) {
                                                        commerceProvider
                                                            .toggleColors(
                                                                color);
                                                        // print(selectedSizes[size]!);
                                                      },
                                                    ),
                                                    Text(color),
                                                  ],
                                                ),
                                              )
                                              .toList()
                                          : commerceProvider.weight
                                              .map(
                                                (weight) => Row(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: <Widget>[
                                                    Radio<bool>(
                                                      groupValue: true,
                                                      toggleable: true,
                                                      value: commerceProvider
                                                              .selectedWeights[
                                                          weight]!,
                                                      onChanged:
                                                          (bool? newValue) {
                                                        commerceProvider
                                                            .toggleWeight(
                                                                weight);
                                                        // print(selectedSizes[size]!);
                                                      },
                                                    ),
                                                    Text(weight),
                                                  ],
                                                ),
                                              )
                                              .toList(),
                                    ),
                                  ],
                                ),
                      commerceProvider.selectedProductVariation !=
                              "Select Variation"
                          ? Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8.0),
                                  child: Row(
                                    children: [
                                      Expanded(
                                        child: ElevatedButton(
                                            onPressed: () {
                                              commerceProvider.addvariation(
                                                  commerceProvider
                                                      .selectedProductVariation);
                                              Navigator.pop(context);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              shape:
                                                  const RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.all(
                                                              Radius.circular(
                                                                  4))),
                                            ),
                                            child: const Text(
                                              "Save",
                                              style: TextStyle(
                                                  color: Colors.white),
                                            )),
                                      ),
                                    ],
                                  ),
                                ),
                                TextButton(
                                    onPressed: () {
                                      Navigator.pop(context);
                                    },
                                    child: Text(
                                      "Cancel",
                                      style: TextStyle(
                                          color: Colors.grey.shade700),
                                    )),
                              ],
                            )
                          : Container(),
                    ],
                  );
                },
              ),
            );
          });
    }

    return SingleChildScrollView(
      child: Column(
        children: [
          const Row(
            children: [
              Text(
                "Product variations",
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          widget.gap,
          DottedButton(
            onTap: showvariationdialogy,
            // onTap: () {},
            dashColor: mypurple,
            color: Colors.white,
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.add, color: mypurple),
                Text("Add variation", style: TextStyle(color: mypurple)),
              ],
            ),
          ),
          const SizedBox(height: 8),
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
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 32),
                                child: Text(
                                  key,
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold),
                                ),
                              ),
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.restore_from_trash),
                                  ),
                                  IconButton(
                                    onPressed: showvariationdialogy,
                                    // onPressed: () {},

                                    icon: const Icon(Icons.edit),
                                  ),
                                ],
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
                                        ? commerceProvider.selectedSizes[value]!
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
          widget.gap,
          const Row(
            children: [
              Text(
                'Items in stock',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ],
          ),
          widget.gap,
          Consumer<CommerceProvider>(
              builder: (context, commerceProvider, child) {
            return CustomInput(
              controller: commerceProvider.itemsinstoreController,
              keyboardType: TextInputType.number,
              labelText: 'Enter a number',
            );
          }),
          widget.gap,
          const Row(
            children: [
              Text(
                'Upload images',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.w400),
              ),
            ],
          ),
          widget.gap,
          const Row(
            children: [
              Text(
                'You can add up to 10 images. The first image is the cover image',
                style: TextStyle(color: Colors.grey),
              ),
            ],
          ),
          Consumer<CommerceProvider>(
              builder: (context, commerceProvider, child) {
            return GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 4.0,
                  mainAxisSpacing: 4.0),
              itemCount: commerceProvider.imageFilesList!.length + 1,
              itemBuilder: (BuildContext context, int index) {
                if (index == commerceProvider.imageFilesList!.length) {
                  return GestureDetector(
                    onTap: commerceProvider.pickImage,
                    child: Container(
                      color: Colors.grey[200],
                      child:
                          const Icon(Icons.add, size: 50, color: Colors.grey),
                    ),
                  );
                } else {
                  return kIsWeb
                      ? Image.network(
                          commerceProvider.imageFilesList![index].path,
                          fit: BoxFit.cover,
                        )
                      : Image.file(
                          File(commerceProvider.imageFilesList![index].path),
                          fit: BoxFit.cover,
                        );
                }
              },
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
            );
          }),
          widget.gap,
          SizedBox(
            height: MediaQuery.of(context).size.height * .2,
          )
        ],
      ),
    );
  }
}
