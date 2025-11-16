import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';

class SingleEnterDetails extends StatelessWidget {
  SingleEnterDetails({super.key});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _stereoStateController.getCategories();
    });

    return GetBuilder<StereoStateController>(builder: (controller) {
      return LoadingOverlay(
        isLoading: controller.isLoading,
        child: Scaffold(
          appBar: AppBar(
            centerTitle: true,
            leading: InkWell(
              onTap: () {
                Navigator.pop(context);
              },
              child: const Icon(
                Icons.arrow_back,
                color: Colors.black,
              ),
            ),
            actions: [
              Image.asset("images/logo2.png"),
              const SizedBox(
                width: 20,
              )
            ],
          ),
          body: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Your song has been uploaded!",
                    style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Text(
                    "Follow these steps to complete your upload",
                    style: TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
                  ),
                  const SizedBox(
                    height: 15,
                  ),
                  Container(
                      height: 174,
                      width: 200,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                          color: const Color(0xffF5F5F5),
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(color: const Color(0xffD0D5DD))),
                      child: (controller.coverImage == null)
                          ? Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                FloatingActionButton(
                                  onPressed: () {
                                    controller
                                        .getCoverImage(ImageSource.gallery);
                                  },
                                  elevation: 0,
                                  backgroundColor: const Color(0xffFF8A15),
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(200)),
                                  child: const Icon(
                                    Icons.add,
                                    color: Colors.white,
                                  ),
                                ),
                                const SizedBox(
                                  height: 15,
                                ),
                                const Text(
                                  "Add cover image",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w300,
                                      fontSize: 16),
                                ),
                              ],
                            )
                          : Image.file(
                              File(controller.coverImage!.path),
                              fit: BoxFit.contain,
                            )),
                  const SizedBox(
                    height: 30,
                  ),
                  // TextFormField(
                  //   decoration: InputDecoration(
                  //     contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  //     enabledBorder: OutlineInputBorder(
                  //       borderSide: const BorderSide(
                  //         color: Color(0xffD0D5DD)
                  //       ),
                  //       borderRadius: BorderRadius.circular(8),
                  //     ),
                  //     focusedBorder: OutlineInputBorder(
                  //       borderSide: const BorderSide(
                  //         color: Color(0xffD0D5DD)
                  //       ),
                  //       borderRadius: BorderRadius.circular(8),
                  //     ),
                  //     labelText: "Artist name",
                  //     labelStyle: const TextStyle(
                  //       color: Color(0xff403F3F),
                  //       fontSize: 14
                  //     )
                  //   ),
                  // ),
                  const SizedBox(
                    height: 20,
                  ),
                  TextFormField(
                    decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 20),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xffD0D5DD)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xffD0D5DD)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        labelText: "Song title",
                        labelStyle: const TextStyle(
                            color: Color(0xff403F3F), fontSize: 14)),
                    onChanged: (value) {
                      controller.updateSongTitle(value);
                    },
                  ),
                  // const SizedBox(height: 20,),
                  // TextFormField(
                  //   decoration: InputDecoration(
                  //     contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  //     enabledBorder: OutlineInputBorder(
                  //       borderSide: const BorderSide(
                  //         color: Color(0xffD0D5DD)
                  //       ),
                  //       borderRadius: BorderRadius.circular(8),
                  //     ),
                  //     focusedBorder: OutlineInputBorder(
                  //       borderSide: const BorderSide(
                  //         color: Color(0xffD0D5DD)
                  //       ),
                  //       borderRadius: BorderRadius.circular(8),
                  //     ),
                  //     labelText: "Featuring",
                  //     labelStyle: const TextStyle(
                  //       color: Color(0xff403F3F),
                  //       fontSize: 14
                  //     )
                  //   ),
                  // ),
                  // const SizedBox(height: 20,),
                  // TextFormField(
                  //   decoration: InputDecoration(
                  //     contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                  //     enabledBorder: OutlineInputBorder(
                  //       borderSide: const BorderSide(
                  //         color: Color(0xffD0D5DD)
                  //       ),
                  //       borderRadius: BorderRadius.circular(8),
                  //     ),
                  //     focusedBorder: OutlineInputBorder(
                  //       borderSide: const BorderSide(
                  //         color: Color(0xffD0D5DD)
                  //       ),
                  //       borderRadius: BorderRadius.circular(8),
                  //     ),
                  //     labelText: "Producers",
                  //     labelStyle: const TextStyle(
                  //       color: Color(0xff403F3F),
                  //       fontSize: 14
                  //     )
                  //   ),
                  // ),
                  const SizedBox(
                    height: 20,
                  ),
                  DropdownButtonFormField(
                    items: controller.categories
                        .map((category) => DropdownMenuItem(
                            onTap: () {
                              controller
                                  .updateSelectedCategoryId(category["id"]);
                            },
                            value: category["name"],
                            child: Text(category["name"])))
                        .toList(),
                    onChanged: (value) {},
                    decoration: InputDecoration(
                        contentPadding:
                            const EdgeInsets.symmetric(horizontal: 20),
                        enabledBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xffD0D5DD)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderSide:
                              const BorderSide(color: Color(0xffD0D5DD)),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        labelText: "Genre",
                        labelStyle: const TextStyle(
                            color: Color(0xff403F3F), fontSize: 14)),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {
                        controller.uploadSong();
                      },
                      child: SvgPicture.asset("images/upload.svg"),
                    ),
                  )
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
