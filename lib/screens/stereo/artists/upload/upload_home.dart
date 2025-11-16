
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/artists/upload/recent_uploads.dart';
import 'package:twogeda/screens/stereo/artists/upload/share.dart';
import 'package:twogeda/screens/stereo/artists/upload/upload_view/new_upload.dart';

class UploadHome extends StatelessWidget {
  UploadHome({super.key});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) {
      _stereoStateController.getRecentUploads();
      // _stereoStateController.getArtistProfile();
    });

    return GetBuilder<StereoStateController>(builder: (controller) {
      return LoadingOverlay(
        isLoading: controller.isLoading,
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
              "Upload",
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            actions: [
              Image.asset("images/logo2.png"),
              const SizedBox(
                width: 20,
              )
            ],
          ),
          body: RefreshIndicator(
            onRefresh: controller.getArtistProfile,
            child: Container(
              height: double.infinity,
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: SingleChildScrollView(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    const Text(
                      "Artist Overview",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 120,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: const Color(0xffF5F5F5),
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${controller.artist.totalPlays ?? 0}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 24),
                                ),
                                const Text(
                                  "Plays",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: Color(0xff4F0DA3)),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Container(
                            height: 120,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: const Color(0xffF5F5F5),
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${controller.artist.totalLikes ?? 0}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 24),
                                ),
                                const Text(
                                  "Likes",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: Color(0xff4F0DA3)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 120,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: const Color(0xffF5F5F5),
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  controller.artist.profile == null
                                      ? "0"
                                      : controller.artist.profile!.sticker
                                          .toString(),
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 24),
                                ),
                                const Text(
                                  "Stickers",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: Color(0xff4F0DA3)),
                                ),
                              ],
                            ),
                          ),
                        ),
                        const SizedBox(
                          width: 10,
                        ),
                        Expanded(
                          child: Container(
                            height: 120,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                color: const Color(0xffF5F5F5),
                                borderRadius: BorderRadius.circular(10)),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  "${controller.artist.totalDownloads ?? 0}",
                                  // "${controller.artist.profile!. ?? 0}",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 24),
                                ),
                                const Text(
                                  "Downloads",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: Color(0xff4F0DA3)),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Center(
                      child: Image.asset("images/AD.png"),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    const Text(
                      "Promotions",
                      style:
                          TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    // SingleChildScrollView(
                    //   scrollDirection: Axis.horizontal,
                    //   child: Row(
                    //     children: [
                    //       Image.asset(
                    //         "images/Promo card.png"
                    //       ),
                    //       SizedBox(width: 10,),
                    //       Image.asset(
                    //         "images/Promo card.png"
                    //       ),
                    //       SizedBox(width: 10,),
                    //       Image.asset(
                    //         "images/Promo card.png"
                    //       ),
                    //     ],
                    //   ),
                    // ),
                    const SizedBox(
                      height: 20,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Recent Uploads",
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 16,
                              color: Colors.black),
                        ),
                        InkWell(
                          onTap: () {
                            Navigator.of(context).push(MaterialPageRoute(
                                builder: (context) => RecentUploadScreen()));
                          },
                          child: const Text(
                            "More",
                            style: TextStyle(
                                fontWeight: FontWeight.w400,
                                color: Color(0xff4F0DA3),
                                fontSize: 12),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Column(
                        children: List.generate(
                      controller.recentUploads.length,
                      (index) => Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 15),
                        padding: const EdgeInsets.all(15),
                        decoration: BoxDecoration(
                            color: const Color(0xffF5F5F5),
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  child: Row(
                                    children: [
                                      Container(
                                        height: 35,
                                        width: 35,
                                        decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(5),
                                            image: DecorationImage(
                                                image: NetworkImage(controller
                                                        .recentUploads[index]
                                                    ["cover_image"]))),
                                      ),
                                      const SizedBox(
                                        width: 10,
                                      ),
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            controller.recentUploads[index]
                                                ["title"],
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14),
                                          ),
                                          Text(
                                            controller.recentUploads[index]
                                                ["artist"]["artist_name"],
                                            style: const TextStyle(
                                                fontWeight: FontWeight.w400,
                                                fontSize: 14,
                                                color: Color(0xff403F3F)),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                ),
                                PopupMenuButton<String>(
                                  surfaceTintColor: Colors.white,
                                  color: Colors.white,
                                  onSelected: (value) {},
                                  shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(10)),
                                  itemBuilder: (BuildContext context) => [
                                    PopupMenuItem<String>(
                                        onTap: () {
                                          controller.deleteSong(controller
                                              .recentUploads[index]["id"]);
                                        },
                                        child: const Row(
                                          children: [
                                            Icon(Icons.delete_outline),
                                            SizedBox(
                                              width: 10,
                                            ),
                                            Text("Delete")
                                          ],
                                        )),
                                    const PopupMenuItem<String>(
                                        value: '1',
                                        child: Row(
                                          children: [
                                            Icon(Icons.delete),
                                            SizedBox(
                                              width: 10,
                                            ),
                                            Text("Promote")
                                          ],
                                        )),
                                    PopupMenuItem<String>(
                                        onTap: () {
                                          Navigator.of(context).push(
                                              MaterialPageRoute(
                                                  builder: (context) =>
                                                      ShareScreen(
                                                          details: controller
                                                                  .recentUploads[
                                                              index])));
                                        },
                                        child: const Row(
                                          children: [
                                            Icon(Icons.share),
                                            SizedBox(
                                              width: 10,
                                            ),
                                            Text("Share")
                                          ],
                                        )),
                                  ],
                                )
                              ],
                            ),
                            const Divider(
                              thickness: 0.5,
                              color: Color(0xffD0D5DD),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      controller.recentUploads[index]["plays"]
                                          .toString(),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 18),
                                    ),
                                    const Text(
                                      "Plays",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12,
                                          color: Color(0xff4F0DA3)),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      controller.recentUploads[index]["likes"]
                                          .toString(),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 18),
                                    ),
                                    const Text(
                                      "Likes",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12,
                                          color: Color(0xff4F0DA3)),
                                    ),
                                  ],
                                ),
                                const Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      "0",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 18),
                                    ),
                                    Text(
                                      "Playlist entries",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12,
                                          color: Color(0xff4F0DA3)),
                                    ),
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      controller.recentUploads[index]
                                              ["downloads"]
                                          .toString(),
                                      style: const TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 18),
                                    ),
                                    const Text(
                                      "Downloads",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          fontSize: 12,
                                          color: Color(0xff4F0DA3)),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    )),
                    const SizedBox(
                      height: 40,
                    ),
                    Center(
                      child: Image.asset("images/AD.png"),
                    ),
                    const SizedBox(
                      height: 40,
                    ),
                  ],
                ),
              ),
            ),
          ),
          floatingActionButton: FloatingActionButton(
            onPressed: () {
              Navigator.of(context).push(
                  MaterialPageRoute(builder: (context) => const NewUploadScreen()));
            },
            backgroundColor: const Color(0xffFF8A15),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(200)),
            child: const Icon(
              Icons.add,
              color: Colors.white,
            ),
          ),
        ),
      );
    });
  }
}
