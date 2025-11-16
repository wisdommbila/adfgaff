import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/widgets/bottom_sheet/options_bottom.dart';

class AlbumView extends StatelessWidget {
  var details;
  List<dynamic> songs;
  AlbumView({super.key, required this.details, required this.songs});

  @override
  Widget build(BuildContext context) {
    log(details.toString());

    return GetBuilder<StereoStateController>(builder: (controller) {
      return LoadingOverlay(
        isLoading: controller.isLoading,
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
                        color: const Color(0xffFF8A15).withOpacity(0.85)),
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
                            Image.network(
                              details["cover_image"],
                              height: 75,
                              width: 75,
                            ),
                            const SizedBox(
                              width: 15,
                            ),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    details["name"],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        fontSize: 20),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    "${details["songs"].length} songs",
                                    style: const TextStyle(
                                        color: Colors.white, fontSize: 14),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        details["artist"]["artist_name"],
                                        style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 15,
                                            fontWeight: FontWeight.w500),
                                      ),
                                      SvgPicture.asset("images/download.svg")
                                    ],
                                  ),
                                ],
                              ),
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
                  child: (songs.isEmpty)
                      ? const Center(
                          child: Text("No songs available"),
                        )
                      : SingleChildScrollView(
                          child: Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 20),
                              child: Column(
                                  children: List.generate(
                                      songs.length,
                                      (index) => Padding(
                                            padding: const EdgeInsets.only(
                                                bottom: 20),
                                            child: ListTile(
                                              onTap: () {
                                                controller.triggerPlay(
                                                    songs[index]["id"],
                                                    context,
                                                    index,
                                                    details["name"],
                                                    songs);
                                              },
                                              contentPadding: EdgeInsets.zero,
                                              leading: Container(
                                                height: 75,
                                                width: 75,
                                                decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    image: DecorationImage(
                                                        image: NetworkImage(
                                                          songs[index]
                                                              ["cover_image"],
                                                        ),
                                                        fit: BoxFit.cover)),
                                              ),
                                              title: Text(
                                                songs[index]["title"] ?? "",
                                                style: const TextStyle(
                                                    color: Colors.black,
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16),
                                              ),
                                              trailing: InkWell(
                                                onTap: () {
                                                  OptionBottomSheet()
                                                      .show(songs[index]);
                                                },
                                                child:
                                                    const Icon(Icons.more_vert),
                                              ),
                                            ),
                                          )))),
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
