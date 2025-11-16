import 'dart:async';
import 'dart:developer';

import 'package:api/api_calls/auth.dart';
import 'package:capped_progress_indicator/capped_progress_indicator.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:twogeda/utils/mytext.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/widgets/admob_widget.dart';
import 'package:upgrader/upgrader.dart';

// import 'package:twogeda/screens/intro/no_internet_screen.dart';
// import 'package:internet_connection_checker/internet_connection_checker.dart';

import '../../constants/app_constants.dart';
import '../../core/app_export.dart';
import '../../utils/authprovider.dart';
import '../../utils/connectivity_helper.dart';
import '../../widgets/SideBar/sidebar_layout.dart';
import '../auth/login.dart';
import '../auth/token_manager.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double value = 0.0;
  bool _hasNavigated = false;
  late Upgrader _upgrader;

  @override
  void initState() {
    super.initState();
    _upgrader = Upgrader(
      debugDisplayAlways: false, // ⚡
      debugLogging: true,
      durationUntilAlertAgain: const Duration(seconds: 10),
    );

    // Check if upgrade is available and conditionally start app flow
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _checkAndStartFlow();
    });
  }

  Future<void> _checkAndStartFlow() async {
    print('upgrade available: ONE');
    // Wait a bit for the upgrader to initialize
    await Future.delayed(const Duration(milliseconds: 100));

    // Check if an upgrade is available
    bool shouldShowUpgrade = await _upgrader.initialize();
    bool upgradeAvailable = _upgrader.isUpdateAvailable();

    print('Upgrade availableTWO: $upgradeAvailable');

    // Only start app flow if no upgrade is available
    if (!upgradeAvailable) {
      startAppFlow();
    }
  }

  Future<bool> validateAndRefreshToken() async {
    String? authToken = await TokenManager().getToken();
    String? refreshToken = await TokenManager().getRefreshToken();

    if (authToken == null || authToken.isEmpty) return false;

    try {
      final AuthCalls authCalls = AuthCalls();
      final result =
      await authCalls.validateOrRefreshToken(authToken, refreshToken ?? '');
      if (result['status'] == true) {
        if (result['access_token'] != null) {
          await TokenManager().saveToken(result['access_token']);
        }
        if (result['refresh_token'] != null) {
          await TokenManager().saveRefreshToken(result['refresh_token']);
        }
        return true;
      } else {
        await TokenManager().deleteAllTokens();
        return false;
      }
    } catch (e) {
      await TokenManager().deleteAllTokens();
      return false;
    }
  }

  Future<void> startAppFlow() async {
    if (_hasNavigated) return; // Prevent multiple calls

    bool? isSave = await TokenManager().getIsloggedIn() ?? false;
    bool isValid = await validateAndRefreshToken();

    Timer.periodic(const Duration(milliseconds: 300), (timer) {
      if (!mounted) {
        timer.cancel();
        return;
      }
      setState(() {
        value += 0.1;
      });

      if (value >= 1.0) {
        timer.cancel();
        Future.delayed(const Duration(milliseconds: 500), () {
          if (!mounted || _hasNavigated) return;

          _hasNavigated = true; // Set flag before navigation

          if (isValid && isSave) {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const SideBarLayout()),
                  (route) => false,
            );
          } else {
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(builder: (_) => const LoginPage()),
                  (route) => false,
            );
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return UpgradeAlert(
      showLater: true,
      showIgnore: false,
      onLater: () {
        // Start app flow when user clicks "Later"
        if (!_hasNavigated) {
          startAppFlow();
        }
        return true;
      },
      upgrader: _upgrader,
      child: Scaffold(
        backgroundColor: mypurple,
        body: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 25),
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                SizedBox(height: size.height * 0.3),
                Expanded(
                  child: Column(
                    children: [
                      Image.asset(
                        whiteIcon,
                        height: size.height * 0.18,
                      ),
                      SizedBox(height: size.height * 0.009),
                      myText(
                        'The Platform we build together',
                        Colors.white,
                        13,
                        FontWeight.w400,
                        TextAlign.center,
                      ),
                    ],
                  ),
                ),
                Align(
                  alignment: Alignment.bottomCenter,
                  child: Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 25),
                        child: Container(
                          height: 20,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(20),
                            border: Border.all(color: Colors.white),
                          ),
                          child: LinearCappedProgressIndicator(
                            backgroundColor: Colors.transparent,
                            color: Colors.white,
                            value: value,
                            minHeight: 20,
                            cornerRadius: 20,
                          ),
                        ),
                      ),
                      const SizedBox(height: 10),
                      myText(
                        'Loading...',
                        Colors.grey[350]!,
                        13,
                        FontWeight.w400,
                        TextAlign.center,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}