import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/search/tab_views/all_results.dart';
import 'package:twogeda/screens/stereo/listener/search/tab_views/artists_results.dart';
import 'package:twogeda/screens/stereo/listener/search/tab_views/songs_result.dart';

class SearchScreen extends StatefulWidget {
  SearchScreen({super.key});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  bool _valueEmpty = true;

  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    List searches = [
      "Mohbad",
      "Bella Shmurda",
      "Tell am",
      "Sola kay",
      "2geda",
    ];

    return GetBuilder<StereoStateController>(builder: (controller) {
      return LoadingOverlay(
        isLoading: controller.isPlayLoading,
        child: DefaultTabController(
          length: 3,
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
                "Search",
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              actions: [
                Image.asset("images/logo2.png"),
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
                    Expanded(
                      flex: 9,
                      child: Column(
                        children: [
                          const SizedBox(
                            height: 20,
                          ),
                          TextFormField(
                            onTap: () {
                              // controller.updateFilteredList();
                              controller.updateFilteredSongList();
                              controller.updateFilteredArtistList();
                            },
                            onChanged: (value) {
                              if (value.isEmpty) {
                                setState(() {
                                  _valueEmpty = true;
                                });
                              } else {
                                setState(() {
                                  // controller.filterList(value);
                                  controller.filterSongList(value);
                                  controller.filterArtistList(value);
                                  _valueEmpty = false;
                                });
                              }
                            },
                            decoration: InputDecoration(
                                contentPadding:
                                    const EdgeInsets.symmetric(horizontal: 20),
                                fillColor: const Color(0xffF5F5F5),
                                filled: true,
                                enabledBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(25)),
                                focusedBorder: OutlineInputBorder(
                                    borderSide: BorderSide.none,
                                    borderRadius: BorderRadius.circular(25)),
                                prefixIcon: const Icon(
                                  Icons.search,
                                  color: Color(0xff403F3F),
                                ),
                                hintText: "Find artist, music, album",
                                hintStyle: const TextStyle(
                                    color: Color(0xff403F3F), fontSize: 14)),
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          (_valueEmpty)
                              ? SingleChildScrollView(
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          const Text(
                                            "Recent searches",
                                            style: TextStyle(
                                                fontWeight: FontWeight.w500,
                                                fontSize: 16,
                                                color: Colors.black),
                                          ),
                                          InkWell(
                                              onTap: () {},
                                              child: SvgPicture.asset(
                                                  "images/Clear all.svg")),
                                        ],
                                      ),
                                      const SizedBox(
                                        height: 20,
                                      ),
                                      // Column(
                                      //   children: List.generate(
                                      //     _searches.length,
                                      //     (index) => Padding(
                                      //       padding: const EdgeInsets.only(bottom: 10),
                                      //       child: Row(
                                      //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      //         children: [
                                      //           Text(
                                      //             _searches[index],
                                      //             style: const TextStyle(
                                      //               fontSize: 14,
                                      //               color: Color(0xff403F3F)
                                      //             ),
                                      //           ),
                                      //           const Icon(
                                      //             Icons.close,
                                      //             color: Color(0xff403F3F),
                                      //           )
                                      //         ],
                                      //       ),
                                      //     )
                                      //   ),
                                      // ),
                                    ],
                                  ),
                                )
                              : TabBar(
                                  padding: EdgeInsets.zero,
                                  unselectedLabelColor: const Color(0xff403F3F),
                                  labelColor: Colors.white,
                                  indicatorSize: TabBarIndicatorSize.tab,
                                  indicator: BoxDecoration(
                                      color: const Color(0xff4F0DA3),
                                      borderRadius: BorderRadius.circular(25)),
                                  dividerHeight: 0,
                                  tabs: const [
                                      Tab(
                                        text: "All",
                                      ),
                                      Tab(
                                        text: "Songs",
                                      ),
                                      Tab(
                                        text: "Artists",
                                      ),
                                    ]),
                          const SizedBox(
                            height: 20,
                          ),
                          (_valueEmpty)
                              ? const SizedBox()
                              : const Expanded(
                                  child: TabBarView(
                                    children: [
                                      AllResult(),
                                      SongsResult(),
                                      ArtistResult(),
                                    ],
                                  ),
                                )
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
                )),
          ),
        ),
      );
    });
  }
}
