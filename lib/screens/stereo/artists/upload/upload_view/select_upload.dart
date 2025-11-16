import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/artists/upload/upload_view/enter_details_album.dart';
import 'package:twogeda/screens/stereo/artists/upload/upload_view/song_upload_screen.dart';

class SelectUploadScreen extends StatelessWidget {
  const SelectUploadScreen({super.key});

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
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    const Text(
                      "Select a mode",
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Text(
                      "Choose between uploading a single or an entire album, and let your creativity flow.",
                      style:
                          TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Column(
                        children: List.generate(
                      controller.uploadTypes.length,
                      (index) => Container(
                        width: double.infinity,
                        margin: const EdgeInsets.only(bottom: 20),
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                            color: const Color(0xffF5F5F5),
                            borderRadius: BorderRadius.circular(10)),
                        child: Center(
                          child: ListTile(
                            leading: SvgPicture.asset("images/single.svg"),
                            title: Text(
                              controller.uploadTypes[index],
                              style: const TextStyle(
                                  fontWeight: FontWeight.w400, fontSize: 16),
                            ),
                            trailing: Radio(
                                value: controller.uploadTypes[index],
                                groupValue: controller.selectedType,
                                onChanged: (value) {
                                  controller.updateSelectedUploadType(value);
                                }),
                          ),
                        ),
                      ),
                    )),
                    const SizedBox(
                      height: 50,
                    ),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) =>
                                  (controller.selectedType == "Single")
                                      ? const SongUploadScreen()
                                      : AlbumEnterDetails()));
                        },
                        child: SvgPicture.asset("images/next.svg"),
                      ),
                    )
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
