import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:loading_overlay/loading_overlay.dart';

import '../../../../../../controller/stereo_state_controller.dart';

class CreatePlaylistScreen extends StatelessWidget {
  const CreatePlaylistScreen({super.key});

  @override
  Widget build(BuildContext context) {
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
                  "Create Playlist",
                  style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Text(
                  "Follow these steps to create your playlist",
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
                                  controller.getCoverImage(ImageSource.gallery);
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
                                    fontWeight: FontWeight.w300, fontSize: 16),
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
                TextFormField(
                  decoration: InputDecoration(
                      contentPadding:
                          const EdgeInsets.symmetric(horizontal: 20),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xffD0D5DD)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xffD0D5DD)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      labelText: "Playlist title",
                      labelStyle: const TextStyle(
                          color: Color(0xff403F3F), fontSize: 14)),
                  onChanged: (value) {
                    controller.updateAlbumName(value);
                  },
                ),
                const SizedBox(
                  height: 20,
                ),
                TextFormField(
                  minLines: 5,
                  maxLines: 10,
                  decoration: InputDecoration(
                      contentPadding: const EdgeInsets.symmetric(
                          horizontal: 20, vertical: 15),
                      enabledBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xffD0D5DD)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderSide: const BorderSide(color: Color(0xffD0D5DD)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      labelText: "Playlist description",
                      labelStyle: const TextStyle(
                          color: Color(0xff403F3F), fontSize: 14)),
                  onChanged: (value) {
                    controller.updateAlbumDescription(value);
                  },
                ),
                const SizedBox(
                  height: 50,
                ),
                Center(
                  child: InkWell(
                    onTap: () {
                      controller.createPlaylist();
                    },
                    child: SvgPicture.asset("images/upload.svg"),
                  ),
                )
              ],
            )),
          ),
        ),
      );
    });
  }
}
