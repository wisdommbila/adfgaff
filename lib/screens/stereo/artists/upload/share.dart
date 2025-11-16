import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:loading_overlay/loading_overlay.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:share_plus/share_plus.dart';

class ShareScreen extends StatelessWidget {
  var details;

  ShareScreen({super.key, required this.details});

  @override
  Widget build(BuildContext context) {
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
              "Share",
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
                const SizedBox(
                  height: 20,
                ),
                Image.network(details["cover_image"]),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  details["title"],
                  style: const TextStyle(fontSize: 20),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  details["artist"]["artist_name"],
                  style: const TextStyle(fontSize: 16),
                ),
                const SizedBox(
                  height: 30,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            Share.share(
                                'Check out this track ${details["audio_file"]}',
                                subject: 'Hey!!!');
                          },
                          child: SvgPicture.asset("images/share.svg"),
                        ),
                        const Text(
                          "Share",
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        InkWell(
                          onTap: () {
                            controller.downloadSond(details["id"]);
                          },
                          child: SvgPicture.asset("images/downloaf.svg"),
                        ),
                        const Text(
                          "Download",
                          style: TextStyle(fontSize: 12),
                        ),
                      ],
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
