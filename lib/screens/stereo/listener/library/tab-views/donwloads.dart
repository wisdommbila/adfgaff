import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:skeletonizer/skeletonizer.dart';

import '../../../../../widgets/bottom_sheet/options_bottom.dart';

class DownloadsView extends StatelessWidget {
  const DownloadsView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return (controller.downloadedSongs.isEmpty)
          ? const Center(
              child: Text("No songs available"),
            )
          : GridView.builder(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 10,
                  mainAxisExtent: 250,
                  mainAxisSpacing: 20),
              itemCount: controller.downloadedSongs.length,
              itemBuilder: (context, index) {
                return Skeletonizer(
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
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(
                                  image: (controller.downloadedSongs[index]
                                              ["cover_image"] ==
                                          null)
                                      ? const AssetImage("images/audio.jpg")
                                          as ImageProvider
                                      : NetworkImage(
                                          controller.downloadedSongs[index]
                                              ["cover_image"]),
                                  fit: BoxFit.cover)),
                          child: Align(
                            alignment: Alignment.topRight,
                            child: Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              child: InkWell(
                                onTap: () {
                                  OptionBottomSheet()
                                      .show(controller.downloadedSongs[index]);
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
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    controller.downloadedSongs[index]["title"],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Colors.black),
                                  ),
                                  Text(
                                    controller.downloadedSongs[index]["artist"]
                                        ["artist_name"],
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                        color: Color(0xff403F3F)),
                                  ),
                                ],
                              ),
                            ),
                            InkWell(
                              onTap: () {
                                controller.triggerPlay(
                                    controller.downloadedSongs[index]["id"],
                                    context,
                                    index,
                                    "Downloads",
                                    controller.downloadedSongs);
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
                );
              },
            );
    });
  }
}
