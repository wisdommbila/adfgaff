import 'package:flutter/material.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/utils/mytext.dart';

class MyButton extends StatelessWidget {
  final String text;
  final Color? borderColor;
  final Color primaryColor;
  final VoidCallback onTap;
  final double? height;
  const MyButton(
      {super.key,
      required this.text,
      required this.borderColor,
      required this.primaryColor,
      required this.onTap,
      this.height});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 50,
        width: size.width,
        decoration: BoxDecoration(
            color: primaryColor,
            borderRadius: BorderRadius.circular(35),
            border: Border.all(color: borderColor ?? mypurple)),
        child: Center(
          child: myText(
              text,
              primaryColor == mypurple ? Colors.white : mypurple,
              16,
              FontWeight.w400,
              TextAlign.center),
        ),
      ),
    );
  }
}
