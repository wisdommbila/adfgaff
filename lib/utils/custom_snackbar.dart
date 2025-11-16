// import 'package:flutter/material.dart';
// import 'package:twogeda/constants/app_constants.dart';
// import 'package:twogeda/utils/mytext.dart';
// import 'package:twogeda/widgets/button.dart';
//
// void errorSnackBack(BuildContext context, String title, String message,
//         VoidCallback onTap, String buttonText) =>
//     showDialog(
//         context: context,
//         barrierDismissible: false,
//         builder: (context) => AlertDialog(
//               content: Container(
//                 // height: 175,
//                 padding: const EdgeInsets.all(10),
//                 width: MediaQuery.of(context).size.width,
//                 decoration:
//                     BoxDecoration(borderRadius: BorderRadius.circular(9)),
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   children: [
//                     const Icon(
//                       Icons.cancel,
//                       color: Colors.red,
//                       size: 50,
//                     ),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     myText(title, Colors.black, 16, FontWeight.w500,
//                         TextAlign.center),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     myText(message, Colors.black, 14, FontWeight.w200,
//                         TextAlign.center),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     MyButton(
//                       text: buttonText,
//                       borderColor: null,
//                       primaryColor: mypurple,
//                       onTap: onTap,
//                       height: 45,
//                     )
//                   ],
//                 ),
//               ),
//             ));
