import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/stereo_home.dart';
import 'package:twogeda/widgets/bottom_sheet/register_artist_bottom_sheet.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../widgets/bottom_sheet/music-player-bottom.dart';
import '../../widgets/bottom_sheet/options_bottom.dart';

class StereoIntroScreen extends StatelessWidget {
  StereoIntroScreen({super.key});

  final StereoStateController _stereoStateController =
      Get.put(StereoStateController());
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _stereoStateController.getArtistProfile();
      _stereoStateController.getAllSongs();
      _stereoStateController.getTrendingSongs();
    });

    return GetBuilder<StereoStateController>(builder: (controller) {
      return LoadingOverlay(
        isLoading: controller.isLoading ||
            controller.isPlayLoading ||
            controller.isItemLoading,
        child: Scaffold(
          key: _scaffoldKey,
          appBar: AppBar(
            centerTitle: true,
            leading: Image.asset(
              "assets/2geda-purple.png",
              height: 45,
              width: 45,
            ),
            title: const Text(
              "Stereo",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          body: Container(
            height: double.infinity,
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    "Welcome",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  const Text(
                    "Explore and discover new music features for you.",
                    style: TextStyle(fontSize: 12),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  // AD
                  Center(
                    child: Image.asset("images/AD.png"),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Listen to trending songs",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                              children: List.generate(
                                  controller.trendingSongs.length,
                                  (index) => Skeletonizer(
                                        enabled: controller.isLoading,
                                        ignoreContainers: true,
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(right: 15),
                                          width: 168,
                                          child: Column(
                                            children: [
                                              Container(
                                                height: 160,
                                                width: 168,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    image: DecorationImage(
                                                        image: (controller.trendingSongs[
                                                                        index][
                                                                    "cover_image"] ==
                                                                null)
                                                            ? const AssetImage(
                                                                    "images/audio.jpg")
                                                                as ImageProvider
                                                            : NetworkImage(controller
                                                                    .trendingSongs[index]
                                                                ["cover_image"]),
                                                        fit: BoxFit.cover)),
                                                child: Align(
                                                  alignment: Alignment.topRight,
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 10,
                                                        vertical: 10),
                                                    child: InkWell(
                                                      onTap: () {
                                                        OptionBottomSheet()
                                                            .show(controller
                                                                    .trendingSongs[
                                                                index]);
                                                      },
                                                      child: SvgPicture.asset(
                                                        "images/more.svg",
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          controller
                                                                  .trendingSongs[
                                                              index]["title"],
                                                          style:
                                                              const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 14,
                                                                  color: Colors
                                                                      .black),
                                                        ),
                                                        Text(
                                                          controller.trendingSongs[
                                                                      index]
                                                                  ["artist"]
                                                              ["artist_name"],
                                                          style: const TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              fontSize: 12,
                                                              color: Color(
                                                                  0xff403F3F)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      controller
                                                          .updateAudioSourceList(
                                                              controller
                                                                  .trendingSongs);

                                                      controller.playSong(
                                                          controller.trendingSongs[
                                                                  index]
                                                              ["audio_file"],
                                                          index);

                                                      _scaffoldKey.currentState!.showBottomSheet(
                                                          (context) =>
                                                              MusicPlayerBottom(
                                                                  songs: controller
                                                                      .trendingSongs,
                                                                  albumName:
                                                                      "Trending",
                                                                  index: index),
                                                          enableDrag: false,
                                                          constraints:
                                                              const BoxConstraints(
                                                                  maxHeight: 75,
                                                                  maxWidth: double
                                                                      .infinity));
                                                      // controller.triggerPlay(controller.trendingSongs[index]["id"], context, index, "Trending",  controller.trendingSongs);
                                                    },
                                                    child: SvgPicture.asset(
                                                      "images/playbutton.svg",
                                                    ),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ))),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  SizedBox(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Text(
                          "Upload and promote your songs",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                              children: List.generate(
                                  controller.songList.length,
                                  (index) => Skeletonizer(
                                        enabled: controller.isLoading,
                                        ignoreContainers: true,
                                        child: Container(
                                          margin:
                                              const EdgeInsets.only(right: 15),
                                          width: 168,
                                          child: Column(
                                            children: [
                                              Container(
                                                height: 160,
                                                width: 168,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    image: DecorationImage(
                                                        image: (controller.songList[
                                                                        index][
                                                                    "cover_image"] ==
                                                                null)
                                                            ? const AssetImage(
                                                                    "images/audio.jpg")
                                                                as ImageProvider
                                                            : NetworkImage(controller
                                                                    .songList[index]
                                                                ["cover_image"]),
                                                        fit: BoxFit.cover)),
                                                child: Align(
                                                  alignment: Alignment.topRight,
                                                  child: Padding(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        horizontal: 10,
                                                        vertical: 10),
                                                    child: InkWell(
                                                      onTap: () {
                                                        OptionBottomSheet()
                                                            .show(controller
                                                                    .songList[
                                                                index]);
                                                      },
                                                      child: SvgPicture.asset(
                                                        "images/more.svg",
                                                      ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              const SizedBox(
                                                height: 5,
                                              ),
                                              Row(
                                                children: [
                                                  Expanded(
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Text(
                                                          controller.songList[
                                                              index]["title"],
                                                          style:
                                                              const TextStyle(
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  fontSize: 14,
                                                                  color: Colors
                                                                      .black),
                                                        ),
                                                        Text(
                                                          controller.songList[
                                                                      index]
                                                                  ["artist"]
                                                              ["artist_name"],
                                                          style: const TextStyle(
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w400,
                                                              fontSize: 12,
                                                              color: Color(
                                                                  0xff403F3F)),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                  InkWell(
                                                    onTap: () {
                                                      controller
                                                          .updateAudioSourceList(
                                                              controller
                                                                  .songList);

                                                      controller.playSong(
                                                          controller.songList[
                                                                  index]
                                                              ["audio_file"],
                                                          index);

                                                      _scaffoldKey.currentState!.showBottomSheet(
                                                          (context) =>
                                                              MusicPlayerBottom(
                                                                  songs: controller
                                                                      .songList,
                                                                  albumName:
                                                                      "Promo",
                                                                  index: index),
                                                          enableDrag: false,
                                                          constraints:
                                                              const BoxConstraints(
                                                                  maxHeight: 75,
                                                                  maxWidth: double
                                                                      .infinity));
                                                      // controller.triggerPlay(controller.songList[index]["id"], context, index, "Quick picks",  controller.songList);
                                                    },
                                                    child: SvgPicture.asset(
                                                      "images/playbutton.svg",
                                                    ),
                                                  )
                                                ],
                                              )
                                            ],
                                          ),
                                        ),
                                      ))),
                        )
                      ],
                    ),
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Center(
                    child: Text(
                      "Ready to Explore 2geda stereo?",
                      style: TextStyle(
                          fontSize: 14,
                          color: Color(0xff161313),
                          fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  const Center(
                    child: Text(
                      "Select your choice below",
                      style: TextStyle(fontSize: 12, color: Color(0xff403F3F)),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {
                        Get.off(() => StereoHome());
                      },
                      child: SvgPicture.asset("images/listener.svg"),
                    ),
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Center(
                    child: InkWell(
                      onTap: () {
                        // controller.artist.id != null?
                        // Get.off(()=> UploadHome()):
                        RegisterArtistBottomSheet().show(context);
                      },
                      child: SvgPicture.asset("images/artist.svg"),
                    ),
                  ),
                  const SizedBox(
                    height: 50,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
