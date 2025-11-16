import 'package:flutter/material.dart';

class Custombutton extends StatelessWidget {
  const Custombutton({
    super.key,
    required this.title,
    this.onPressed,
    this.imageLink,
  });
  final String title;
  final String? imageLink;
  final void Function()? onPressed;
  @override
  Widget build(BuildContext context) {
    return OutlinedButton(
        style: OutlinedButton.styleFrom(
            iconColor: Colors.grey,
            shape: const RoundedRectangleBorder(
              // side: BorderSide(),
              borderRadius: BorderRadius.all(
                Radius.circular(4.0),
              ),
            ),
            side: const BorderSide(
              color: Colors.grey,
            )),
        onPressed: onPressed,
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(color: Colors.black, fontSize: 11),
              ),
              imageLink == null
                  ? const Icon(Icons.arrow_forward_ios_outlined)
                  : ClipRect(
                      child: Image.asset(
                        imageLink!,
                        width: 16,
                        height: 16,
                      ),
                    ),
            ],
          ),
        ));
  }
}
