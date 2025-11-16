import 'package:flutter/material.dart';

class ArtistProfile extends StatelessWidget {
  Map<String, dynamic> profile;

  ArtistProfile({super.key, required this.profile});

  @override
  Widget build(BuildContext context) {
    List songs = [
      {
        "image": "images/billie2.png",
        "title": "Damn!",
      },
      {
        "image": "images/billie2.png",
        "title": "Damn",
      },
      {
        "image": "images/billie2.png",
        "title": "Damn",
      },
      {
        "image": "images/billie2.png",
        "title": "Damn",
      },
      {
        "image": "images/billie2.png",
        "title": "Damn",
      },
      {
        "image": "images/billie2.png",
        "title": "Damn",
      },
    ];

    List specialPicks = [
      {
        "image": "images/hit.png",
        "title": "90's hit",
      },
      {
        "image": "images/lop.png",
        "title": "Life of the party",
      },
      {
        "image": "images/burna.png",
        "title": "Afrojams",
      },
    ];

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
          "Profile",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          Image.asset(
            "assets/2geda-purple.png",
            height: 45,
            width: 45,
          ),
          const SizedBox(
            width: 20,
          )
        ],
      ),
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: Column(
          children: [
            Expanded(
              flex: 9,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    const SizedBox(
                      height: 20,
                    ),
                    Container(
                      height: 257,
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      decoration: BoxDecoration(
                          gradient: LinearGradient(
                              colors: [
                            const Color(0xff4F0DA3).withOpacity(0),
                            const Color(0xff4F0DA3).withOpacity(0.20)
                          ],
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter)),
                      child: Row(
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  profile["artist_name"] ?? "Nil",
                                  style: const TextStyle(
                                      fontWeight: FontWeight.bold,
                                      fontSize: 20),
                                ),
                                Text(
                                  profile["profile"]["bio"] ?? "Nil",
                                  style: const TextStyle(
                                      color: Color(0xff403F3F), fontSize: 12),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(
                            width: 20,
                          ),
                          Container(
                            height: 208,
                            width: 168,
                            decoration: BoxDecoration(
                                color: Colors.red,
                                borderRadius: BorderRadius.circular(10),
                                image: DecorationImage(
                                    image: profile["profile"]
                                                ["profile_picture"] ==
                                            null
                                        ? const AssetImage(
                                            "images/man_big.png",
                                          ) as ImageProvider
                                        : NetworkImage(
                                            profile["profile_picture"],
                                          ),
                                    fit: BoxFit.cover)),
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              const Text(
                                "Top songs",
                                style: TextStyle(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 16,
                                    color: Colors.black),
                              ),
                              InkWell(
                                onTap: () {
                                  // Navigator.of(context).push(
                                  //   MaterialPageRoute(
                                  //     builder: (context) => TopAlbum()
                                  //   )
                                  // );
                                },
                                child: const Row(
                                  children: [
                                    Text(
                                      "View all songs",
                                      style: TextStyle(
                                          fontWeight: FontWeight.w400,
                                          color: Color(0xff4F0DA3),
                                          fontSize: 12),
                                    ),
                                    Icon(
                                      Icons.arrow_forward_ios,
                                      color: Color(0xff4F0DA3),
                                      size: 12,
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          const SizedBox(
                            height: 10,
                          ),
                          ListView.separated(
                            primary: false,
                            shrinkWrap: true,
                            itemCount: songs.length,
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
                                          image: AssetImage(
                                              songs[index]["image"]),
                                          fit: BoxFit.cover)),
                                ),
                                title: Text(
                                  songs[index]["title"],
                                  style: const TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.bold,
                                      fontSize: 16),
                                ),
                                trailing: const Icon(Icons.more_vert),
                              );
                            },
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          // SPECIAL PICKS
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Albums",
                                  style: TextStyle(
                                      fontWeight: FontWeight.w500,
                                      fontSize: 16,
                                      color: Colors.black),
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    children: specialPicks
                                        .map((pick) => Container(
                                              margin: const EdgeInsets.only(
                                                  right: 15),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    height: 99,
                                                    width: 111,
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(5),
                                                        image: DecorationImage(
                                                            image: AssetImage(
                                                                pick["image"]),
                                                            fit: BoxFit.cover)),
                                                  ),
                                                  const SizedBox(
                                                    height: 5,
                                                  ),
                                                  Text(
                                                    pick["title"],
                                                    style: const TextStyle(
                                                        fontWeight:
                                                            FontWeight.w500,
                                                        fontSize: 10,
                                                        color: Colors.black),
                                                  )
                                                ],
                                              ),
                                            ))
                                        .toList(),
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Expanded(
              flex: 1,
              child: Image.asset("images/AD.png"),
            ),
          ],
        ),
      ),
    );
  }
}
