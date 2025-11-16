import 'package:flutter/material.dart';

class MyTextForm extends StatelessWidget {
  final TextEditingController textController;
  final String placeholder;
  final bool isPassword;
  final TextInputType inputType;
  final Widget child;
  const MyTextForm(
      {super.key,
      required this.textController,
      required this.placeholder,
      required this.isPassword,
      required this.inputType,
      required this.child});

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      obscureText: isPassword,
    );
  }
}
