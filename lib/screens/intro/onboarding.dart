import 'dart:async';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/login.dart';
import 'package:twogeda/screens/auth/register.dart';
import 'package:twogeda/utils/mytext.dart';
import 'package:twogeda/utils/webview_page.dart';
import 'package:twogeda/widgets/button.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

class OnBoardingPage extends StatefulWidget {
  const OnBoardingPage({super.key});

  @override
  State<OnBoardingPage> createState() => _OnBoardingPageState();
}

class _OnBoardingPageState extends State<OnBoardingPage> {
  final _pageController = PageController(initialPage: 0);
  TapGestureRecognizer tapGestureRecognizer = TapGestureRecognizer();
  int _currentPage = 0;

  void animatePage() {
    if (_currentPage != headText.length - 1) {
      Timer.periodic(const Duration(seconds: 3), (timer) {
        _pageController.nextPage(
            duration: const Duration(milliseconds: 300), curve: Curves.linear);
      });
    } else if (_currentPage == headText.length - 1) {
      _pageController.animateToPage(0,
          duration: const Duration(milliseconds: 300), curve: Curves.linear);
    }
  }
  @override
  void initState() {
    super.initState();
    animatePage();
    tapGestureRecognizer.onTap = () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              const WebViewPage(paymentUrl: 'https://2geda.net/PrivacyPolicy', title: 'Privacy Policy',),
        ),
      );
    };
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: SizedBox(
        height: size.height,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 20),
          child: Column(
            children: [
              SizedBox(
                height: size.height * 0.03,
              ),
              Align(
                alignment: Alignment.centerLeft,
                child: Image.asset(
                  purpleIcon,
                  height: size.height * 0.09,
                ),
              ),
              Expanded(
                flex: 2,
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: headText.length,
                  onPageChanged: (indexN) {
                    setState(() {
                      _currentPage = indexN;
                    });
                  },
                  itemBuilder: (_, index) => Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: size.height * 0.01,
                      ),
                      myText(headText[index], Colors.black, 25, FontWeight.w700,
                          TextAlign.start),
                      SizedBox(
                        height: size.height * 0.03,
                      ),
                      myText(
                        subText[index],
                        Colors.black,
                        14,
                        FontWeight.w200,
                        TextAlign.start,
                      ),
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    SmoothPageIndicator(
                        controller: _pageController, // PageController
                        count: headText.length,
                        effect: const ExpandingDotsEffect(
                            dotHeight: 5,
                            dotWidth: 12,
                            spacing: 6,
                            activeDotColor: mypurple), // your preferred effect
                        onDotClicked: (index) {}),
                    SizedBox(
                      height: size.height * 0.009,
                    ),
                    MyButton(
                        text: 'Open an Account',
                        borderColor: null,
                        primaryColor: mypurple,
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const RegisterPage()));
                        }),
                    SizedBox(
                      height: size.height * 0.008,
                    ),
                    MyButton(
                        text: 'Sign in',
                        borderColor: mypurple,
                        primaryColor: Colors.white,
                        onTap: () {
                          Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (_) => const LoginPage()));
                        }),
                    SizedBox(
                      height: size.height * 0.02,
                    ),
                    Text.rich(
                      TextSpan(
                          text:
                              'By Continuing to use this platform, you agree to the ',
                          style: theme.textTheme.bodySmall!.copyWith(
                            fontSize: 13,
                          ),
                          children: [
                            TextSpan(
                              text: 'Terms & Conditions',
                              style: theme.textTheme.bodySmall!.copyWith(
                                color: theme.primaryColor,
                                fontSize: 13,
                              ),
                            ),
                            TextSpan(
                              text: ' and the ',
                              style: theme.textTheme.bodySmall!.copyWith(
                                fontSize: 13,
                              ),
                            ),
                            TextSpan(
                              recognizer: tapGestureRecognizer,
                              text: 'Privacy Policy ',
                              style: theme.textTheme.bodySmall!.copyWith(
                                color: theme.primaryColor,
                                fontSize: 13,
                              ),
                            ),
                            TextSpan(
                              text: 'of 2geda.',
                              style: theme.textTheme.bodySmall!.copyWith(
                                fontSize: 13,
                              ),
                            ),
                          ]),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
