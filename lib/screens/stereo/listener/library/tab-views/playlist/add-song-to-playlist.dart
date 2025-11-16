import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';

import '../../../../../../controller/stereo_state_controller.dart';

class AddSongToPlaylist extends StatelessWidget {
  var id;

  AddSongToPlaylist({super.key, required this.id});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _stereoStateController.getAllPlaylist();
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
            child: Column(
              children: [
                Expanded(
                  flex: 12,
                  child: SingleChildScrollView(
                      child: Column(
                    children: [
                      const SizedBox(
                        height: 20,
                      ),
                      const Text(
                        "Add songs to playlist",
                        style: TextStyle(
                            fontWeight: FontWeight.w400, fontSize: 16),
                      ),
                      const SizedBox(
                        height: 10,
                      ),
                      const Text(
                        "Select your songs to add to playlist",
                        style: TextStyle(
                            fontWeight: FontWeight.w300, fontSize: 14),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                      TextFormField(
                        decoration: InputDecoration(
                            contentPadding:
                                const EdgeInsets.symmetric(horizontal: 20),
                            fillColor: const Color(0xffF5F5F5),
                            filled: true,
                            enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(25)),
                            focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide.none,
                                borderRadius: BorderRadius.circular(25)),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: Color(0xff403F3F),
                            ),
                            hintText: "Search for playlist",
                            hintStyle: const TextStyle(
                                color: Color(0xff403F3F), fontSize: 14)),
                      ),
                      const SizedBox(
                        height: 15,
                      ),
                      Column(
                        children: List.generate(
                          controller.playlist.length,
                          (index) => Container(
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: const Color(0xffF5F5F5),
                                borderRadius: BorderRadius.circular(10)),
                            child: Center(
                              child: ListTile(
                                leading: Container(
                                  height: 35,
                                  width: 35,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(5),
                                      image: DecorationImage(
                                          image: NetworkImage(
                                              controller.playlist[index]
                                                  ["cover_image"]))),
                                ),
                                title: Text(
                                  controller.playlist[index]["name"],
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                    fontSize: 14,
                                  ),
                                ),
                                trailing: Radio(
                                    value: controller.playlist[index],
                                    groupValue: controller.selectedSong,
                                    onChanged: (value) {
                                      controller.updateSelectedSong(value);
                                    }),
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(
                        height: 20,
                      ),
                    ],
                  )),
                ),
                Expanded(
                  flex: 2,
                  child: Center(
                    child: InkWell(
                      onTap: () {
                        controller.addSongToPlaylist(
                            controller.selectedSong!["id"], id);
                      },
                      child: SvgPicture.asset("images/add_track.svg"),
                    ),
                  ),
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
