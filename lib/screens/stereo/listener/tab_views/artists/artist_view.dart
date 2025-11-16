import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/listener/tab_views/artists/artist_profile.dart';

class ArtistView extends StatelessWidget {
  ArtistView({super.key});

  final StereoStateController _stereoStateController =
      Get.find<StereoStateController>();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return Column(
        children: [
          TextFormField(
            decoration: InputDecoration(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20),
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
                hintText: "Find artists",
                hintStyle:
                    const TextStyle(color: Color(0xff403F3F), fontSize: 14)),
            onChanged: (value) {
              controller.filterArtistList(value);
            },
          ),
          const SizedBox(
            height: 10,
          ),
          Expanded(
            child: ListView.separated(
              itemCount: controller.filteredArtistList.length,
              separatorBuilder: (context, index) {
                return const Divider(
                  color: Color(0xffD0D5DD),
                );
              },
              itemBuilder: (context, index) {
                return ListTile(
                  onTap: () {
                    Navigator.of(context).push(MaterialPageRoute(
                        builder: (context) => ArtistProfile(
                            profile: controller.filteredArtistList[index])));
                  },
                  contentPadding: EdgeInsets.zero,
                  leading: CircleAvatar(
                    radius: 17.5,
                    backgroundImage: controller.filteredArtistList[index]
                                ["profile"]["profile_picture"] ==
                            null
                        ? const AssetImage("images/man.png") as ImageProvider
                        : NetworkImage(controller.filteredArtistList[index]
                            ["profile"]["profile_picture"]),
                  ),
                  title: Text(
                    controller.filteredArtistList[index]["artist_name"] ?? "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                        color: Colors.black,
                        fontSize: 14,
                        fontWeight: FontWeight.w400),
                  ),
                  trailing: InkWell(
                      onTap: () {
                        controller.toggleStickArtist(index);
                      },
                      child: (controller.stickArtists[index])
                          ? SvgPicture.asset("images/unstick.svg")
                          : SvgPicture.asset("images/stick.svg")),
                );
              },
            ),
          ),
        ],
      );
    });
  }
}
