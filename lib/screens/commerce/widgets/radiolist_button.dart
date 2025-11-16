import 'package:flutter/material.dart';

class ProductRadiolistButton extends StatefulWidget {
  const ProductRadiolistButton({super.key});

  @override
  State<ProductRadiolistButton> createState() => _ProductRadiolistButtonState();
}

List<String> options = ["Option 1", "Option 2"];

class _ProductRadiolistButtonState extends State<ProductRadiolistButton> {
  String? currentOption = options[0];
  Map<String, bool> values = {
    'Option 1': false,
    'Option 2': false,
    'Option 3': false,
  };

  @override
  Widget build(BuildContext context) {
    return Column(
      children: values.keys.map((String key) {
        return CheckboxListTile(
            value: values[key],
            title: Text(key),
            onChanged: (bool? value) {
              setState(() {
                values[key] = value!;
              });
            }); 
      }).toList(),
    );
    // return Wrap(
    //   children: [
    //     RadioMenuButton(
    //       value: options[0],
    //       groupValue: currentOption,
    //       onChanged: (value) {
    //         setState(() {
    //           currentOption = value;
    //         });
    //       },
    //       child: Text(options[0]),
    //     ),
    //     RadioMenuButton(
    //       clipBehavior: Clip.hardEdge,
    //       value: options[1],
    //       groupValue: currentOption,
    //       onChanged: (value) {
    //         setState(() {
    //           currentOption = value;
    //         });
    //       },
    //       child: Text(options[1]),
    //     ),

    //   ],
    // );
  }
}
