import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ChartList extends StatelessWidget {
  const ChartList({super.key});

  @override
  Widget build(BuildContext context) {
    List quickPicks = [
      {
        "image": "images/tprince.png",
        "title": "Take me home ft Bella Keys...",
        "artist": "TPrince"
      },
      {
        "image": "images/tprince.png",
        "title": "Take me home",
        "artist": "TPrince"
      },
      {
        "image": "images/tprince.png",
        "title": "Take me home",
        "artist": "TPrince"
      },
      {
        "image": "images/tprince.png",
        "title": "Take me home",
        "artist": "TPrince"
      },
      {
        "image": "images/tprince.png",
        "title": "Take me home",
        "artist": "TPrince"
      },
      {
        "image": "images/tprince.png",
        "title": "Take me home",
        "artist": "TPrince"
      },
    ];

    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: SafeArea(
            child: Column(
          children: [
            Container(
              width: double.infinity,
              decoration: const BoxDecoration(
                  image: DecorationImage(
                      image: AssetImage("images/top_back.png"),
                      fit: BoxFit.cover)),
              child: Stack(
                children: [
                  Container(
                    height: 164,
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                        color: const Color(0xff4F0DA3).withOpacity(0)),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: () {
                                Navigator.pop(context);
                              },
                              child: const Icon(
                                Icons.arrow_back,
                                color: Colors.white,
                              ),
                            ),
                            Image.asset(
                              "images/logo.png",
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Positioned(
                    right: 0,
                    bottom: 0,
                    child: Padding(
                      padding: const EdgeInsets.all(20.0),
                      child: SvgPicture.asset("images/download.svg"),
                    ),
                  )
                ],
              ),
            ),
            const SizedBox(
              height: 20,
            ),
            const Expanded(
                child: Center(
              child: Text("No track available"),
            )
                // SingleChildScrollView(
                //   child: Padding(
                //     padding: const EdgeInsets.symmetric(horizontal: 20),
                //     child: ListView.separated(
                //       primary: false,
                //       shrinkWrap: true,
                //       itemCount: _quickPicks.length,
                //       separatorBuilder: (context, index) {
                //         return const Divider(
                //           color: Color(0xffD0D5DD),
                //         );
                //       },
                //       itemBuilder: (context, index) {
                //         return ListTile(
                //           contentPadding: EdgeInsets.zero,
                //           leading: Container(
                //             height: 75,
                //             width: 75,
                //             decoration: BoxDecoration(
                //               borderRadius: BorderRadius.circular(5),
                //               image: DecorationImage(
                //                 image: AssetImage(
                //                   _quickPicks[index]["image"]
                //                 ),
                //                 fit: BoxFit.cover
                //               )
                //             ),
                //           ),
                //           title: Text(
                //             _quickPicks[index]["title"],
                //             style: const TextStyle(
                //               color: Colors.black,
                //               fontWeight: FontWeight.bold,
                //               fontSize: 16
                //             ),
                //           ),
                //           subtitle: Text(
                //             _quickPicks[index]["artist"],
                //             style: const TextStyle(
                //               color: Color(0xff403F3F),
                //               fontSize: 12
                //             ),
                //           ),
                //           trailing: const Icon(
                //             Icons.more_vert
                //           ),
                //         );
                //       },
                //     )
                //   ),
                // ),
                ),
            const SizedBox(
              height: 20,
            ),
            Image.asset("images/AD.png"),
            const SizedBox(
              height: 10,
            ),
          ],
        )),
      ),
    );
  }
}
