import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/home/album_view.dart';

class RecommendedAlbums extends StatelessWidget {
  const RecommendedAlbums({super.key});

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
            "Recommended albums",
            style: TextStyle(fontWeight: FontWeight.bold),
          ),
          actions: [
            Image.asset(
              "images/logo2.png",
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
              Expanded(
                child: controller.recentAlbums.isEmpty
                    ? const Center(
                        child: Text("Nothing here :("),
                      )
                    : ListView.separated(
                        primary: false,
                        shrinkWrap: true,
                        itemCount: controller.recentAlbums.length,
                        separatorBuilder: (context, index) {
                          return const Divider(
                            color: Color(0xffD0D5DD),
                          );
                        },
                        itemBuilder: (context, index) {
                          return ListTile(
                            onTap: () {
                              Get.to(() => AlbumView(
                                    details: controller.recentAlbums[index],
                                    songs: controller.recentAlbums[index]
                                        ["songs"],
                                  ));
                            },
                            contentPadding: EdgeInsets.zero,
                            leading: Container(
                              height: 75,
                              width: 75,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  image: DecorationImage(
                                      image: (controller.recentAlbums[index]
                                                  ["cover_image"] ==
                                              null)
                                          ? const AssetImage("images/audio.jpg")
                                              as ImageProvider
                                          : NetworkImage(
                                              controller.recentAlbums[index]
                                                  ["cover_image"]),
                                      fit: BoxFit.cover)),
                            ),
                            subtitle: Text(
                              controller.recentAlbums[index]["name"],
                              style: const TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.w400,
                                  fontSize: 12),
                            ),
                            title: Text(
                              controller.recentAlbums[index]["artist"]
                                  ["artist_name"],
                              style: const TextStyle(
                                color: Color(0xff403F3F),
                                fontSize: 16,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          );
                        },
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
          ),
        ),
      );
    });
  }
}
