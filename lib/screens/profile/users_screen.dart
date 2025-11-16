import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/providers/user_profile_provider.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/profile/profile_screen.dart';
import 'package:twogeda/widgets/app_bar/appbar_title.dart';
import 'package:repository/profile/profile.dart';

import '../../core/app_export.dart';
import '../../widgets/custom_toast.dart';

class UsersScreen extends StatefulWidget {
  const UsersScreen({
    super.key,
    required this.title,
    required this.users,
  });
  final String title;
  final List<ProfileInfo> users;
  @override
  State<UsersScreen> createState() => _UsersScreenState();
}

class _UsersScreenState extends State<UsersScreen> {
  @override
  void initState() {
    // TODO: implement initState
    //getUsers();
    if (widget.title == 'Stickers') {
      context.read<UserProvider>().addAllStickers(widget.users);
    }
    super.initState();
  }

  int userId = 0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back),
          color: theme.primaryColor,
        ),
        centerTitle: true,
        title: AppbarTitle(text: widget.title),
        actions: [
          CustomImageView(
            imagePath: ImageConstant.appLogo,
            margin: EdgeInsets.only(right: 5.h),
          ),
        ],
      ),
      body: BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if (state is ProfileRequestCompletedState) {
            showToast(context, state.message);
            if (widget.title == 'Sticking') {
              context.read<UserProvider>().stickingAndUnstickingUser(userId);
            } else {
              context.read<UserProvider>().stickAndUnstickUser(userId);
            }
          } else if (state is ProfileErrorState) {
            showToast(context, state.message, true);
          }
        },
        child: ListView.builder(
          itemBuilder: (context, i) {
            String? profileImage;
            if (widget.users[i].profilePicture != null) {
              profileImage = '${widget.users[i].profilePicture}';
            }
            return ListTile(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ProfileScreen(
                      profileId: widget.users[i].id.toString(),
                      isMyProfile: false,
                    ),
                  ),
                );
              },
              leading: CustomImageView(
                height: 70.v,
                width: 70.h,
                fit: BoxFit.cover,
                imagePath: profileImage == null || profileImage.isEmpty
                    ? ImageConstant.lifestyleAvatar
                    : profileImage,
                radius: BorderRadius.circular(100),
              ),
              title: Text(
                widget.users[i].firstName.isEmpty
                    ? 'Unknown name'
                    : '${widget.users[i].firstName} ${widget.users[i].lastName}',
                style: theme.textTheme.titleMedium,
              ),
              subtitle: Text(
                '@${widget.users[i].username}',
                style: theme.textTheme.titleMedium!.copyWith(
                  color: appTheme.blue800,
                ),
              ),
              trailing: Consumer<UserProvider>(builder: (context, prov, child) {
                if (widget.title == 'Stickers') {
                  return CustomElevatedButton(
                    onPressed: () async {
                      final profileBloc = context.read<ProfileBloc>();
                      final token = await TokenManager().getToken();
                      setState(() {
                        userId = widget.users[i].id;
                      });
                      if (prov.stickers.contains(widget.users[i].id)) {
                        profileBloc.add(
                          UnstickUserProfile(
                            token: token!,
                            profileId: widget.users[i].id,
                          ),
                        );
                      } else {
                        profileBloc.add(
                          StickUserProfile(
                            token: token!,
                            profileId: widget.users[i].id,
                          ),
                        );
                      }
                    },
                    text: prov.stickers.contains(widget.users[i].id)
                        ? 'Unstick'
                        : 'Stick',
                    buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                      color: prov.stickers.contains(widget.users[i].id)
                          ? appTheme.whiteA700
                          : theme.primaryColor,
                    ),
                    width: 120.h,
                    buttonStyle: prov.stickers.contains(widget.users[i].id)
                        ? CustomButtonStyles.fillPurple
                        : CustomButtonStyles.fillWhite,
                  );
                }
                return CustomElevatedButton(
                  onPressed: () async {
                    final profileBloc = context.read<ProfileBloc>();
                    final token = await TokenManager().getToken();
                    setState(() {
                      userId = widget.users[i].id;
                    });
                    if (prov.sticking.contains(widget.users[i].id)) {
                      profileBloc.add(
                        UnstickUserProfile(
                          token: token!,
                          profileId: widget.users[i].id,
                        ),
                      );
                    } else {
                      profileBloc.add(
                        StickUserProfile(
                          token: token!,
                          profileId: widget.users[i].id,
                        ),
                      );
                    }
                  },
                  text: prov.sticking.contains(widget.users[i].id)
                      ? 'Unstick'
                      : 'Stick',
                  buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                    color: prov.sticking.contains(widget.users[i].id)
                        ? appTheme.whiteA700
                        : theme.primaryColor,
                  ),
                  width: 120.h,
                  buttonStyle: prov.sticking.contains(widget.users[i].id)
                      ? CustomButtonStyles.fillPurple
                      : CustomButtonStyles.fillWhite,
                );
              }),
            );
          },
          itemCount: widget.users.length,
        ),
      ),
    );
  }
}
