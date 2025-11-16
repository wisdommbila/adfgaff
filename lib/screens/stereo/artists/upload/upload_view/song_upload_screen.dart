import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';
import 'package:twogeda/screens/stereo/artists/upload/upload_view/enter_details.dart';

class SongUploadScreen extends StatelessWidget {
  const SongUploadScreen({super.key});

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
                      "Select music file",
                      style:
                          TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    const Text(
                      "Choose a music file you want to upload. Supported file types include MP3, WAV, and M4A. ",
                      style:
                          TextStyle(fontWeight: FontWeight.w300, fontSize: 14),
                    ),
                    const SizedBox(
                      height: 30,
                    ),
                    Stack(
                      children: [
                        Container(
                            height: 174,
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 10),
                            decoration: BoxDecoration(
                                color: const Color(0xffF5F5F5),
                                borderRadius: BorderRadius.circular(10),
                                border:
                                    Border.all(color: const Color(0xffD0D5DD))),
                            child: (controller.audioFile == null)
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      FloatingActionButton(
                                        onPressed: () {
                                          controller.getAudioFile();
                                        },
                                        elevation: 0,
                                        backgroundColor:
                                            const Color(0xffFF8A15),
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(200)),
                                        child: const Icon(
                                          Icons.add,
                                          color: Colors.white,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 15,
                                      ),
                                      const Text(
                                        "Tap here to select a file",
                                        style: TextStyle(
                                            fontWeight: FontWeight.w300,
                                            fontSize: 16),
                                      ),
                                    ],
                                  )
                                : Padding(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 20),
                                    child: Center(
                                      child: Text(
                                        controller.audioFile!.path
                                            .split("/")
                                            .last,
                                        style: const TextStyle(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14),
                                      ),
                                    ),
                                  )),
                        (controller.audioFile != null)
                            ? Positioned(
                                right: 0,
                                child: IconButton(
                                    onPressed: () {
                                      controller.getAudioFile();
                                    },
                                    icon: const Icon(
                                      Icons.undo_rounded,
                                      color: Colors.green,
                                    )),
                              )
                            : const SizedBox()
                      ],
                    ),
                    const SizedBox(
                      height: 50,
                    ),
                    Center(
                      child: InkWell(
                        onTap: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (context) => SingleEnterDetails()));
                        },
                        child: SvgPicture.asset("images/next.svg"),
                      ),
                    ),
                  ],
                )),
              ),
              Expanded(flex: 2, child: Image.asset("images/AD.png"))
            ],
          ),
        ),
      );
    });
  }
}
