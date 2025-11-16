import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:twogeda/data/education_data.dart';
import 'package:twogeda/widgets/education/exam_grid_card.dart';
import 'package:twogeda/widgets/education/exam_tile.dart';

import '../../widgets/SideBar/bloc_navigation/navigation_bloc.dart';

class EducationScreen extends StatefulWidget {
  const EducationScreen({super.key});

  @override
  State<EducationScreen> createState() => _EducationScreenState();
}

class _EducationScreenState extends State<EducationScreen> {
  final popularExaminations = popularExams;
  final otherExams = otherExaminations;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: GestureDetector(
          onTap: () {
            final navigationBloc = BlocProvider.of<NavigationBloc>(context);
            navigationBloc
                .add(NavigationEvents.HomePageClickedEvent);
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/2geda-purple.png'),
          ),
        ),
        title: const Text(
          "Education",
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 12.0,
        surfaceTintColor: Colors.white,
        backgroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              const AdvertsCouresol(),
              const Row(
                children: [
                  Text(
                    "Popular Examinations",
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              ...popularExaminations.map(
                (exam) => ExaminationTile(
                  examinaation: exam,
                ),
              ),
              const Row(
                children: [
                  Text(
                    "Other Examinations",
                    style: TextStyle(
                      fontSize: 18.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              SizedBox(
                height: 360,
                child: GridView.count(
                  crossAxisCount: 2,
                  crossAxisSpacing: 16.0,
                  mainAxisSpacing: 16.0,
                  children: otherExams
                      .map(
                        (exam) => ExaminationGridCard(
                          examinaation: exam,
                        ),
                      )
                      .toList(),
                ),
              ),
              // const Row(
              //   children: [
              //     Text(
              //       "Resources",
              //       style: TextStyle(
              //         fontSize: 18.0,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ],
              // ),
              // ...List.generate(
              //   4,
              //   (index) => ResourceTile(),
              // ),
              // const Row(
              //   children: [
              //     Text(
              //       "Latest News",
              //       style: TextStyle(
              //         fontSize: 18.0,
              //         fontWeight: FontWeight.bold,
              //       ),
              //     ),
              //   ],
              // ),
              // ...List.generate(
              //   4,
              //   (index) => const ResourceTile(),
              // ),
            ],
          ),
        ),
      ),
    );
  }
}

class AdvertsCouresol extends StatefulWidget {
  const AdvertsCouresol({super.key});

  @override
  State<AdvertsCouresol> createState() => _AdvertsCouresolState();
}

class _AdvertsCouresolState extends State<AdvertsCouresol> {
  final PageController _pageController = PageController(initialPage: 0);
  int _currentIndex = 0;

  final List<Widget> ads = [
    const AdvertCard(
      backgroundImage: AssetImage("assets/adverts/ad1.png"),
    ),
    AdvertCard(
      backgroundImage: const AssetImage("assets/images/post_ad_bg.jpeg"),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Container(
            height: double.maxFinite,
            width: double.maxFinite,
            color: Colors.black.withOpacity(0.4),
          ),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Text(
                "Avertise \n your school!".toUpperCase(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 30,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                "with us",
                style: TextStyle(color: Colors.white),
              ),
              // MaterialButton(
              //   height: 40,
              //   onPressed: () {},
              //   shape: RoundedRectangleBorder(
              //     borderRadius: BorderRadius.circular(20),
              //   ),
              //   color: Theme.of(context).primaryColor,
              //   minWidth: 100,
              //   child: const Text(
              //     "Post Ad",
              //     style: TextStyle(
              //       color: Colors.white,
              //     ),
              //   ),
              // ),
            ],
          ),
        ],
      ),
    ),
  ];

  void animatePage() {
    if (_currentIndex != ads.length - 1) {
      _pageController.nextPage(
          duration: const Duration(milliseconds: 300), curve: Curves.linear);
    } else if (_currentIndex == ads.length - 1) {
      _pageController.animateToPage(0,
          duration: const Duration(milliseconds: 300), curve: Curves.linear);
    }
  }

  @override
  void initState() {
    Timer.periodic(
      const Duration(seconds: 5),
      (timer) {
        animatePage();
      },
    );
    super.initState();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 265,
      width: double.maxFinite,
      child: Column(
        children: [
          Flexible(
            child: PageView(
              controller: _pageController,
              // itemCount: ads.length,
              onPageChanged: (indexN) {
                setState(() {
                  _currentIndex = indexN;
                });
              },
              children: ads,
              // itemBuilder: (_, index) => ads[index],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: SmoothPageIndicator(
              controller: _pageController,
              count: ads.length,
              effect: ExpandingDotsEffect(
                dotHeight: 5,
                dotWidth: 12,
                spacing: 6,
                activeDotColor: Theme.of(context).primaryColor,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class AdvertCard extends StatelessWidget {
  final Widget? child;
  final ImageProvider? backgroundImage;
  const AdvertCard({
    super.key,
    this.child,
    this.backgroundImage,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 250,
      width: MediaQuery.of(context).size.width - 14,
      decoration: BoxDecoration(
        image: backgroundImage != null
            ? DecorationImage(
                fit: BoxFit.cover,
                image: backgroundImage!,
              )
            : null,
        color: const Color.fromARGB(255, 138, 206, 238),
        borderRadius: BorderRadius.circular(8.0),
      ),
      alignment: Alignment.center,
      child: child,
    );
  }
}
