import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/widgets/bottom_sheet/options_bottom.dart';

class TopTracks extends StatelessWidget {
  const TopTracks({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StereoStateController>(builder: (controller) {
      return Scaffold(
        body: SizedBox(
          height: double.infinity,
          width: double.infinity,
          child: SafeArea(
              child: Column(
            children: [
              Expanded(
                child: SingleChildScrollView(
                  child: ListView.separated(
                    primary: false,
                    shrinkWrap: true,
                    itemCount: controller.trendingSongs.length,
                    separatorBuilder: (context, index) {
                      return const Divider(
                        color: Color(0xffD0D5DD),
                      );
                    },
                    itemBuilder: (context, index) {
                      return ListTile(
                        onTap: () {
                          controller.triggerPlay(
                              controller.trendingSongs[index]["id"],
                              context,
                              index,
                              "Top tracks",
                              controller.trendingSongs);
                        },
                        contentPadding: EdgeInsets.zero,
                        leading: Container(
                          height: 75,
                          width: 75,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(5),
                              image: DecorationImage(
                                  image: (controller.trendingSongs[index]
                                              ["cover_image"] ==
                                          null)
                                      ? const AssetImage("images/audio.jpg")
                                          as ImageProvider
                                      : NetworkImage(controller
                                          .trendingSongs[index]["cover_image"]),
                                  fit: BoxFit.cover)),
                        ),
                        title: Text(
                          controller.trendingSongs[index]["title"],
                          style: const TextStyle(
                              color: Colors.black,
                              fontWeight: FontWeight.bold,
                              fontSize: 16),
                        ),
                        subtitle: Text(
                          controller.trendingSongs[index]["artist"]
                              ["artist_name"],
                          style: const TextStyle(
                              color: Color(0xff403F3F), fontSize: 12),
                        ),
                        trailing: InkWell(
                          onTap: () {
                            OptionBottomSheet()
                                .show(controller.trendingSongs[index]);
                          },
                          child: const Icon(Icons.more_vert),
                        ),
                      );
                    },
                  ),
                ),
              ),
              const SizedBox(
                height: 20,
              ),
            ],
          )),
        ),
      );
    });
  }
}
