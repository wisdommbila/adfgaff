import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:provider/provider.dart';
import 'package:repository/connect/connect_bloc.dart';
import 'package:repository/connect/connect_events.dart';
import 'package:repository/profile/profile.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/connect_provider.dart';
import 'package:twogeda/screens/connect/widgets/connect_users_widget.dart';
import 'package:twogeda/widgets/custom_toast.dart';

import '../../widgets/SideBar/bloc_navigation/navigation_bloc.dart';
import '../../widgets/admob_widget.dart';
import '../../widgets/adverts_widget.dart';
import '../../widgets/custom_pin_code_text_field.dart';
import '../../widgets/custom_text_form_field.dart';
import '../auth/token_manager.dart';
import 'business_tab.dart';
import 'filter_screen.dart';

enum Selected { people, business }

class ConnectScreen extends StatefulWidget {
  const ConnectScreen({super.key});

  @override
  State<ConnectScreen> createState() => _ConnectScreenState();
}

class _ConnectScreenState extends State<ConnectScreen> {
  TextEditingController searchController = TextEditingController();
  Selected selected = Selected.people;
  String stickingUserEmail = '';

  Future<void> _handleRefresh() async {
    if (selected == Selected.people) {
      _getConnectUsers();
    } else {
      _getConnectBusinesses();
    }
  }

  void _getConnectUsers() async {
    final connectBloc = BlocProvider.of<ConnectBloc>(context);
    final authToken = await TokenManager().getToken();
    connectBloc.add(FetchNearbyUsers(token: authToken!));
  }

  void _getConnectBusinesses() async {
    final connectBloc = BlocProvider.of<ConnectBloc>(context);
    final authToken = await TokenManager().getToken();
    connectBloc.add(FetchNearbyBusinesses(token: authToken!));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        appBar: AppBar(
          leading: CustomImageView(
            onTap: () {
              final navigationBloc = BlocProvider.of<NavigationBloc>(context);
              navigationBloc.add(NavigationEvents.HomePageClickedEvent);
            },
            margin: EdgeInsets.only(left: 15.h),
            imagePath: ImageConstant.appLogo,
            height: 45.v,
            width: 45.h,
          ),
          title: Text(
            'Connect with other users',
            style: CustomTextStyles.titleLargePrimary.copyWith(
              color: appTheme.black900,
            ),
          ),
          actions: [
            CustomImageView(
              onTap: () {
                showModalBottomSheet<void>(
                  context: context,
                  isScrollControlled: true,
                  builder: (BuildContext context) {
                    return const FilterScreen();
                  },
                );
              },
              imagePath: ImageConstant.filterIcon,
              height: 45.v,
              width: 45.h,
            ),
            SizedBox(width: 10.h),
          ],
        ),
        body: RefreshIndicator(
          onRefresh: _handleRefresh,
          color: Colors.white,
          backgroundColor: theme.primaryColor,
          child: ListView(
            padding: EdgeInsets.only(bottom: 100.v),
            children: [
              _buildSeventyFour(context),
              if (selected == Selected.people)
                const ConnectUsersWidget()
              else
                const BusinessTab(),
            ],
          ),
        ),
        floatingActionButton: selected == Selected.people
            ? _buildFloatingActionButtons(context)
            : null,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      ),
    );
  }

  /// Floating Action Buttons for People Nearby
  Widget _buildFloatingActionButtons(BuildContext context) {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileRequestCompletedState) {
          showToast(context, state.message);
          Provider.of<ConnectProvider>(context, listen: false)
              .updateUserStick(stickingUserEmail);
        } else if (state is ProfileErrorState) {
          showToast(context, state.message, true);
        }
      },
      child: Consumer<ConnectProvider>(
        builder: (context, connectProvider, child) {
          // Only show if there are users available
          if (connectProvider.users.isEmpty) {
            return const SizedBox.shrink();
          }

          final currentUser = connectProvider.users.isNotEmpty
              ? connectProvider.users[0]
              : null;

          if (currentUser == null) {
            return const SizedBox.shrink();
          }

          return Container(
            padding: EdgeInsets.symmetric(horizontal: 50.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                // Pass Button (X)
                _buildCircleButton(
                  icon: Icons.close,
                  color: Colors.red,
                  backgroundColor: Colors.white,
                  size: 60.h,
                  iconSize: 35.h,
                  onTap: () {
                    // Handle pass - swipe to next user
                    // connectProvider.removeFirstUser();
                  },
                ),

                // Super Like Button (Heart with Arrow) - Add to Favorites
                _buildCircleButton(
                  icon: Icons.favorite,
                  color: Colors.blue,
                  backgroundColor: Colors.white,
                  size: 60.h,
                  iconSize: 35.h,
                  onTap: () async {
                    showToast(context, 'Adding to favorites...');
                    final profileBloc = BlocProvider.of<ProfileBloc>(context);
                    final token = await TokenManager().getToken();
                    profileBloc.add(
                      AddToFavoritesProfile(
                        token: token!,
                        profileId: currentUser.user.id,
                      ),
                    );
                    connectProvider.toggleFavorite(currentUser.user.email);
                  },
                ),

                // Like Button (Solid Heart) - Stick User
                _buildCircleButton(
                  icon: Icons.favorite,
                  color: Colors.green,
                  backgroundColor: Colors.white,
                  size: 60.h,
                  iconSize: 35.h,
                  onTap: () async {
                    showToast(context, 'Sticking user please wait...');
                    final profileBloc = BlocProvider.of<ProfileBloc>(context);
                    final token = await TokenManager().getToken();
                    profileBloc.add(
                      StickUserProfile(
                        token: token!,
                        profileId: currentUser.user.id,
                      ),
                    );
                    setState(() {
                      stickingUserEmail = currentUser.user.email;
                    });
                  },
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildCircleButton({
    required IconData icon,
    required Color color,
    required Color backgroundColor,
    required double size,
    required double iconSize,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: size,
        height: size,
        decoration: BoxDecoration(
          color: backgroundColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.2),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Icon(
          icon,
          color: color,
          size: iconSize,
        ),
      ),
    );
  }

  /// Search Widget
  Widget _buildSearch(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 4.h),
      child: CustomTextFormField(
        controller: searchController,
        hintText: "Search users",
        autofocus: true,
        onSubmit: (term) {
          Provider.of<ConnectProvider>(context, listen: false).searchUser(term);
        },
        hintStyle: theme.textTheme.bodySmall!.copyWith(
          color: appTheme.black90004.withOpacity(0.8),
          fontSize: 15.fSize,
        ),
        prefix: Container(
          margin: EdgeInsets.fromLTRB(14.h, 12.v, 5.h, 13.v),
          child: CustomImageView(
            imagePath: ImageConstant.imgRewind,
            height: 20.adaptSize,
            width: 20.adaptSize,
          ),
        ),
        prefixConstraints: BoxConstraints(maxHeight: 45.v),
      ),
    );
  }

  /// Section Widget nearby people and businesses
  Widget _buildSeventyFour(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.adaptSize),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(height: 16.v),
          _buildSearch(context),
          SizedBox(height: 16.v),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              CustomElevatedButton(
                onPressed: () {
                  setState(() {
                    selected = Selected.people;
                  });
                },
                height: 36.v,
                width: 189.h,
                text: "People nearby",
                buttonStyle: selected == Selected.people
                    ? CustomButtonStyles.fillPurple
                    : CustomButtonStyles.fillWhiteA,
                buttonTextStyle: selected == Selected.people
                    ? CustomTextStyles.bodyMediumWhiteA700
                    : CustomTextStyles.bodyMediumBlack900,
              ),
              SizedBox(width: 4.h),
              CustomElevatedButton(
                onPressed: () {
                  setState(() {
                    selected = Selected.business;
                  });
                },
                height: 36.v,
                width: 189.h,
                text: "Businesses nearby",
                buttonStyle: selected == Selected.business
                    ? CustomButtonStyles.fillPurple
                    : CustomButtonStyles.fillWhiteA,
                buttonTextStyle: selected == Selected.business
                    ? CustomTextStyles.bodyMediumWhiteA700
                    : CustomTextStyles.bodyMediumBlack900,
              ),
            ],
          ),
          SizedBox(height: 16.v),
        ],
      ),
    );
  }
}