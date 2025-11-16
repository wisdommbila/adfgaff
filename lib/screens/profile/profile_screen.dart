import 'dart:async';
import 'dart:developer';

import 'package:api/models/user/referral_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:image_picker/image_picker.dart';
import 'package:provider/provider.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/adverts.dart';
import 'package:twogeda/screens/education/education.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/home/widget/home_shimmers.dart';
import 'package:twogeda/screens/home/widget/post_card.dart';
import 'package:twogeda/screens/profile/users_screen.dart';
import 'package:twogeda/screens/profile/widgets/profile_image.dart';
import 'package:twogeda/utils/mytext.dart';
import 'package:repository/home/home.dart';
import 'package:repository/profile/profile.dart';
import 'package:api/api.dart';
import 'package:twogeda/widgets/adverts_widget.dart';

import '../../core/providers/post_provider.dart';
import '../../core/providers/user_profile_provider.dart';
import '../../widgets/admob_widget.dart';
import '../../widgets/custom_toast.dart';
import '../auth/token_manager.dart';
import 'profile_appbar.dart';

/// ProfileScreen is a stateful widget that displays a user's profile information,
/// including their posts, profile picture, and other statistics.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, this.profileId, this.isMyProfile = true});
  final String? profileId;
  final bool isMyProfile;
  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final Map<String, int> _totalPosts = {
    'All posts': 0,
    'Image': 0,
    'Video': 0,
    'Audio': 0,
    'Voice note': 0,
    'File': 0,
  };
  String _category = 'All posts';
  bool _isLoading = true;
  bool _onError = false;
  String _errorMessage = '';
  String authToken = '';

  bool _isGenerating = false;

  Referral? referral;

  @override
  void initState() {
    super.initState();
    getUserToken();
    Future.delayed(Duration(milliseconds: 800), () {
      _getUser();
    });
  }

  void getUserToken() async {
    final token = await TokenManager().getToken();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;
      setState(() {
        authToken = token!;
      });
    });
  }

  /// Fetches the user profile and posts
  Future<void> _getUser() async {
    final profileBloc = context.read<ProfileBloc>();
    if (widget.isMyProfile) {
      profileBloc.add(GetUserProfile(token: authToken));
    } else {
      profileBloc.add(
          GetProfileForUser(token: authToken, profileId: widget.profileId!, ));
    }

    // Listen once for the profile load state so we can check referral code
    //TODO: This should be handled in the bloc, but for now we do it here
    profileBloc.stream
        .firstWhere((state) => state is ProfileLoadedState)
        .then((state) {
      final loadedReferral = (state as ProfileLoadedState).referral;

      print("referral: $referral");
      if (mounted) {
        setState(() {
          referral = loadedReferral;
        });
        print("referral: $referral");
      }
      print("MyReferral code: ${referral?.referralCode}");
      if (widget.isMyProfile &&
          (referral == null || referral!.referralCode.isEmpty)) {
        _getReferralCode();
      }
    });

    _getUserPosts();
  }

  /// Fetches user posts, optionally filtered
  Future<void> _getUserPosts([String? filter]) async {
    final postBloc = context.read<PostBloc>();
    if (widget.isMyProfile) {
      postBloc.add(GetUserPosts(token: authToken, filter: filter));
    } else {
      print("TESTING => ${widget.profileId}");
      postBloc.add(GetAUserPosts(
          token: authToken, profileId: widget.profileId!, filter: filter));
    }
  }

  /// Get referral code
  Future<void> _getReferralCode() async {
    if (!widget.isMyProfile && authToken.isEmpty) return;
    final profileBloc = context.read<ProfileBloc>();
    profileBloc.add(GetReferralCode(token: authToken));
    profileBloc.stream.listen((state) {
      if (state is ReferralCodeGeneratedState) {
        log("Referral code: ${state.referralCode}");
        showToast(context, 'Referral code: ${state.referralCode}');
      } else if (state is ProfileErrorState) {
        showToast(
            context, 'Error fetching referral code: ${state.message}', true);
      }
    });
  }

  /// Generate referral code for the user with elevated button
  Future<void> _generateReferralCode() async {
    if (!mounted) return;
    setState(() => _isGenerating = true);
    try {
      final profileBloc =
          context.read<ProfileBloc>(); // Temporary subscription for this call
      StreamSubscription<ProfileState>? subscription;
      subscription = profileBloc.stream.listen((state) {
        print("Profile state: $state");
        if (state is ReferralCodeGeneratedState) {
          showToast(context, 'Referral code generated: ${state.referralCode}');
          setState(() => _isGenerating = false);
          subscription!.cancel();
        } else if (state is ProfileErrorState) {
          showToast(context, 'Error generating referral code: ${state.message}',
              true);
          setState(() => _isGenerating = false);
          subscription!.cancel();
        }
      });
      profileBloc.add(GenerateReferralCode(token: authToken));
    } on Exception catch (e) {
      showToast(context, 'Unexpected Error: $e', true);
      if (mounted) setState(() => _isGenerating = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const ProfileAppBar(),
      appBar: _buildAppBar(),
      body: BlocListener<ProfileBloc, ProfileState>(
        listenWhen: (prev, current) => _isLoading,
        listener: _handleProfileState,
        child: _buildBody(),
      ),
    );
  }

  AppBar _buildAppBar() {
    return AppBar(
      automaticallyImplyLeading: false,
      centerTitle: true,
      leading: widget.isMyProfile
          ? null
          : IconButton(
              icon: const Icon(Icons.arrow_back),
              onPressed: () => Navigator.pop(context),
              color: appTheme.whiteA700,
            ),
      title: myText(
          'Profile', Colors.white, 19, FontWeight.w600, TextAlign.center),
      actions: [
        if (widget.isMyProfile)
          Builder(
            builder: (context) => CustomImageView(
              onTap: () => Scaffold.of(context).openDrawer(),
              imagePath: ImageConstant.dotsThreeCircle,
              margin: EdgeInsets.only(right: 5.h),
            ),
          ),
      ],
      backgroundColor: mypurple,
    );
  }

  void _handleProfileState(BuildContext context, ProfileState state) {
    if (state is ProfileRetrievedState) {
      setState(() => _isLoading = false);
      Provider.of<UserProvider>(context, listen: false)
          .updateUser(state.user.data, state.referral?.referralCode ?? '');
      print("${state.referral?.referralCode}");
    } else if (state is ProfileErrorState) {
      setState(() {
        _isLoading = false;
        _onError = true;
        _errorMessage = state.message;
      });
    }
  }

  Widget _buildBody() {
    if (_isLoading) {
      return Center(
          child: CircularProgressIndicator(color: theme.primaryColor));
    } else if (_onError) {
      return CustomErrorWidget(
        title: _errorMessage,
        refresh: true,
        onRefresh: () {
          setState(() {
            _isLoading = true;
            _onError = false;
          });
          _getUser();
        },
      );
    } else {
      return Consumer<UserProvider>(
        builder: (context, snapshot, _) => SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10),
                child: Column(
                  children: [
                    ProfileImage(
                      onEdit: false,
                      profileImage: snapshot.user!.profilePicture ?? '',
                      coverImage: snapshot.user!.coverImage ?? '',
                    ),
                    const SizedBox(height: 10),
                    _buildUserInfo(snapshot.user!, snapshot.referralCode!),
                    const SizedBox(height: 10),
                    StickingRow(userProfile: snapshot.user!),
                    const SizedBox(height: 20),
                    // SizedBox(
                    //   height: 76.v,
                    //   width: double.infinity,
                    //   child: MyBannerAdWidget(
                    //     adSize: AdSize.largeBanner,
                    //   ),
                    // ),
                    // const SizedBox(height: 10),
                    _buildCategoryList(),
                    _buildPostsList(),
                    const SizedBox(height: 10),
                    // SizedBox(
                    //   height: 76.v,
                    //   width: double.infinity,
                    //   child: MyBannerAdWidget(
                    //     adSize: AdSize.banner,
                    //   ),
                    // ),
                    // const SizedBox(height: 10),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    }
  }

  // In _buildUserInfo()
  Widget _buildUserInfo(User user, String? referral) {
    final fullName = [user.user.firstName, user.user.lastName]
        .where((e) => e.isNotEmpty)
        .join(' ');

    final bio = user.bio?.trim().isNotEmpty == true ? user.bio! : 'No Bios yet';

    final addressParts = [
      user.address?.streetAddress,
      user.address?.city,
      user.address?.state,
      user.address?.country
    ].where((e) => e!.isNotEmpty).join(', ');

    return Column(
      children: [
        myText(fullName, Colors.black, 20, FontWeight.w600, TextAlign.center),
        const SizedBox(height: 4),
        myText(bio, Colors.black, 17, FontWeight.w400, TextAlign.center),
        const SizedBox(height: 4),
        myText(
            addressParts, Colors.black, 17, FontWeight.w400, TextAlign.center),
        const SizedBox(height: 8),

        // Referral Section
        if (widget.isMyProfile && referral != null && referral.isNotEmpty)
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              myText(
                  'Referral', mypurple, 17, FontWeight.w400, TextAlign.center),
              const SizedBox(width: 7),
              myText(referral, Colors.black, 17, FontWeight.w400,
                  TextAlign.center),
              const SizedBox(width: 7),
              IconButton(
                onPressed: () {
                  Clipboard.setData(ClipboardData(text: referral));
                  showToast(
                      context, "${referral} Copied to clipboard");
                },
                icon: Icon(Icons.copy, color: mypurple),
              ),
            ],
          )

      ],
    );
  }

  Widget _buildCategoryList() {
    return SizedBox(
      height: 35,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _totalPosts.keys.length,
        itemBuilder: (_, index) {
          final categories = _totalPosts.keys.toList();
          return GestureDetector(
            onTap: () => _onCategoryTap(categories[index]),
            child: SelectedCategory(
              isSelected: _category == categories[index],
              title: categories[index],
              totalPost: _totalPosts[categories[index]].toString(),
            ),
          );
        },
      ),
    );
  }

  void _onCategoryTap(String category) {
    setState(() => _category = category);
    if (category == 'All posts') {
      _getUserPosts();
    } else {
      _getUserPosts(category.toLowerCase().replaceAll(' ', '_'));
    }
  }

  Widget _buildPostsList() {
    return SizedBox(
      height: SizeUtils.height * 0.5,
      child: BlocBuilder<PostBloc, PostStates>(
        builder: (context, state) {
          if (state is PostsFetched) {
            final posts = state.posts;
            _updateTotalPosts(posts);
            return ListView.builder(
              padding: EdgeInsets.all(10.h),
              itemCount: posts.length,
              itemBuilder: (context, i) {
                final post = posts[i];
                final actualPost = post.isRepost ? post.repost! : post;
                final createdAt = actualPost.createdAt.isNotEmpty
                    ? DateTime.parse(actualPost.createdAt)
                    : DateTime.now();
                final time = timeago.format(createdAt);
                return Column(
                  children: [
                    PostCard(
                      post: post,
                      time: time,
                    ),
                    Divider(thickness: 1, color: appTheme.gray300),
                  ],
                );
              },
            );
          } else if (state is PostFailure) {
            return CustomErrorWidget(title: state.message);
          } else {
            return const SingleChildScrollView(
              padding: EdgeInsets.all(10),
              child: HomeShimmers(),
            );
          }
        },
      ),
    );
  }

  void _updateTotalPosts(List<PostModel> posts) {
    SchedulerBinding.instance.addPostFrameCallback((_) {
      setState(() => _totalPosts[_category] = posts.length);
      final userProvider = Provider.of<UserProvider>(context, listen: false);
      Provider.of<PostProvider>(context, listen: false)
          .addAllPosts(posts, userProvider.user?.id ?? 0);
    });
  }
}

/// SelectedCategory is a stateless widget that represents a selectable category
/// for filtering posts.
class SelectedCategory extends StatelessWidget {
  const SelectedCategory({
    super.key,
    this.totalPost = '0',
    required this.isSelected,
    required this.title,
  });

  final bool isSelected;
  final String title;
  final String totalPost;

  @override
  Widget build(BuildContext context) {
    return Container(
      //width: 125.h,
      padding: const EdgeInsets.only(top: 3, left: 5, right: 5, bottom: 3),
      decoration: BoxDecoration(
        color: isSelected ? theme.primaryColor : appTheme.whiteA700,
        borderRadius: BorderRadius.circular(23),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: isSelected ? appTheme.whiteA700 : appTheme.black900,
            ),
          ),
          SizedBox(width: 5.h),
          Container(
            height: 25.v,
            width: 35.h,
            padding: EdgeInsets.all(2.adaptSize),
            decoration: BoxDecoration(
              color: isSelected ? appTheme.whiteA700 : theme.primaryColor,
              borderRadius: BorderRadiusStyle.roundedBorder5,
            ),
            child: Center(
              child: Text(
                totalPost,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: isSelected ? appTheme.black900 : appTheme.whiteA700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// StickingRow is a stateless widget that displays the user's stickers and sticking counts.
class StickingRow extends StatelessWidget {
  const StickingRow({super.key, required this.userProfile});

  final User userProfile;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        StickWidget(
          value: userProfile.stickers!.length.toString(),
          title: 'Stickers',
          onTap: () => _navigateToUsersScreen(
            context,
            'Stickers',
            userProfile.stickers!,
          ),
        ),
        StickWidget(
          value: userProfile.stickings!.length.toString(),
          title: 'Sticking',
          onTap: () => _navigateToUsersScreen(
            context,
            'Sticking',
            userProfile.stickings!,
          ),
        ),
      ],
    );
  }

  void _navigateToUsersScreen(
      BuildContext context, String title, List<ProfileInfo> users) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => UsersScreen(
          title: title,
          users: users,
        ),
      ),
    );
  }
}

/// StickWidget is a stateless widget that displays a count with a title.
class StickWidget extends StatelessWidget {
  const StickWidget({
    super.key,
    required this.value,
    required this.title,
    this.onTap,
  });

  final String value;
  final String title;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        // height: 55,
        width: SizeUtils.width * 0.3,
        padding: const EdgeInsets.all(7),
        decoration: BoxDecoration(
          color: mypurple,
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              title,
              style: theme.textTheme.titleMedium
                  ?.copyWith(color: appTheme.whiteA700),
            ),
            myText(value, Colors.white, 15, FontWeight.w600, TextAlign.center),
          ],
        ),
      ),
    );
  }
}
