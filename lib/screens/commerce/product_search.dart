import 'package:flutter/material.dart';
import 'package:iconsax/iconsax.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:rich_readmore/rich_readmore.dart';

import '../../utils/mytext.dart';

class ProductSearchPage extends StatefulWidget {
  const ProductSearchPage({super.key});

  @override
  State<ProductSearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<ProductSearchPage> {
  final _searchController = TextEditingController();
  List<String> recentSearches = []; // List to store recent searches

  void addToRecentSearches(String query) {
    setState(() {
      recentSearches.add(query);
    });
  }

  // Function to clear all recent searches
  void clearRecentSearches() {
    setState(() {
      recentSearches.clear();
    });
  }

  int _selectedIndex = 0;

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
    _searchController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        leading: IconButton(
            onPressed: () {
              Navigator.pop(context);
            },
            icon: const Icon(Icons.arrow_back_ios_new)),
        title: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 8.0),
            decoration: BoxDecoration(
              color: const Color(0xfff5f5f5),
              border: Border.all(color: Colors.grey),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Icon(Icons.search, color: Colors.grey),
                const SizedBox(width: 10),
                Expanded(
                  child: TextField(
                    readOnly: false,
                    controller: _searchController,
                    decoration: InputDecoration(
                      hintText: 'Search here...',
                      border: InputBorder.none,
                      suffixIcon: IconButton(
                        icon: const Icon(Icons.send, color: mypurple),
                        onPressed: () {
                          // Clear the search query
                          if (_searchController.text.isNotEmpty) {
                            addToRecentSearches(_searchController.text);
                          }
                        },
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 15),
          child: SizedBox(
            height: size.height,
            child: Column(
              children: [
                const SizedBox(
                  height: 15,
                ),
                SizedBox(
                  height: 30,
                  child: ListView.builder(
                      scrollDirection: Axis.horizontal,
                      itemCount: searchTab.length,
                      itemBuilder: (_, index) => GestureDetector(
                            onTap: () {
                              setState(() {
                                _selectedIndex = index;
                              });
                            },
                            child: selectedCategory(
                                searchTab[index],
                                _selectedIndex == index
                                    ? mypurple
                                    : Colors.white),
                          )),
                ),
                const SizedBox(
                  height: 15,
                ),
                Expanded(
                    child: _selectedIndex == 0
                        ? ListView.builder(
                            //physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (_, index) => Padding(
                                  padding: const EdgeInsets.only(bottom: 10),
                                  child: postCard(context),
                                ))
                        : _selectedIndex == 1
                            ? ListView.builder(itemBuilder: (_, index) {
                                return peopleContainer(context);
                              })
                            : GridView.builder(
                                gridDelegate:
                                    const SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2, mainAxisSpacing: 5),
                                itemBuilder: (_, index) => Container(
                                      color: Colors.green,
                                    )))
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//people container
Widget peopleContainer(BuildContext context) {
  final size = MediaQuery.of(context).size;
  return SizedBox(
    width: size.width,
    height: 90,
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const CircleAvatar(
              backgroundImage: AssetImage(banner3),
              maxRadius: 30,
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  myText('Salem Lawal', Colors.black, 15, FontWeight.w600,
                      TextAlign.start),
                  myText('Product engineer', Colors.black, 14, FontWeight.w300,
                      TextAlign.start),
                  myText('Lagos, Nigeria', Colors.black, 15, FontWeight.w200,
                      TextAlign.start),
                ],
              ),
            )
          ],
        ),
        Container(
          width: 90,
          height: 35,
          padding: const EdgeInsets.only(top: 3, left: 5, right: 5, bottom: 3),
          decoration: BoxDecoration(
              color: mypurple, borderRadius: BorderRadius.circular(23)),
          child: Center(
            child: myText(
                'Stick', Colors.white, 15, FontWeight.w600, TextAlign.start),
          ),
        ),
      ],
    ),
  );
}

//post card
Widget postCard(BuildContext context) => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const CircleAvatar(),
                const SizedBox(
                  width: 10,
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    myText('Salem lawal', mypurple, 15, FontWeight.w400,
                        TextAlign.start),
                    myText('Product designer', Colors.grey, 13, FontWeight.w200,
                        TextAlign.start),
                  ],
                )
              ],
            ),
            myText('30 Minutes ago', const Color.fromARGB(159, 0, 0, 0), 13,
                FontWeight.w200, TextAlign.start),
          ],
        ),
        const SizedBox(
          height: 15,
        ),
        RichReadMoreText.fromString(
          text: postText,
          textStyle: const TextStyle(color: Colors.black),
          settings: LengthModeSettings(
            trimLength: 170,
            trimCollapsedText: 'Read more',
            trimExpandedText: ' show less ',
            onPressReadMore: () {
              /// specific method to be called on press to show more
            },
            onPressReadLess: () {
              /// specific method to be called on press to show less
            },
            lessStyle: const TextStyle(color: Colors.grey),
            moreStyle: const TextStyle(color: Colors.grey),
          ),
        ),
        const SizedBox(
          height: 5,
        ),
        Image.asset(
          banner3,
          height: 150,
          width: MediaQuery.of(context).size.width,
          fit: BoxFit.cover,
        ),
        const SizedBox(
          height: 15,
        ),
        Row(
          children: [
            Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                    color: mypurple, borderRadius: BorderRadius.circular(15)),
                child: const Icon(
                  Icons.thumb_up,
                  color: Colors.white,
                  size: 15,
                )),
            const Text('🤗😂 Ademole kola and 3.2k others')
          ],
        ),
        const SizedBox(
          height: 10,
        ),
        const Row(
          children: [
            //like
            Row(
              children: [
                Icon(
                  Icons.thumb_up_alt_outlined,
                  color: Colors.black,
                  size: 20,
                ),
                Text('3.2K')
              ],
            ),
            SizedBox(
              width: 10,
            ),
            //commet
            Row(
              children: [
                Icon(
                  Iconsax.like,
                  color: Colors.black,
                  size: 20,
                ),
                Text('115')
              ],
            ),
            SizedBox(
              width: 10,
            ),
            //share
            Row(
              children: [
                Icon(
                  Icons.share,
                  color: Colors.black,
                  size: 20,
                ),
                Text('1.3K')
              ],
            ),
          ],
        )
      ],
    );

//searc Tab
Widget selectedCategory(String name, Color color) => Container(
      width: 90,
      padding: const EdgeInsets.only(top: 3, left: 5, right: 5, bottom: 3),
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(23)),
      child: Center(
        child: myText(name, color == mypurple ? Colors.white : Colors.black, 14,
            FontWeight.w300, TextAlign.center),
      ),
    );
