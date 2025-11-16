import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gif/gif.dart';
import 'package:just_audio/just_audio.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:step_progress_indicator/step_progress_indicator.dart';

import '../../screens/stereo/music_player/album-music-player.dart';

class MusicPlayerBottom extends StatelessWidget {
  List<dynamic> songs;
  String albumName;
  int index;

  MusicPlayerBottom(
      {super.key,
      required this.songs,
      required this.albumName,
      required this.index});

  final SwiperController _swiperController = SwiperController();
  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return Scaffold(
        body: InkWell(
          onTap: () {
            Get.to(() => AlbumPlayerScreen(
                  songs: songs,
                  albumName: albumName,
                  index: controller.playIndex,
                ));
          },
          child: SizedBox(
            height: 70,
            width: double.infinity,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Obx(
                  () => StepProgressIndicator(
                    totalSteps: controller.duration.value.inMilliseconds <= 0
                        ? 1
                        : controller.duration.value.inMilliseconds,
                    currentStep: controller.position.value.inMilliseconds,
                    size: 4,
                    padding: 0,
                    selectedColor: const Color(0xff4F0DA3),
                    unselectedColor: const Color(0xffFF8A15),
                  ),
                ),
                Expanded(
                  child: Container(
                    width: double.infinity,
                    color: Colors.white,
                    padding:
                        const EdgeInsets.symmetric(vertical: 5, horizontal: 15),
                    child: Row(
                      children: [
                        Expanded(
                            child: Swiper(
                          controller: _swiperController,
                          itemCount: songs.length,
                          itemHeight: 70,
                          onIndexChanged: (index) {
                            controller.playNext(
                                songs[index]["id"], context, index);
                          },
                          itemBuilder: (context, index) => Row(
                            children: [
                              SizedBox(
                                height: 50,
                                width: 50,
                                child: (songs[controller.playIndex]
                                            ["cover_image"] ==
                                        null)
                                    ? Gif(
                                        autostart: Autostart.loop,
                                        placeholder: (context) => const Center(
                                            child: CircularProgressIndicator()),
                                        image: const AssetImage(
                                          'images/cassette.gif',
                                        ),
                                        height: 50,
                                        width: 50,
                                      )
                                    : Image.network(
                                        songs[controller.playIndex]
                                            ["cover_image"],
                                        height: 200,
                                        width: double.infinity,
                                      ),
                              ),
                              const SizedBox(
                                width: 8,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    songs[controller.playIndex]["title"],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w500,
                                        fontSize: 14,
                                        color: Colors.black),
                                  ),
                                  Text(
                                    songs[controller.playIndex]["artist"]
                                        ["artist_name"],
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        fontWeight: FontWeight.w400,
                                        fontSize: 12,
                                        color: Color(0xff403F3F)),
                                  ),
                                ],
                              )
                            ],
                          ),
                        )),
                        const SizedBox(
                          width: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                            InkWell(
                              onTap: () {
                                controller.stopSong();
                                _swiperController.previous();
                                controller.playNext(
                                    songs[controller.playIndex]["id"],
                                    context,
                                    controller.playIndex);
                              },
                              child: const Icon(
                                Icons.skip_previous,
                                color: Colors.black,
                                size: 24,
                              ),
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            StreamBuilder<PlayerState>(
                              stream: controller.audioPlayer.playerStateStream,
                              builder: (context, snapshot) {
                                final playerState = snapshot.data;
                                final processingState =
                                    playerState?.processingState;
                                final playing = playerState?.playing;
                                if (processingState ==
                                        ProcessingState.loading ||
                                    processingState ==
                                        ProcessingState.buffering) {
                                  return const CircularProgressIndicator();
                                } else if (playing != true) {
                                  return IconButton(
                                    icon: const Icon(Icons.play_arrow),
                                    iconSize: 30.0,
                                    color: Colors.black,
                                    onPressed: controller.audioPlayer.play,
                                  );
                                } else if (processingState !=
                                    ProcessingState.completed) {
                                  return IconButton(
                                    icon: const Icon(Icons.pause),
                                    iconSize: 30.0,
                                    color: Colors.black,
                                    onPressed: controller.audioPlayer.pause,
                                  );
                                } else {
                                  return IconButton(
                                    icon: const Icon(Icons.replay),
                                    iconSize: 30.0,
                                    color: Colors.black,
                                    onPressed: () => controller.audioPlayer
                                        .seek(Duration.zero),
                                  );
                                }
                              },
                            ),
                            const SizedBox(
                              width: 10,
                            ),
                            InkWell(
                              onTap: () {
                                controller.stopSong();
                                _swiperController.next();
                                controller.playNext(
                                    songs[controller.playIndex]["id"],
                                    context,
                                    controller.playIndex);
                              },
                              child: const Icon(
                                Icons.skip_next,
                                color: Colors.black,
                                size: 24,
                              ),
                            ),
                          ],
                        )
                      ],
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
