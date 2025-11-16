
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/artists/upload/share.dart';

class RecentUploadScreen extends StatelessWidget {
  RecentUploadScreen({super.key});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return Scaffold(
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
            "Recent uploads",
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
                flex: 12,
                child: SingleChildScrollView(
                    child: Column(
                  children: [
                    TextFormField(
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
                          hintText: "Search for music",
                          hintStyle: const TextStyle(
                              color: Color(0xff403F3F), fontSize: 14)),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    ListView.separated(
                        primary: false,
                        shrinkWrap: true,
                        itemBuilder: (context, index) {
                          return Container(
                            width: double.infinity,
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
                                                    image: NetworkImage(
                                                        controller.recentUploads[
                                                                index]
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
                                          borderRadius:
                                              BorderRadius.circular(10)),
                                      itemBuilder: (BuildContext context) => [
                                        const PopupMenuItem<String>(
                                            value: '1',
                                            child: Row(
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          controller.recentUploads[index]
                                                  ["plays"]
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Text(
                                          controller.recentUploads[index]
                                                  ["likes"]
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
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
                          );
                        },
                        separatorBuilder: (context, index) {
                          return const SizedBox(
                            height: 15,
                          );
                        },
                        itemCount: controller.recentUploads.length)
                  ],
                )),
              ),
              Expanded(
                flex: 2,
                child: Center(
                  child: Image.asset("images/AD.png"),
                ),
              )
            ],
          ),
        ),
      );
    });
  }
}
