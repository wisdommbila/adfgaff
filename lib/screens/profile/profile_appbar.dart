import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/login.dart';
import 'package:twogeda/screens/profile/presentation/phone_imei_serial_number_screen/phone_imei_serial_number_screen.dart';
import 'package:twogeda/screens/profile/presentation/rewards_screen/rewards_screen.dart';
import 'package:twogeda/screens/profile/presentation/settings_screen/settings_screen.dart';
import 'package:twogeda/screens/profile/presentation/verification_screen/verification_screen.dart';
import 'package:twogeda/utils/authprovider.dart';
import 'package:twogeda/utils/mytext.dart';

import '../auth/token_manager.dart';

class ProfileAppBar extends StatefulWidget {
  const ProfileAppBar({super.key});
  @override
  State<ProfileAppBar> createState() => _ProfileAppBarState();
}

class _ProfileAppBarState extends State<ProfileAppBar> {
  List<String> drawerTiles = [
    'Account Settings',
    // 'Manage Businesses',
    // 'Saved Posts',
    'Request Verification',
    // 'Manage Adverts',
    'Earn Rewards',
    'Phone IMEI/ Gadget serial no',
  ];

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;
    return Drawer(
      width: SizeUtils.width,
      child: ListView(
        padding: EdgeInsets.all(20.v),
        //crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            height: 150.v,
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                CustomImageView(
                  imagePath: ImageConstant.appLogo,
                  height: 60.v,
                  width: 60.h,
                ),
                IconButton(
                  onPressed: () {
                    Navigator.pop(context);
                  },
                  icon: Icon(
                    Icons.close,
                    color: Colors.grey,
                    size: 30.adaptSize,
                  ),
                ),
              ],
            ),
          ),
          Column(
            children: List.generate(
              drawerTiles.length,
              (index) => DrawerTile(
                title: drawerTiles[index],
                onTap: () {
                  switch (index) {
                    case 0:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SettingsScreen(),
                        ),
                      );
                    case 1:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const VerificationScreen(),
                        ),
                      );
                    case 2:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const RewardsScreen(),
                        ),
                      );
                    case 3:
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              const PhoneImeiSerialNumberScreen(),
                        ),
                      );
                  }
                },
              ),
            ),
          ),
          SizedBox(
            height: 30.v,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              myText('Sign in another account', Colors.grey[600]!, 16,
                  FontWeight.w600, TextAlign.start),
              const SizedBox(
                height: 10,
              ),
              const CircleAvatar(
                maxRadius: 35,
                backgroundColor: Colors.grey,
                child: Icon(
                  Icons.person,
                  color: Colors.white,
                  size: 50,
                ),
              ),
              const SizedBox(
                height: 10,
              ),
              GestureDetector(
                onTap: () async {
                  try {
                    await TokenManager().deleteAllTokens();
                    context.read<AuthProvider>().setLoggedIn(false);
                    if (context.mounted) {
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginPage()),
                        (route) => false,
                      );
                    }
                  } catch (e) {
                    debugPrint(e.toString());
                  }
                },
                child: Row(
                  children: [
                    const Icon(
                      Icons.logout_outlined,
                      color: Colors.red,
                    ),
                    myText(
                      'Log out',
                      Colors.red,
                      16,
                      FontWeight.w600,
                      TextAlign.start,
                    ),
                  ],
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}

class DrawerTile extends StatelessWidget {
  const DrawerTile({super.key, required this.title, this.onTap});
  final String title;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: theme.textTheme.titleLarge,
          ),
          Divider(
            height: 31.v,
            thickness: 1.0,
            color: appTheme.gray300,
          ),
        ],
      ),
    );
  }
}
