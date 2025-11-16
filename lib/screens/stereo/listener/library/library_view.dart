import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/library/tab-views/artists.dart';
import 'package:twogeda/screens/stereo/listener/library/tab-views/donwloads.dart';
import 'package:twogeda/screens/stereo/listener/library/tab-views/playlist/playlist.dart';
import 'package:twogeda/screens/stereo/listener/library/tab-views/recently-played.dart';

class LibraryView extends StatelessWidget {
  LibraryView({super.key});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _stereoStateController.getRecentlyPlayed();
      _stereoStateController.getDownloadedSongs();
      _stereoStateController.getAllPlaylist();
    });

    return GetBuilder<StereoStateController>(builder: (controller) {
      return LoadingOverlay(
        isLoading: controller.isPlayLoading,
        child: DefaultTabController(
          length: 4,
          child: Scaffold(
            appBar: AppBar(
              centerTitle: true,
              leading: InkWell(
                onTap: () {
                  Navigator.pop(context);
                },
                child: const Icon(
                  Icons.arrow_back,
                  color: Colors.black,
                ),
              ),
              title: const Text(
                "Library",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              actions: [
                Image.asset(
                  "assets/2geda-purple.png",
                  height: 45,
                  width: 45,
                ),
                const SizedBox(
                  width: 20,
                )
              ],
            ),
            body: Container(
              height: double.infinity,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(
                    height: 10,
                  ),
                  TabBar(
                    isScrollable: true,
                    padding: EdgeInsets.zero,
                    tabAlignment: TabAlignment.start,
                    unselectedLabelColor: const Color(0xff403F3F),
                    labelColor: Colors.white,
                    indicatorSize: TabBarIndicatorSize.tab,
                    indicator: BoxDecoration(
                        color: const Color(0xff4F0DA3),
                        borderRadius: BorderRadius.circular(25)),
                    dividerHeight: 0,
                    tabs: const [
                      Tab(
                        text: "Playlists",
                      ),
                      Tab(
                        text: "Recently Played",
                      ),
                      Tab(
                        text: "Artists",
                      ),
                      Tab(
                        text: "Downloads",
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Expanded(
                    child: (controller.isLoading)
                        ? const Center(child: CircularProgressIndicator())
                        : const TabBarView(
                            children: [
                              PlaylistView(),
                              RecentlyPlayedView(),
                              ArtistLibraryView(),
                              DownloadsView(),
                            ],
                          ),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Image.asset("images/AD.png"),
                  const SizedBox(
                    height: 20,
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
