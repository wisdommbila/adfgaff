import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/library/tab-views/playlist/create-playlist-screen.dart';
import 'package:twogeda/screens/stereo/listener/library/tab-views/playlist/playlist-view.dart';

class PlaylistView extends StatelessWidget {
  const PlaylistView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return Scaffold(
        body: Container(
          child: (controller.playlist.isEmpty)
              ? const Center(
                  child: Text(
                    "No playlist available, click action button below to create",
                    textAlign: TextAlign.center,
                  ),
                )
              : GridView.builder(
                  gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 10,
                      mainAxisExtent: 250,
                      mainAxisSpacing: 20),
                  itemCount: controller.playlist.length,
                  itemBuilder: (context, index) {
                    return InkWell(
                      onTap: () {
                        Get.to(() => PlaylistList(
                              details: controller.playlist[index],
                              songs: controller.playlist[index]["songs"],
                            ));
                      },
                      child: Container(
                        margin: const EdgeInsets.only(right: 15),
                        width: 168,
                        child: Column(
                          children: [
                            Container(
                              height: 160,
                              width: 168,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  image: DecorationImage(
                                      image: (controller.playlist[index]
                                                  ["cover_image"] ==
                                              null)
                                          ? const AssetImage("images/audio.jpg")
                                              as ImageProvider
                                          : NetworkImage(
                                              controller.playlist[index]
                                                      ["cover_image"] ??
                                                  ""),
                                      fit: BoxFit.cover)),
                            ),
                            const SizedBox(
                              height: 5,
                            ),
                            Text(
                              controller.playlist[index]["name"],
                              style: const TextStyle(
                                  fontWeight: FontWeight.w500,
                                  fontSize: 14,
                                  color: Colors.black),
                            )
                          ],
                        ),
                      ),
                    );
                  },
                ),
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {
            Get.to(() => const CreatePlaylistScreen());
          },
          backgroundColor: const Color(0xff4F0DA3),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(200)),
          child: const Icon(
            Icons.add,
            color: Colors.white,
          ),
        ),
      );
    });
  }
}
