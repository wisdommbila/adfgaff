import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/widgets/bottom_sheet/options_bottom%20copy.dart';

class RecommendedSongView extends StatelessWidget {
  const RecommendedSongView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return LoadingOverlay(
        isLoading: controller.isPlayLoading,
        child: Scaffold(
          body: SizedBox(
            height: double.infinity,
            width: double.infinity,
            child: SafeArea(
                child: Column(
              children: [
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                          image: AssetImage("images/casette.jpeg"),
                          fit: BoxFit.cover)),
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                        color: const Color(0xff4F0DA3).withOpacity(0.85)),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                Get.back();
                              },
                              child: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                              ),
                            ),
                            Image.asset(
                              "images/logo.png",
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "images/music_note.png",
                              height: 75,
                              width: 75,
                            ),
                            const SizedBox(
                              width: 15,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Recommended Songs",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                      fontSize: 20),
                                ),
                                const SizedBox(
                                  height: 5,
                                ),
                                Text(
                                  "${controller.songList.length} songs",
                                  style: const TextStyle(
                                      color: Colors.white, fontSize: 14),
                                ),
                              ],
                            ),
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Expanded(
                  child: controller.songList.isEmpty
                      ? const Center(
                          child: Text("Nothing here :("),
                        )
                      : SingleChildScrollView(
                          child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: Column(
                                children: List.generate(
                                    controller.songList.length,
                                    (index) => ListTile(
                                          onTap: () {
                                            controller.triggerPlay(
                                                controller.songList[index]
                                                    ["id"],
                                                context,
                                                index,
                                                "Quick picks",
                                                controller.songList);
                                          },
                                          contentPadding: EdgeInsets.zero,
                                          leading: Container(
                                            height: 75,
                                            width: 75,
                                            decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(5),
                                                image: DecorationImage(
                                                    image: (controller.songList[
                                                                    index][
                                                                "cover_image"] ==
                                                            null)
                                                        ? const AssetImage(
                                                                "images/audio.jpg")
                                                            as ImageProvider
                                                        : NetworkImage(
                                                            controller.songList[
                                                                    index][
                                                                "cover_image"]),
                                                    fit: BoxFit.cover)),
                                          ),
                                          title: Text(
                                            controller.songList[index]["title"],
                                            style: const TextStyle(
                                                color: Colors.black,
                                                fontWeight: FontWeight.bold,
                                                fontSize: 16),
                                          ),
                                          subtitle: Text(
                                            controller.songList[index]["artist"]
                                                ["artist_name"],
                                            style: const TextStyle(
                                                color: Color(0xff403F3F),
                                                fontSize: 12),
                                          ),
                                          trailing: InkWell(
                                            onTap: () {
                                              OptionBottomSheet2().show(
                                                  controller.songList[index]);
                                            },
                                            child: const Icon(
                                              Icons.more_vert,
                                              color: Color(0xff403F3F),
                                            ),
                                          ),
                                        ))),
                          ),
                        ),
                ),
                const SizedBox(
                  height: 20,
                ),
                Image.asset("images/AD.png"),
                const SizedBox(
                  height: 10,
                ),
              ],
            )),
          ),
        ),
      );
    });
  }
}
