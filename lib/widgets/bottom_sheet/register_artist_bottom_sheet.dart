import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:twogeda/controller/stereo_state_controller.dart';

class RegisterArtistBottomSheet {
  show(context) {
    Get.bottomSheet(GetBuilder<StereoStateController>(builder: (controller) {
      return Container(
          width: double.infinity,
          padding: const EdgeInsets.all(15),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(10),
              topRight: Radius.circular(10),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(
                height: 10,
              ),
              const Text(
                "Hello,",
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(
                height: 5,
              ),
              const Text(
                "Let’s get you registered.",
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 16,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              TextFormField(
                decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffC4C4C4).withOpacity(0.05),
                    contentPadding: const EdgeInsets.symmetric(horizontal: 20),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: const Color(0xff282828).withOpacity(0.15)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xffD0D5DD)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    hintText: "Artist name",
                    hintStyle: TextStyle(
                        color: Colors.black.withOpacity(0.8), fontSize: 12)),
                onChanged: (value) {
                  controller.updateArtistName(value);
                },
              ),
              const SizedBox(
                height: 15,
              ),
              TextFormField(
                maxLines: 10,
                minLines: 5,
                decoration: InputDecoration(
                    filled: true,
                    fillColor: const Color(0xffC4C4C4).withOpacity(0.05),
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 10),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          color: const Color(0xff282828).withOpacity(0.15)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: Color(0xffD0D5DD)),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    hintText: "Description",
                    hintStyle: TextStyle(
                        color: Colors.black.withOpacity(0.8), fontSize: 12)),
                onChanged: (value) {
                  controller.updateArtistDescription(value);
                },
              ),
              const SizedBox(
                height: 30,
              ),
              Center(
                  child: controller.isLoading
                      ? const CircularProgressIndicator()
                      : InkWell(
                          onTap: () {
                            controller.registerArtist();
                          },
                          child: SvgPicture.asset("images/signup_button.svg"))),
              const SizedBox(
                height: 10,
              ),
            ],
          ));
    }), isScrollControlled: true);
  }
}
