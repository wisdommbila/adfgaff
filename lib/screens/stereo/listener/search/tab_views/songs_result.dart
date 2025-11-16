import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';

import '../../../../../widgets/bottom_sheet/options_bottom.dart';

class SongsResult extends StatelessWidget {
  const SongsResult({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return ListView.separated(
        itemCount: controller.filteredSongList.length,
        separatorBuilder: (context, index) {
          return const Divider(
            color: Color(0xffD0D5DD),
          );
        },
        itemBuilder: (context, index) {
          return ListTile(
            onTap: () {
              controller.triggerPlay(controller.filteredSongList[index]["id"],
                  context, index, "Quick picks", controller.filteredSongList);
            },
            contentPadding: EdgeInsets.zero,
            leading: Container(
              height: 75,
              width: 75,
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(5),
                  image: DecorationImage(
                      image: (controller.filteredSongList[index]
                                  ["cover_image"] ==
                              null)
                          ? const AssetImage("images/avatar.png")
                              as ImageProvider
                          : NetworkImage(controller.filteredSongList[index]
                              ["cover_image"]),
                      fit: BoxFit.cover)),
            ),
            title: Text(
              controller.filteredSongList[index]["title"],
              style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 16),
            ),
            subtitle: Text(
              controller.filteredSongList[index]["artist"]["artist_name"],
              style: const TextStyle(color: Color(0xff403F3F), fontSize: 12),
            ),
            trailing: IconButton(
              onPressed: () {
                OptionBottomSheet().show(controller.songList[index]);
              },
              icon: const Icon(Icons.more_vert),
            ),
          );
        },
      );
    });
  }
}
