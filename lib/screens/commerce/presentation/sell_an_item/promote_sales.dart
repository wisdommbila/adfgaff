import 'package:flutter/material.dart';
import 'package:flutter_staggered_grid_view/flutter_staggered_grid_view.dart';

import '../../../../constants/app_constants.dart';

class PromoteSales extends StatefulWidget {
  const PromoteSales({super.key});

  @override
  State<PromoteSales> createState() => _PromoteSalesState();
}

class _PromoteSalesState extends State<PromoteSales> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Promote Sale",
          style: TextStyle(color: mypurple),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 1.0,
        actions: [
          IconButton(
            icon: Image.asset(lightlightenIcon),
            onPressed: () {},
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: ListView(
          children: [
            StaggeredGrid.count(
              crossAxisCount: 4,
              axisDirection: AxisDirection.down,
              mainAxisSpacing: 5,
              crossAxisSpacing: 10,
              children: [
                const StaggeredGridTile.count(
                    crossAxisCellCount: 4,
                    mainAxisCellCount: 1,
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Sell faster when you promote your team",
                          style: TextStyle(
                              fontSize: 15, fontWeight: FontWeight.bold),
                        ),
                        Text("We've got amazing plans for you"),
                      ],
                    )),
                ...List.generate(6, (index) {
                  return StaggeredGridTile.count(
                      crossAxisCellCount: 2,
                      mainAxisCellCount: 2,
                      child: Center(
                        child: Container(
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(
                                color: Colors.black,
                              )),
                          child: const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    Text("Flash sale"),
                                  ],
                                ),
                                Text("1 Day"),
                                SizedBox(
                                  height: 4,
                                ),
                                Text("1000"),
                                SizedBox(
                                  height: 4,
                                ),
                                Text("Instant Exposure"),
                                Text("Perfect for flash sales and "),
                                Text("grabing attention"),
                              ],
                            ),
                          ),
                        ),
                      ));
                }),
              ],
            ),
            const SizedBox(
              height: 20,
            ),
            StaggeredGridTile.count(
                crossAxisCellCount: 4,
                mainAxisCellCount: 1,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                            shape: const RoundedRectangleBorder(
                                borderRadius:
                                    BorderRadius.all(Radius.circular(4))),
                            textStyle: const TextStyle(color: Colors.white)),
                        child: const Text('Continue',
                            style: TextStyle(color: Colors.white)),
                      ),
                    ),
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
