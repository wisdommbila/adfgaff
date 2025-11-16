import 'package:card_swiper/card_swiper.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:gif/gif.dart';
import 'package:just_audio/just_audio.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:share_plus/share_plus.dart';

class AlbumPlayerScreen extends StatelessWidget {
  List<dynamic> songs;
  String albumName;
  int index;

  AlbumPlayerScreen(
      {super.key,
      required this.songs,
      required this.albumName,
      required this.index});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();
  final SwiperController _swiperController = SwiperController();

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
                  Expanded(
                    flex: 8,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.pop(context);
                                },
                                child: const Icon(
                                  Icons.keyboard_arrow_down_rounded,
                                ),
                              ),
                              Text(
                                "FROM ${albumName.toUpperCase()}",
                                style: const TextStyle(
                                    fontWeight: FontWeight.w400,
                                    fontSize: 14,
                                    color: Color(0xff403F3F)),
                              ),
                              InkWell(
                                onTap: () {
                                  // Navigator.pop(context);
                                },
                                child: const Icon(
                                  Icons.more_vert,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 30,
                          ),
                          (songs.isEmpty)
                              ? const Center(
                                  child: Text("No songs available"),
                                )
                              : Column(
                                  children: [
                                    Column(
                                      children: [
                                        SizedBox(
                                          height: 300,
                                          width: double.infinity,
                                          child: Swiper(
                                            controller: _swiperController,
                                            itemCount: songs.length,
                                            itemHeight: 300,
                                            itemWidth: double.infinity,
                                            onIndexChanged: (index) {
                                              controller.playNext(
                                                  songs[index]["id"],
                                                  context,
                                                  index);
                                            },
                                            itemBuilder: (context, index) =>
                                                (songs[controller.playIndex]
                                                            ["cover_image"] ==
                                                        null)
                                                    ? Gif(
                                                        autostart:
                                                            Autostart.loop,
                                                        placeholder: (context) =>
                                                            const Center(
                                                                child:
                                                                    CircularProgressIndicator()),
                                                        image: const AssetImage(
                                                            'images/cassette.gif'),
                                                      )
                                                    : Image.network(
                                                        songs[controller
                                                                .playIndex]
                                                            ["cover_image"],
                                                        height: 200,
                                                        width: double.infinity,
                                                      ),
                                          ),
                                        ),
                                      ],
                                    ),
                                    const SizedBox(
                                      height: 30,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                songs[controller.playIndex]
                                                    ["title"],
                                                style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 24,
                                                    color: Color(0xff161313)),
                                              ),
                                              Text(
                                                songs[controller.playIndex]
                                                    ["artist"]["artist_name"],
                                                style: const TextStyle(
                                                    fontSize: 18,
                                                    color: Color(0xff403F3F)),
                                              ),
                                            ],
                                          ),
                                        ),
                                        InkWell(
                                          onTap: () {
                                            controller.downloadSond(
                                                songs[controller.playIndex]
                                                    ["id"]);
                                          },
                                          child: const Icon(
                                            Icons.download,
                                            color: Color(0xff4F0DA3),
                                          ),
                                        )
                                      ],
                                    ),
                                  ],
                                )
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    flex: 4,
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(15),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [
                            Color(0xff4F0DA3),
                            Color(0xff4F0DA3),
                            Color(0xff611A94),
                            Color(0xff611A94),
                            Color(0xffFF8A15),
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                        ),
                        borderRadius: BorderRadius.only(
                          topLeft: Radius.circular(20),
                          topRight: Radius.circular(20),
                        ),
                      ),
                      child: Column(
                        children: [
                          Obx(
                            () => Slider.adaptive(
                              value: controller.position.value.inMilliseconds
                                          .toDouble() ==
                                      controller.duration.value.inMilliseconds
                                          .toDouble()
                                  ? controller.duration.value.inMilliseconds
                                      .toDouble()
                                  : controller.position.value.inMilliseconds
                                      .toDouble(),
                              max: controller.duration.value.inMilliseconds
                                  .toDouble(),
                              min: 0.0,
                              activeColor: const Color(0xffFF8A15),
                              onChanged: (double value) {
                                controller.updateSlider(value);
                              },
                              thumbColor: Colors.white,
                            ),
                          ),
                          Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 15),
                              child: Obx(
                                () => Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Text(
                                      controller.formatDuration(
                                          controller.position.value),
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 12),
                                    ),
                                    Text(
                                      controller.formatDuration(
                                          controller.duration.value),
                                      style: const TextStyle(
                                          color: Colors.white, fontSize: 12),
                                    ),
                                  ],
                                ),
                              )),
                          const SizedBox(
                            height: 40,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              // IconButton(
                              //   icon: Icon(controller.isShuffiling
                              //       ? Icons.shuffle_on
                              //       : Icons.shuffle),
                              //   iconSize: 30.0,
                              //   color: Colors.white,
                              //   onPressed: () {
                              //     controller.toggleShuffle(songs);
                              //   },
                              // ),
                              const SizedBox(height: 30, width: 30,),
                              InkWell(
                                onTap: () {
                                  controller.stopSong();
                                  _swiperController.previous();
                                  controller.playNext(
                                      songs[_swiperController.index]["id"],
                                      context,
                                      _swiperController.index);
                                },
                                child: const Icon(
                                  Icons.skip_previous,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              StreamBuilder<PlayerState>(
                                stream:
                                    controller.audioPlayer.playerStateStream,
                                builder: (context, snapshot) {
                                  final playerState = snapshot.data;
                                  final processingState =
                                      playerState?.processingState;
                                  final playing = playerState?.playing;
                                  if (processingState ==
                                          ProcessingState.loading ||
                                      processingState ==
                                          ProcessingState.buffering) {
                                    return const CircularProgressIndicator(
                                      color: Colors.white,
                                    );
                                  } else if (playing != true) {
                                    return IconButton(
                                      icon: const Icon(Icons.play_arrow),
                                      iconSize: 64.0,
                                      color: Colors.white,
                                      onPressed: controller.audioPlayer.play,
                                    );
                                  } else if (processingState !=
                                      ProcessingState.completed) {
                                    return IconButton(
                                      icon: const Icon(Icons.pause),
                                      iconSize: 64.0,
                                      color: Colors.white,
                                      onPressed: controller.audioPlayer.pause,
                                    );
                                  } else {
                                    return IconButton(
                                      icon: const Icon(Icons.replay),
                                      iconSize: 64.0,
                                      color: Colors.white,
                                      onPressed: () => controller.audioPlayer
                                          .seek(Duration.zero),
                                    );
                                  }
                                },
                              ),
                              InkWell(
                                onTap: () {
                                  controller.stopSong();
                                  _swiperController.next();
                                  controller.playNext(
                                      songs[_swiperController.index]["id"],
                                      context,
                                      _swiperController.index);
                                },
                                child: const Icon(
                                  Icons.skip_next,
                                  color: Colors.white,
                                  size: 24,
                                ),
                              ),
                              InkWell(
                                onTap: () {
                                  Share.share(
                                      'Check out this track ${songs[index]["audio_file"]}',
                                      subject: 'Hey!!!');
                                },
                                child: const Icon(
                                  Icons.share,
                                  color: Colors.white,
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
        ),
      );
    });
  }
}
