import 'package:flutter/material.dart';

class All extends StatelessWidget {
  const All({super.key});

  @override
  Widget build(BuildContext context) {
    List topAlbums = [
      {
        "image": "images/burna.png",
        "title": "When we all fall asleep",
        "artist": "Billie Eilish"
      },
      {
        "image": "images/burna.png",
        "title": "Take me home",
        "artist": "Billie Eilish"
      },
      {
        "image": "images/burna.png",
        "title": "Take me home",
        "artist": "Billie Eilish"
      },
      {
        "image": "images/burna.png",
        "title": "Take me home",
        "artist": "Billie Eilish"
      },
      {
        "image": "images/burna.png",
        "title": "Take me home",
        "artist": "Billie Eilish"
      },
      {
        "image": "images/burna.png",
        "title": "Take me home",
        "artist": "Billie Eilish"
      },
    ];

    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: SafeArea(
            child: Column(
          children: [
            SingleChildScrollView(
              child: ListView.separated(
                primary: false,
                shrinkWrap: true,
                itemCount: topAlbums.length,
                separatorBuilder: (context, index) {
                  return const Divider(
                    color: Color(0xffD0D5DD),
                  );
                },
                itemBuilder: (context, index) {
                  return ListTile(
                    contentPadding: EdgeInsets.zero,
                    leading: Container(
                      height: 75,
                      width: 75,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(5),
                          image: DecorationImage(
                              image: AssetImage(topAlbums[index]["image"]),
                              fit: BoxFit.cover)),
                    ),
                    subtitle: Text(
                      topAlbums[index]["title"],
                      style: const TextStyle(
                          color: Colors.black,
                          fontWeight: FontWeight.w400,
                          fontSize: 12),
                    ),
                    title: Text(
                      topAlbums[index]["artist"],
                      style: const TextStyle(
                        color: Color(0xff403F3F),
                        fontSize: 16,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    trailing: const Icon(Icons.more_vert),
                  );
                },
              ),
            ),
          ],
        )),
      ),
    );
  }
}
