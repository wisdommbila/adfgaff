import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/artists/artist_profile.dart';

import '../../../../../controller/stereo_state_controller.dart';

class ArtistLibraryView extends StatelessWidget {
  const ArtistLibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 20,
            mainAxisExtent: 140),
        itemCount: controller.artists.length,
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              Navigator.of(context).push(MaterialPageRoute(
                  builder: (context) => ArtistProfile(
                        profile: controller.artists[index],
                      )));
            },
            child: Column(
              children: [
                CircleAvatar(
                    radius: 50,
                    backgroundImage: (controller.artists[index]
                                ["brand_image"] ==
                            null)
                        ? const AssetImage("images/avatar.png") as ImageProvider
                        : NetworkImage(
                            controller.artists[index]["brand_image"])),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  controller.artists[index]["artist_name"],
                  style: const TextStyle(color: Colors.black, fontSize: 16),
                ),
              ],
            ),
          );
        },
      );
    });
  }
}
