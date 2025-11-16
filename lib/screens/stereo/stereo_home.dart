import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';

import 'listener/library/library_view.dart';
import 'listener/search/search_screen.dart';
import 'listener/tab_views/artists/artist_view.dart';
import 'listener/tab_views/charts/charts_view.dart';
import 'listener/tab_views/explore/explore_view.dart';
import 'listener/tab_views/home/home.dart';
import 'listener/tab_views/new/new.dart';
import 'listener/tab_views/toptracks/toptracks.dart';

class StereoHome extends StatelessWidget {
  StereoHome({super.key});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _stereoStateController.getAlbums();
      _stereoStateController.getRecentAlbums();
      _stereoStateController.getAllSongs();
      _stereoStateController.getTopAlbums();
      _stereoStateController.getTrendingSongs();
      _stereoStateController.getCategories();
      _stereoStateController.getAllArtists();
      _stereoStateController.getLibrary();
    });

    return GetBuilder<StereoStateController>(builder: (controller) {
      return DefaultTabController(
        length: 6,
        child: LoadingOverlay(
          isLoading: controller.isPlayLoading || controller.isItemLoading,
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
                "Stereo",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              actions: [
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => SearchScreen()));
                  },
                  child: const Icon(
                    Icons.search,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
                InkWell(
                  onTap: () {
                    Navigator.of(context).push(
                        MaterialPageRoute(builder: (context) => LibraryView()));
                  },
                  child: const Icon(
                    Icons.library_music,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(
                  width: 20,
                ),
              ],
            ),
            body: Container(
              height: double.infinity,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                children: [
                  const SizedBox(
                    height: 20,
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
                        text: "Home",
                      ),
                      Tab(
                        text: "Explore",
                      ),
                      Tab(
                        text: "New",
                      ),
                      Tab(
                        text: "Top tracks",
                      ),
                      Tab(
                        text: "Charts",
                      ),
                      Tab(
                        text: "Artists",
                      ),
                    ],
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  Expanded(
                    child: (controller.isLoading)
                        ? const Center(child: CircularProgressIndicator())
                        : TabBarView(
                            children: [
                              const Home(),
                              const ExploreView(),
                              const New(),
                              const TopTracks(),
                              const ChartsView(),
                              ArtistView(),
                            ],
                          ),
                  ),
                  // AD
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
