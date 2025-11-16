import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/home/album_view.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../widgets/bottom_sheet/options_bottom.dart';

class New extends StatelessWidget {
  const New({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // NEW RELEASE
            SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "New release",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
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
                                                  image: (controller.trendingSongs[
                                                                  index]
                                                              ["cover_image"] ==
                                                          null)
                                                      ? const AssetImage(
                                                              "images/audio.jpg")
                                                          as ImageProvider
                                                      : NetworkImage(controller
                                                              .trendingSongs[
                                                          index]["cover_image"]),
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
                                                  OptionBottomSheet().show(
                                                      controller.trendingSongs[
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
                                                    CrossAxisAlignment.start,
                                                children: [
                                                  Text(
                                                    controller.trendingSongs[
                                                        index]["title"],
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 14,
                                                        color: Colors.black),
                                                  ),
                                                  Text(
                                                    controller.trendingSongs[
                                                            index]["artist"]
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
                                                    controller.trendingSongs[
                                                        index]["id"],
                                                    context,
                                                    index,
                                                    "New",
                                                    controller.trendingSongs);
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

            // NEW RELEASE
            SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    "New albums",
                    style: TextStyle(
                        fontWeight: FontWeight.w500,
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
                            controller.recentAlbums.length,
                            (index) => InkWell(
                                  onTap: () {
                                    Navigator.of(context)
                                        .push(MaterialPageRoute(
                                            builder: (context) => AlbumView(
                                                  details: controller
                                                      .recentAlbums[index],
                                                  songs: controller
                                                          .recentAlbums[index]
                                                      ["songs"],
                                                )));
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
                                                  image: (controller.recentAlbums[
                                                                  index]
                                                              ["cover_image"] ==
                                                          null)
                                                      ? const AssetImage(
                                                              "images/audio.jpg")
                                                          as ImageProvider
                                                      : NetworkImage(controller
                                                                  .recentAlbums[
                                                              index]
                                                          ["cover_image"]),
                                                  fit: BoxFit.cover)),
                                        ),
                                        const SizedBox(
                                          height: 5,
                                        ),
                                        Column(
                                          children: [
                                            Text(
                                              controller.recentAlbums[index]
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
                                              controller.recentAlbums[index]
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
          ],
        ),
      );
    });
  }
}
