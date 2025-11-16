import 'package:flutter/material.dart';

class ChartsView extends StatelessWidget {
  const ChartsView({super.key});

  @override
  Widget build(BuildContext context) {
    List charts = [
      {
        "image": "images/new_releases.png",
        "title": "Top 100 new release",
        "songs": 100
      },
      {
        "image": "images/month_songs.png",
        "title": "Top 100 songs of the month",
        "songs": 100
      },
      {
        "image": "images/new_releases.png",
        "title": "Top 100 new release",
        "songs": 100
      },
      {
        "image": "images/month_songs.png",
        "title": "Top 100 songs of the month",
        "songs": 100
      },
      {
        "image": "images/new_releases.png",
        "title": "Top 100 new release",
        "songs": 100
      },
      {
        "image": "images/month_songs.png",
        "title": "Top 100 songs of the month",
        "songs": 100
      },
    ];

    return const Expanded(
        child: Center(
      child: Text("No track available"),
    ));
    // GridView.builder(
    //   gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
    //     crossAxisCount: 2,
    //     crossAxisSpacing: 10,
    //     mainAxisExtent: 190,
    //     mainAxisSpacing: 20
    //   ),
    //   itemCount: _charts.length,
    //   itemBuilder: (context, index) {
    //     return InkWell(
    //       onTap: () {
    //         Navigator.of(context).push(
    //           MaterialPageRoute(
    //             builder: (context) => ChartList()
    //           )
    //         );
    //       },
    //       child: Column(
    //         crossAxisAlignment: CrossAxisAlignment.start,
    //         children: [
    //           Container(
    //             height: 148,
    //             width: 168,
    //             decoration: BoxDecoration(
    //               image: DecorationImage(
    //                 image: AssetImage(
    //                   _charts[index]["image"]
    //                 ),
    //                 fit: BoxFit.cover
    //               )
    //             ),
    //           ),
    //           const SizedBox(height: 5,),
    //           Text(
    //             _charts[index]["title"],
    //             maxLines: 1,
    //             overflow: TextOverflow.ellipsis,
    //             style: const TextStyle(
    //               color: Colors.black,
    //               fontSize: 14,
    //               fontWeight: FontWeight.bold
    //             ),
    //           ),
    //           Text(
    //             "${_charts[index]["songs"]} songs",
    //             style: const TextStyle(
    //               color: Color(0xff403F3F),
    //               fontSize: 12,
    //             ),
    //           ),
    //         ],
    //       ),
    //     );
    //   },
    // );
  }
}
