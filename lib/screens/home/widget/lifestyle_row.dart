import 'package:api/models/home/status/user_status_model.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_advanced_avatar/flutter_advanced_avatar.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/lifestyle/lifestyle_screen.dart';
import 'package:repository/repository.dart';
import 'package:shimmer/shimmer.dart';

import '../../../constants/app_constants.dart';
import '../lifestyle/create_lifestyle.dart';

enum LifestyleType {
  image,
  video
} // ✅ stays for future use, but not needed here

class LifestyleRow extends StatefulWidget {
  const LifestyleRow({super.key});

  @override
  State<LifestyleRow> createState() => _LifestyleRowState();
}

class _LifestyleRowState extends State<LifestyleRow> {
  LifestyleType lifestyleType = LifestyleType.image;
  @override
  void initState() {
    super.initState();
    getStatus();
  }

  void getStatus() async {
    final statusBloc = BlocProvider.of<StatusBloc>(context);
    final token = await TokenManager().getToken();
    statusBloc.add(FetchStatuses(token: token!));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<StatusBloc, StatusStates>(
      builder: (context, state) {
        if (state is StatusFetched) {
          final stories = state.userStories; // ✅ grouped list of UserStory

          return Container(
            padding: EdgeInsets.symmetric(horizontal: 10.h,vertical: 5),
            height: 100.v,
            child: ListView.builder(
              itemCount: stories.length + 1, // 1 extra for "Your lifestyle"
              scrollDirection: Axis.horizontal,
              itemBuilder: (_, index) {
                if (index == 0) {
                  // ✅ first tile = Add new lifestyle
                  return GestureDetector(
                    onTap: () {
                      _uploadLifestyle(context);
                    },
                    child: Column(
                      children: [
                        AdvancedAvatar(
                          size: 50,
                          decoration: BoxDecoration(
                            color: appTheme.whiteA700,
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: mypurple,
                              width: 2.0,
                            ),
                          ),
                          child: const Icon(
                            Icons.add,
                            color: mypurple,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          'Your lifestyle',
                          style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.primaryColor,
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  final userStory = stories[index - 1]; // ✅ correct offset

                  return Padding(
                    padding: const EdgeInsets.only(left: 10),
                    child: GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) {
                              return LifestyleScreen(
                                userStories: stories,
                                initialUserIndex:
                                    index - 1, // ✅ go to tapped story
                              );
                            },
                          ),
                        );
                      },
                      child: Column(
                        children: [
                          AdvancedAvatar(
                            size: 50,
                            statusColor: Colors.deepOrange,
                            image: (userStory.profilePicture != null && userStory.profilePicture!.isNotEmpty)
                                ? CachedNetworkImageProvider(userStory.profilePicture!) as ImageProvider
                                : AssetImage(ImageConstant.lifestyleAvatar),
                            foregroundDecoration: BoxDecoration(
                              shape: BoxShape.circle,
                              border: Border.all(
                                color: mypurple,
                                width: 2.0,
                              ),
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            userStory.username.isNotEmpty
                                ? userStory.username.length > 6
                                    ? userStory.username.substring(0, 6)
                                    : userStory.username
                                : 'Unknown',
                            style: theme.textTheme.bodyMedium?.copyWith(
                              color: theme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }
              },
            ),
          );
        } else if (state is StatusFailure) {
          return Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                state.message,
                style: theme.textTheme.titleMedium,
              ),
              IconButton(
                onPressed: () {
                  getStatus();
                },
                icon: const Icon(Icons.refresh),
                iconSize: 24.adaptSize,
                color: theme.primaryColor,
              ),
            ],
          );
        } else {
          // ✅ shimmer placeholder
          return Shimmer.fromColors(
            baseColor: appTheme.gray300,
            highlightColor: appTheme.whiteA700,
            child: Container(
              height: 50.v,
              width: double.infinity,
              decoration: BoxDecoration(
                borderRadius: BorderRadiusStyle.roundedBorder12,
                color: appTheme.whiteA700,
              ),
            ),
          );
        }
      },
    );
  }

  void _uploadLifestyle(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setNewState) {
            return Container(
              height: 300.v,
              padding: EdgeInsets.symmetric(horizontal:  10.h),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.only(
                  topRight: Radius.circular(10.h),
                  topLeft: Radius.circular(10.h),
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      CustomElevatedButton(
                        onPressed: () {
                          setNewState(() {
                            lifestyleType = LifestyleType.image;
                          });
                        },
                        text: 'Image',
                        buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                          color: lifestyleType == LifestyleType.image
                              ? appTheme.whiteA700
                              : theme.primaryColor,
                        ),
                        width: 110.h,
                        buttonStyle: lifestyleType == LifestyleType.image
                            ? CustomButtonStyles.fillPurple
                            : CustomButtonStyles.fillWhite,
                      ),
                      SizedBox(
                        width: 10.h,
                      ),
                      CustomElevatedButton(
                        onPressed: () {
                          setNewState(() {
                            lifestyleType = LifestyleType.video;
                          });
                        },
                        text: 'Video',
                        buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                          color: lifestyleType == LifestyleType.video
                              ? appTheme.whiteA700
                              : theme.primaryColor,
                        ),
                        width: 110.h,
                        buttonStyle: lifestyleType == LifestyleType.video
                            ? CustomButtonStyles.fillPurple
                            : CustomButtonStyles.fillWhite,
                      ),
                    ],
                  ),
                  ListTile(
                    onTap: () async {
                      final ImagePicker picker = ImagePicker();
                      try {
                        XFile? file;
                        if (lifestyleType == LifestyleType.image) {
                          file = await picker.pickImage(
                              source: ImageSource.camera);
                        } else {
                          file = await picker.pickVideo(
                              source: ImageSource.camera);
                        }
                        if (file != null && context.mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CreateLifestyleScreen(
                                isVideo: lifestyleType == LifestyleType.video,
                                file: file!,
                              ),
                            ),
                          );
                        }
                      } catch (e) {
                        if (kDebugMode) {
                          print(e);
                        }
                      }
                    },
                    leading: Icon(
                      Icons.camera_alt,
                      color: theme.primaryColor,
                    ),
                    title: Text(
                      'Camera',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                  Divider(
                    thickness: 1,
                    color: appTheme.gray300,
                  ),
                  ListTile(
                    onTap: () async {
                      final ImagePicker picker = ImagePicker();
                      XFile? file;
                      try {
                        if (lifestyleType == LifestyleType.image) {
                          file = await picker.pickImage(
                              source: ImageSource.gallery);
                        } else {
                          file = await picker.pickVideo(
                              source: ImageSource.gallery);
                        }
                        if (file != null && context.mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CreateLifestyleScreen(
                                isVideo: lifestyleType == LifestyleType.video,
                                file: file!,
                              ),
                            ),
                          );
                        }
                      } catch (e) {
                        if (kDebugMode) {
                          print(e);
                        }
                      }
                    },
                    leading: Icon(
                      FontAwesomeIcons.fileImage,
                      color: theme.primaryColor,
                    ),
                    title: Text(
                      'Gallery',
                      style: theme.textTheme.titleMedium,
                    ),
                  ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
