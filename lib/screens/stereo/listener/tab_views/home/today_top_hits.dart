import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';

import '../../../../../widgets/bottom_sheet/options_bottom.dart';

class TodayTopHits extends StatelessWidget {
  const TodayTopHits({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return Scaffold(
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
                child: Stack(
                  children: [
                    Container(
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
                                  Navigator.pop(context);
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
                                    "Today’s big hits",
                                    style: TextStyle(
                                        fontWeight: FontWeight.w500,
                                        color: Colors.white,
                                        fontSize: 20),
                                  ),
                                  const SizedBox(
                                    height: 5,
                                  ),
                                  Text(
                                    "${controller.trendingSongs.length} songs",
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
                    Positioned(
                      right: 0,
                      bottom: 0,
                      child: Padding(
                        padding: const EdgeInsets.all(20.0),
                        child: SvgPicture.asset("images/download.svg"),
                      ),
                    )
                  ],
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Expanded(
                child: (controller.trendingSongs.isEmpty)
                    ? const Center(
                        child: Text("Nothing here :("),
                      )
                    : SingleChildScrollView(
                        child: Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 20),
                            child: ListView.separated(
                              primary: false,
                              shrinkWrap: true,
                              itemCount: controller.trendingSongs.length,
                              separatorBuilder: (context, index) {
                                return const Divider(
                                  color: Color(0xffD0D5DD),
                                );
                              },
                              itemBuilder: (context, index) {
                                return ListTile(
                                  onTap: () {
                                    controller.triggerPlay(
                                        controller.trendingSongs[index]["id"],
                                        context,
                                        index,
                                        "Today top hits",
                                        controller.trendingSongs);
                                  },
                                  contentPadding: EdgeInsets.zero,
                                  leading: Container(
                                    height: 75,
                                    width: 75,
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5),
                                        image: DecorationImage(
                                            image: controller.trendingSongs[
                                                        index]["cover_image"] ==
                                                    null
                                                ? const AssetImage(
                                                        "images/audio.jpg")
                                                    as ImageProvider
                                                : NetworkImage(controller
                                                        .trendingSongs[index]
                                                    ["cover_image"]),
                                            fit: BoxFit.cover)),
                                  ),
                                  title: Text(
                                    controller.trendingSongs[index]["title"],
                                    style: const TextStyle(
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16),
                                  ),
                                  subtitle: Text(
                                    controller.trendingSongs[index]["artist"]
                                        ["artist_name"],
                                    style: const TextStyle(
                                        color: Color(0xff403F3F), fontSize: 12),
                                  ),
                                  trailing: InkWell(
                                    onTap: () {
                                      OptionBottomSheet().show(
                                          controller.trendingSongs[index]);
                                    },
                                    child: const Icon(Icons.more_vert),
                                  ),
                                );
                              },
                            )),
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
      );
    });
  }
}
