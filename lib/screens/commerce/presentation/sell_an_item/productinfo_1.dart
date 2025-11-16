import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../constants/app_constants.dart';
import '../../provider/commerce_provider.dart';
import '../../sort_by_category.dart';
import '../../sort_by_location.dart';
import '../../widgets/custom_drop_down.dart';
import '../../widgets/custombutton.dart';
import '../../widgets/custominput.dart';

class SetProductinfo extends StatelessWidget {
  const SetProductinfo({
    super.key,
    required this.gap,
    required this.productNameController,
    required this.descriptionController,
    required this.itemPriceController,
    required this.size,
    required this.selectedCurrency,
    required this.onChangedCurrency,
    required this.currency,
  });

  final SizedBox gap;
  final TextEditingController productNameController;
  final TextEditingController descriptionController;
  final TextEditingController itemPriceController;
  final Size size;
  final String selectedCurrency;
  final ValueChanged<String?> onChangedCurrency;
  final List<String> currency;

  @override
  Widget build(BuildContext context) {
    final formProvider = Provider.of<CommerceProvider>(context);
    return Column(children: [
      Consumer<CommerceProvider>(builder: (context, commerceProvider, child) {
        return Custombutton(
            title: commerceProvider.selectedCategoryTitle == null
                ? "Set Product category"
                : "Category: ${commerceProvider.selectedCategoryTitle!}",
            imageLink: commerceProvider.selectedCategoryKey,
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute<void>(
                  builder: (BuildContext context) => const SortByCategory(),
                ),
              );
            });
      }),
      gap,
      CustomInput(
        controller: productNameController,
        labelText: 'Product name',
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a product name';
          }
          return null;
        },
        onChanged: (value) => formProvider.update(),
      ),
      gap,
      CustomInput(
        controller: descriptionController,
        labelText: ' Description',
        maxline: 8,
        validator: (value) {
          if (value == null || value.isEmpty) {
            return 'Please enter a product Description';
          }
          return null;
        },
        onChanged: (value) => formProvider.update(),
      ),
      gap,
      Consumer<CommerceProvider>(builder: (context, commerceProvider, child) {
        return Custombutton(
          title: commerceProvider.selectedStateKey == null
              ? "Set sale location"
              : "Sales location: ${commerceProvider.selectedStateKey}",
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const SortByLocation(),
              ),
            );
          },
        );
      }),
      gap,
      Container(
        decoration: BoxDecoration(border: Border.all()),
        padding: const EdgeInsets.symmetric(horizontal: 8.0),
        child: Row(
          children: [
            CustomDropdown(
              items: currency,
              selectedItem: selectedCurrency,
              onChanged: onChangedCurrency,
            ),
            SizedBox(
              width: 100,
              child: CustomInput(
                keyboardType: TextInputType.number,
                controller: itemPriceController,
                labelText: "Item price",
                usehint: true,
                border: InputBorder.none,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Please enter a Item Price';
                  }
                  return null;
                },
                onChanged: (value) => formProvider.update(),
              ),
            ),
          ],
        ),
      ),
      gap,
      const Padding(
        padding: EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Read our Pricing Guidelines",
              style: TextStyle(color: mypurple, fontSize: 11),
            ),
            Icon(
              Icons.arrow_forward_ios_outlined,
              size: 10,
            )
          ],
        ),
      ),
      const Padding(
        padding: EdgeInsets.all(8.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "How to sell faster",
              style: TextStyle(color: mypurple, fontSize: 11),
            ),
            Icon(
              Icons.arrow_forward_ios_outlined,
              size: 10,
            )
          ],
        ),
      ),
    ]);
  }
}
