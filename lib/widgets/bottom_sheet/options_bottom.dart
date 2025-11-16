import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/library/tab-views/playlist/add-song-to-playlist.dart';
import 'package:share_plus/share_plus.dart';

class OptionBottomSheet {
  show(data) {
    Get.bottomSheet(GetBuilder<StereoStateController>(builder: (controller) {
      return Container(
        width: double.infinity,
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: (data["cover_image"] == null)
                  ? Image.asset("images/audio.jpg")
                  : Image.network(
                      data["cover_image"],
                      height: 35,
                      width: 35,
                    ),
              title: Text(
                data["title"],
                style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 16),
              ),
              subtitle: Text(
                data["artist"]["artist_name"],
                style: const TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Color(0xff403F3F),
                    fontSize: 12),
              ),
            ),
            ListTile(
              onTap: () {
                Get.to(() => AddSongToPlaylist(id: data["id"]));
              },
              leading: const Icon(Icons.add_box_outlined),
              title: const Text(
                "Add to playlist",
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 16),
              ),
            ),
            ListTile(
              onTap: () {
                controller.likeSong(data["id"]);
              },
              leading: const Icon(Icons.favorite_border),
              title: const Text(
                "Like",
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 16),
              ),
            ),
            ListTile(
              onTap: () {
                controller.downloadSond(data["id"]);
              },
              leading: const Icon(Icons.download_outlined),
              title: const Text(
                "Download",
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 16),
              ),
            ),
            ListTile(
              onTap: () {
                Share.share(
                    'Check out this track https://api.2geda.net${data["audio_file"]}',
                    subject: 'Hey!!!');
              },
              leading: const Icon(Icons.share_outlined),
              title: const Text(
                "Share",
                style: TextStyle(
                    fontWeight: FontWeight.w400,
                    color: Colors.black,
                    fontSize: 16),
              ),
            ),
          ],
        ),
      );
    }), isScrollControlled: true);
  }
}
