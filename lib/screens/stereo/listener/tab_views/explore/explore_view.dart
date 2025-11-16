import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/explore/recommend-songs-view.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/explore/recommended-album-view.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/home/album_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../widgets/bottom_sheet/options_bottom copy.dart';

class ExploreView extends StatelessWidget {
  const ExploreView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return SingleChildScrollView(
        child: Column(
          children: [
            // RECOMMENDED ROW
            SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Recommended songs",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  const RecommendedSongView()));
                        },
                        child: const Row(
                          children: [
                            Text(
                              "More",
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff4F0DA3),
                                  fontSize: 12),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Color(0xff4F0DA3),
                              size: 12,
                            )
                          ],
                        ),
                      ),
                    ],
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
                                    margin: const EdgeInsets.only(right: 15),
                                    width: 168,
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 160,
                                          width: 168,
                                          decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              image: DecorationImage(
                                                  image: (controller.songList[
                                                                  index]
                                                              ["cover_image"] ==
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
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 10),
                                              child: InkWell(
                                                onTap: () {
                                                  OptionBottomSheet2().show(
                                                      controller
                                                          .songList[index]);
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    controller.songList[index]
                                                        ["title"],
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                        color: Colors.black),
                                                  ),
                                                  Text(
                                                    controller.songList[index]
                                                            ["artist"]
                                                        ["artist_name"],
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w400,
                                                        fontSize: 12,
                                                        color:
                                                            Color(0xff403F3F)),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            InkWell(
                                              onTap: () {
                                                controller.triggerPlay(
                                                    controller.songList[index]
                                                        ["id"],
                                                    context,
                                                    index,
                                                    "Quick picks",
                                                    controller.songList);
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
              height: 30,
            ),

            // AD
            Image.asset("images/AD.png"),

            const SizedBox(
              height: 20,
            ),

            SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Recommended albums",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const RecommendedAlbums()));
                        },
                        child: const Row(
                          children: [
                            Text(
                              "More",
                              style: TextStyle(
                                  fontWeight: FontWeight.w400,
                                  color: Color(0xff4F0DA3),
                                  fontSize: 12),
                            ),
                            Icon(
                              Icons.arrow_forward_ios,
                              color: Color(0xff4F0DA3),
                              size: 12,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                        children: List.generate(
                            controller.topAlbums.length,
                            (index) => InkWell(
                                  onTap: () {
                                    Get.to(() => AlbumView(
                                          details: controller.topAlbums[index],
                                          songs: controller.topAlbums[index]
                                              ["songs"],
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
                                              borderRadius:
                                                  BorderRadius.circular(5),
                                              image: DecorationImage(
                                                  image: (controller.topAlbums[
                                                                  index]
                                                              ["cover_image"] ==
                                                          null)
                                                      ? const AssetImage(
                                                              "images/audio.jpg")
                                                          as ImageProvider
                                                      : NetworkImage(controller
                                                              .topAlbums[index]
                                                          ["cover_image"]),
                                                  fit: BoxFit.cover)),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Column(
                                          children: [
                                            Text(
                                              controller.topAlbums[index]
                                                  ["name"],
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.w500,
                                                  fontSize: 14,
                                                  color: Colors.black),
                                            ),
                                            const SizedBox(
                                              height: 2,
                                            ),
                                            Text(
                                              controller.topAlbums[index]
                                                  ["artist"]["artist_name"],
                                              style: const TextStyle(
                                                  fontWeight: FontWeight.w400,
                                                  fontSize: 12,
                                                  color: Color(0xff403F3F)),
                                            ),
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
              height: 30,
            ),
          ],
        ),
      );
    });
  }
}
