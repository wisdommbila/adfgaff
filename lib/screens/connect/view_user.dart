// import 'package:flutter/material.dart';
//
// import '../../APIServices/user.dart';
// import '../../constants/app_constants.dart';
// import '../../models/user_profile.dart';
// import '../../utils/mytext.dart';
// import '../profile/profile_appbar.dart';
// import 'connect_page.dart';
//
// class ViewUserPage extends StatefulWidget {
//   const ViewUserPage({super.key});
//
//   @override
//   State<ViewUserPage> createState() => _ViewUserPageState();
// }
//
// class _ViewUserPageState extends State<ViewUserPage> {
//   final List<String> _categories = [
//     'All posts',
//     'Images',
//     'Videos',
//     'Voice note',
//     'Location'
//   ];
//   int _selectedIndex = 0;
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     return Scaffold(
//       endDrawer: const ProfileAppBar(),
//       appBar: AppBar(
//         centerTitle: true,
//         title: myText(
//             'Profile', Colors.white, 19, FontWeight.w600, TextAlign.center),
//         backgroundColor: mypurple,
//       ),
//       body: FutureBuilder<UserProfileModel>(
//           future: userProfileSrv(),
//           builder: (_, snapshot) {
//             if (snapshot.hasData) {
//               return SingleChildScrollView(
//                 child: Column(
//                   children: [
//                     // appBar(context),
//                     const SizedBox(
//                       height: 10,
//                     ),
//                     //banner n image
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 25),
//                       child: Column(
//                         children: [
//                           bannernImage(
//                             context,
//                           ),
//                           const SizedBox(
//                             height: 10,
//                           ),
//                           myText(
//                               snapshot.data!.username.toString(),
//                               Colors.black,
//                               20,
//                               FontWeight.w600,
//                               TextAlign.center),
//                           myText(
//                               '${snapshot.data!.bio ?? 'No Bios yet'}',
//                               Colors.black,
//                               17,
//                               FontWeight.w400,
//                               TextAlign.center),
//                           myText(
//                               '${snapshot.data!.address ?? 'No Address Yet'}',
//                               Colors.black,
//                               17,
//                               FontWeight.w400,
//                               TextAlign.center),
//                           const SizedBox(
//                             height: 10,
//                           ),
//                           stickingrowCard(context),
//                           const SizedBox(
//                             height: 10,
//                           ),
//                           Row(
//                             mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                             children: [
//                               buttons(context, mypurple, 'Chat', () {
//                                 Navigator.of(context).push(MaterialPageRoute(
//                                     builder: (_) => const ViewUserPage()));
//                               }),
//                               buttons(context, Colors.orange, 'Stick', () {}),
//                             ],
//                           ),
//                           const SizedBox(
//                             height: 15,
//                           ),
//                           SizedBox(
//                             height: 35,
//                             child: ListView.builder(
//                                 scrollDirection: Axis.horizontal,
//                                 itemCount: _categories.length,
//                                 itemBuilder: (_, index) => GestureDetector(
//                                       onTap: () {
//                                         setState(() {
//                                           _selectedIndex = index;
//                                         });
//                                       },
//                                       child: selectedCategory(
//                                           _categories[index],
//                                           _selectedIndex == index
//                                               ? mypurple
//                                               : Colors.white),
//                                     )),
//                           ),
//                         ],
//                       ),
//                     )
//                   ],
//                 ),
//               );
//             } else if (snapshot.hasError) {
//               return Center(
//                 child: myText('Error ${snapshot.hasError.toString()}',
//                     Colors.white, 19, FontWeight.w600, TextAlign.center),
//               );
//             } else {
//               return const Center(
//                 child: CircularProgressIndicator(
//                   color: mypurple,
//                 ),
//               );
//             }
//           }),
//     );
//   }
// }
//
// Widget selectedCategory(String name, Color color) => Container(
//       width: 90,
//       padding: const EdgeInsets.only(top: 3, left: 5, right: 5, bottom: 3),
//       decoration:
//           BoxDecoration(color: color, borderRadius: BorderRadius.circular(23)),
//       child: Center(
//         child: myText(name, color == mypurple ? Colors.white : Colors.black, 14,
//             FontWeight.w300, TextAlign.center),
//       ),
//     );
//
// //sticking card
// Widget stickingrowCard(BuildContext context) {
//   final size = MediaQuery.of(context).size;
//   return Row(
//     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//     children: [
//       Container(
//         height: size.height * 0.075,
//         width: size.width * 0.3,
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//             color: mypurple, borderRadius: BorderRadius.circular(10)),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             myText('Stickers', Colors.white, 13, FontWeight.w200,
//                 TextAlign.center),
//             myText('18m', Colors.white, 17, FontWeight.w600, TextAlign.center),
//           ],
//         ),
//       ),
//       Container(
//         height: size.height * 0.075,
//         width: size.width * 0.3,
//         padding: const EdgeInsets.all(10),
//         decoration: BoxDecoration(
//             color: mypurple, borderRadius: BorderRadius.circular(10)),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.center,
//           children: [
//             myText('Sticking', Colors.white, 13, FontWeight.w200,
//                 TextAlign.center),
//             myText('23k', Colors.white, 17, FontWeight.w600, TextAlign.center),
//           ],
//         ),
//       ),
//     ],
//   );
// }
//
// //banner n image
// Widget bannernImage(BuildContext context) {
//   final size = MediaQuery.of(context).size;
//   return Container(
//     height: size.height * 0.22,
//     child: Stack(
//       children: [
//         Container(
//           height: size.height * 0.13,
//           width: size.width,
//           decoration: const BoxDecoration(),
//           child: Stack(
//             children: [
//               Image.asset(
//                 banner3,
//                 fit: BoxFit.cover,
//                 height: size.height * 0.13,
//                 width: size.width,
//               ),
//               Positioned(
//                 bottom: 10,
//                 right: 20,
//                 child: GestureDetector(
//                   onTap: () {},
//                   child: Container(
//                     height: 20,
//                     width: 20,
//                     decoration: BoxDecoration(
//                         color: Colors.orange,
//                         borderRadius: BorderRadius.circular(15)),
//                     child: const Center(
//                       child: Icon(
//                         Icons.edit,
//                         color: Colors.white,
//                         size: 10,
//                       ),
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         ),
//         Positioned(
//           top: size.height * 0.06,
//           left: 0,
//           right: 0,
//           child: Stack(
//             alignment: Alignment.center,
//             children: [
//               const CircleAvatar(
//                 maxRadius: 70,
//                 backgroundImage: AssetImage(banner3),
//               ),
//               Positioned(
//                 bottom: 10,
//                 right: size.width * 0.32,
//                 child: GestureDetector(
//                   onTap: () {},
//                   child: Container(
//                     height: 20,
//                     width: 20,
//                     decoration: BoxDecoration(
//                         color: Colors.grey,
//                         borderRadius: BorderRadius.circular(15)),
//                     child: const Center(
//                       child: Icon(
//                         Icons.image,
//                         color: Colors.white,
//                         size: 10,
//                       ),
//                     ),
//                   ),
//                 ),
//               )
//             ],
//           ),
//         )
//       ],
//     ),
//   );
// }
//
// // custom appbar
// Widget appBar(BuildContext context) {
//   final size = MediaQuery.of(context).size;
//   return Container(
//     color: mypurple,
//     height: size.height * 0.15,
//     width: size.width,
//     padding: const EdgeInsets.symmetric(horizontal: 10).copyWith(bottom: 10),
//     child: Column(
//       children: [
//         SizedBox(
//           height: size.height * 0.07,
//         ),
//         Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: [
//             IconButton(
//                 icon: const Icon(
//                   Icons.arrow_back_ios,
//                   color: Colors.white,
//                 ),
//                 onPressed: () {
//                   // Navigator.of(context).pushAndRemoveUntil(
//                   //     MaterialPageRoute(builder: (_) => const SideBarLayout()),
//                   //     (route) => false);
//                 }),
//             myText(
//                 'Profile', Colors.white, 19, FontWeight.w600, TextAlign.center),
//             const Icon(
//               Icons.more_horiz_rounded,
//               color: Colors.white,
//             )
//           ],
//         )
//       ],
//     ),
//   );
// }
