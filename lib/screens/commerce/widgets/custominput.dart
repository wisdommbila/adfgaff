import 'package:flutter/material.dart';

class CustomInput extends StatelessWidget {
  const CustomInput({
    super.key,
    required this.controller,
    this.maxline = 1,
    required this.labelText,
    this.usehint = false,
    this.keyboardType = TextInputType.text,
    this.validator,
    this.border = const OutlineInputBorder(),
    this.onChanged,
  });
  final TextEditingController controller;
  final int? maxline;
  final String labelText;
  final bool usehint;
  final String? Function(String?)? validator;
  final TextInputType? keyboardType;
  final InputBorder? border;
  final Function(String)? onChanged;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      maxLines: maxline,
      keyboardType: keyboardType,
      validator: validator,
      onChanged: onChanged,
      decoration: InputDecoration(
        labelText: usehint
            ? null
            : maxline == 1
                ? labelText
                : null,
        hintText: usehint
            ? labelText
            : maxline == 1
                ? null
                : labelText,
        border: border,
      ),
    );
  }
}

//  TextFormField(
//                     controller: descriptionController,

//                     decoration: const InputDecoration.collapsed(
//                       // labelText: 'Description',
//                       // labelStyle: TextStyle(),
//                       hintText: ' Item Price',

//                       border: InputBorder.none,
//                     ),
//                     keyboardType: TextInputType.text,
//                     validator: (value) {
//                       if (value!.isEmpty) {
//                         return 'Please enter the Product Description';
//                       }

//                       return null;
//                     },
//                     // onSaved: (value) => _businessname = value!,
//                   ),
