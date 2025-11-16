import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/home/album_view.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/home/quick_picks.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/home/top_albums.dart';
import 'package:twogeda/widgets/bottom_sheet/options_bottom%20copy.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../widgets/bottom_sheet/options_bottom.dart';
import 'today_top_hits.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    final StereoStateController stereoStateController =
        Get.find<StereoStateController>();

    List specialPicks = [
      {
        "image": "images/hit.png",
        "title": "90's hit",
      },
      {
        "image": "images/lop.png",
        "title": "Life of the party",
      },
      {
        "image": "images/burna.png",
        "title": "Afrojams",
      },
    ];

    return GetBuilder<StereoStateController>(builder: (controller) {
      return SingleChildScrollView(
        child: Column(
          children: [
            // QUICK PICKS ROW
            SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Quick picks",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const QuickPicksView()));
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

            // TODAY BIG HITS
            SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Today’s big hits",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const TodayTopHits()));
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
                                                    "Today big hits",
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
              height: 30,
            ),

            // TOP ALBUMS
            SizedBox(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        "Top albums",
                        style: TextStyle(
                            fontWeight: FontWeight.w500,
                            fontSize: 16,
                            color: Colors.black),
                      ),
                      InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => const TopAlbum()));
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

            // SPECIAL PICKS
            // SizedBox(
            //   child: Column(
            //     crossAxisAlignment: CrossAxisAlignment.start,
            //     children: [
            //       const Text(
            //         "Special picks for you",
            //         style: TextStyle(
            //           fontWeight: FontWeight.w500,
            //           fontSize: 16,
            //           color: Colors.black
            //         ),
            //       ),
            //       const SizedBox(
            //         height: 10,
            //       ),
            //       SingleChildScrollView(
            //         scrollDirection: Axis.horizontal,
            //         child: Row(
            //           children: _specialPicks.map((pick) => Container(
            //             margin: const EdgeInsets.only(right: 15),
            //             // width: 168,
            //             child: Column(
            //               children: [
            //                 Container(
            //                   height: 99,
            //                   width: 111,
            //                   decoration: BoxDecoration(
            //                     borderRadius: BorderRadius.circular(5),
            //                     image: DecorationImage(
            //                       image: AssetImage(
            //                         pick["image"]
            //                       ),
            //                       fit: BoxFit.cover
            //                     )
            //                   ),
            //                 ),
            //                 const SizedBox(height: 5,),
            //                 Text(
            //                   pick["title"],
            //                   style: const TextStyle(
            //                     fontWeight: FontWeight.w500,
            //                     fontSize: 10,
            //                     color: Colors.black
            //                   ),
            //                 )
            //               ],
            //             ),
            //           )).toList(),
            //         ),
            //       )
            //     ],
            //   ),
            // ),

            const SizedBox(
              height: 30,
            ),
          ],
        ),
      );
    });
  }
}
