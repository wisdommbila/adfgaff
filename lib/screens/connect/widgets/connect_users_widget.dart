import 'package:api/api.dart';
import 'package:api/models/connect/connect_user.dart';
import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:repository/connect/connect.dart';
import 'package:shimmer/shimmer.dart';
import '../../../core/providers/connect_provider.dart';
import '../../auth/token_manager.dart';

class ConnectUsersWidget extends StatefulWidget {
  const ConnectUsersWidget({super.key});

  @override
  State<ConnectUsersWidget> createState() => _ConnectUsersWidgetState();
}

class _ConnectUsersWidgetState extends State<ConnectUsersWidget> {
  @override
  void initState() {
    getConnectUsers();
    super.initState();
  }

  void getConnectUsers() async {
    final connectBloc = BlocProvider.of<ConnectBloc>(context);
    final authToken = await TokenManager().getToken();
    connectBloc.add(FetchNearbyUsers(
      token: authToken!,
    ));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ConnectBloc, ConnectState>(
      builder: (context, state) {
        if (state is NearbyUsersFetched) {
          SchedulerBinding.instance.addPostFrameCallback(
                (frame) {
              Provider.of<ConnectProvider>(context, listen: false)
                  .storeAllUsers(state.users.results);
            },
          );
          return Container(
            color: appTheme.whiteA700,
            height: MediaQuery.of(context).size.height,
            margin: EdgeInsets.symmetric(horizontal: 10),
            child: Consumer<ConnectProvider>(
              builder: (context, connectProvider, any) {
                final users = connectProvider.users;
                if (users.isNotEmpty) {
                  return AppinioSwiper(
                    backgroundCardScale: 0.92,
                    cardCount: connectProvider.users.length,
                    loop: true,
                    cardBuilder: (context, i) {
                      return _buildProfileCard(
                          context, users[i], connectProvider);
                    },
                  );
                } else {
                  return Center(
                    child: Text(
                      'No users nearby',
                      style: theme.textTheme.titleMedium,
                    ),
                  );
                }
              },
            ),
          );
        } else if (state is ConnectError) {
          return CustomErrorWidget(
            title: state.message,
            onRefresh: () {
              getConnectUsers();
            },
            refresh: true,
          );
        } else if (state is FetchingNearbyUsers) {
          return Shimmer.fromColors(
            baseColor: Colors.grey[200]!,
            highlightColor: Colors.white,
            child: Container(
              margin: EdgeInsets.symmetric(horizontal: 16.h, vertical: 20.v),
              height: MediaQuery.of(context).size.height * 0.75,
              width: double.infinity,
              decoration: BoxDecoration(
                color: appTheme.whiteA700,
                borderRadius: BorderRadius.circular(20.h),
              ),
            ),
          );
        } else {
          return const SizedBox();
        }
      },
    );
  }

  Widget _buildProfileCard(
      BuildContext context, ConnectUser user, ConnectProvider connectProvider) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20.h),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.15),
            blurRadius: 15,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.h),
        child: SingleChildScrollView(
          physics: const BouncingScrollPhysics(),
          child: Column(
            children: [
              // Main Image Section with overlaid info
              _buildMainImageSection(context, user, connectProvider),

              // Additional scrollable sections
              Container(
                color: appTheme.whiteA700,
                child: Column(
                  children: [
                    SizedBox(height: 20.v),

                    // Looking For Section
                    _buildLookingForSection(),

                    SizedBox(height: 16.v),

                    // My Interests Section
                    _buildMyInterestsSection(),

                    SizedBox(height: 16.v),

                    // Additional Photo
                    _buildAdditionalPhoto(user, connectProvider),

                    SizedBox(height: 16.v),

                    // Causes and Communities Section
                    _buildCausesSection(),

                    SizedBox(height: 16.v),

                    // Languages Section
                    _buildLanguagesSection(),

                    SizedBox(height: 16.v),

                    // Location Section
                    _buildLocationSection(user),

                    SizedBox(height: 16.v),

                    // Bio Section
                    _buildBioSection(),

                    SizedBox(height: 16.v),

                    // About Me Section
                    _buildAboutMeSection(),

                    SizedBox(height: 16.v),

                    // Looking For Section (repeated at bottom)
                    _buildLookingForBottomSection(),

                    SizedBox(height: 120.v), // Extra space for FAB - increased from 100.v
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMainImageSection(
      BuildContext context, ConnectUser user, ConnectProvider connectProvider) {
    return SizedBox(
      height: MediaQuery.of(context).size.height * 0.7,
      child: Stack(
        children: [
          // Background Image
          Positioned.fill(
            child: user.user.profile.coverImage != null &&
                !connectProvider.connectUsers[user.user.email]![
                'coverImageFailed']!
                ? CachedNetworkImage(
              imageUrl: user.user.profile.coverImage!,
              fit: BoxFit.cover,
              errorWidget: (context, url, error) {
                Provider.of<ConnectProvider>(context, listen: false)
                    .updateFailedCoverImage(user.user.email);
                return Image.asset(
                  ImageConstant.imgImage1,
                  fit: BoxFit.cover,
                );
              },
            )
                : Image.asset(
              ImageConstant.imgImage1,
              fit: BoxFit.cover,
            ),
          ),

          // Gradient Overlay
          Positioned.fill(
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withOpacity(0.4),
                    Colors.transparent,
                    Colors.transparent,
                    Colors.black.withOpacity(0.7),
                  ],
                  stops: const [0.0, 0.2, 0.5, 1.0],
                ),
              ),
            ),
          ),

          // Top Info
          Positioned(
            top: 20.v,
            left: 20.h,
            right: 70.h,
            child: _buildTopInfo(user),
          ),

          // Top Right Menu
          Positioned(
            top: 20.v,
            right: 20.h,
            child: Container(
              decoration: BoxDecoration(
                color: Colors.black.withOpacity(0.4),
                shape: BoxShape.circle,
              ),
              child: IconButton(
                icon:
                Icon(Icons.more_vert, color: appTheme.whiteA700, size: 24.h),
                onPressed: () {},
              ),
            ),
          ),

          // Bottom Info
          Positioned(
            bottom: 20.v,
            left: 20.h,
            right: 20.h,
            child: _buildBottomInfo(context, user),
          ),

          // Scroll Indicator
          Positioned(
            right: 10.h,
            top: MediaQuery.of(context).size.height * 0.35,
            child: Container(
              width: 4.h,
              height: 80.v,
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.5),
                borderRadius: BorderRadius.circular(2.h),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopInfo(ConnectUser user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              padding: EdgeInsets.all(3.h),
              decoration: BoxDecoration(
                color: Colors.blue,
                shape: BoxShape.circle,
              ),
              child: Icon(Icons.check, color: Colors.white, size: 16.h),
            ),
            SizedBox(width: 8.h),
            Flexible(
              child: Text(
                "${user.user.username.isNotEmpty ? user.user.username : 'Unknown'}, 26",
                style: theme.textTheme.headlineSmall!.copyWith(
                  color: appTheme.whiteA700,
                  fontWeight: FontWeight.bold,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ],
        ),
        SizedBox(height: 10.v),
        Container(
          padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.v),
          decoration: BoxDecoration(
            color: Colors.black.withOpacity(0.4),
            borderRadius: BorderRadius.circular(20.h),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(Icons.celebration, color: appTheme.whiteA700, size: 16.h),
              SizedBox(width: 6.h),
              Text(
                'Just joined',
                style: theme.textTheme.bodyMedium!
                    .copyWith(color: appTheme.whiteA700),
              ),
            ],
          ),
        ),
        SizedBox(height: 8.v),
        if (user.addresses.isNotEmpty)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 6.v),
            decoration: BoxDecoration(
              color: Colors.black.withOpacity(0.4),
              borderRadius: BorderRadius.circular(20.h),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.location_on, color: appTheme.whiteA700, size: 16.h),
                SizedBox(width: 6.h),
                Text(
                  user.addresses[0].city.isNotEmpty
                      ? user.addresses[0].city
                      : 'Ibadan',
                  style: theme.textTheme.bodyMedium!
                      .copyWith(color: appTheme.whiteA700),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildBottomInfo(BuildContext context, ConnectUser user) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          'About me',
          style: theme.textTheme.bodySmall!.copyWith(
            color: appTheme.whiteA700.withOpacity(0.8),
            fontWeight: FontWeight.w500,
          ),
        ),
        SizedBox(height: 8.v),
        Text(
          'Cancer queen',
          style: theme.textTheme.headlineSmall!.copyWith(
            color: appTheme.whiteA700,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // All other section builder methods remain the same...
  Widget _buildLookingForSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "I'm looking for",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Wrap(
            spacing: 10.h,
            runSpacing: 10.v,
            children: [
              _buildLookingChip(Icons.search, 'A long-term relationship'),
              _buildLookingChip(Icons.search, 'Fun, casual dates'),
              _buildSimpleTag('Ambition'),
              _buildSimpleTag('Kindness'),
              _buildSimpleTag('Loyalty'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMyInterestsSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My interests",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Wrap(
            spacing: 10.h,
            runSpacing: 10.v,
            children: [
              _buildInterestChip(Icons.directions_run, 'Dancing'),
              _buildInterestChip(Icons.landscape, 'Action & adventure'),
              _buildInterestChip(Icons.chat_bubble_outline, 'Deep chats'),
              _buildInterestChip(Icons.movie, 'Films'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildAdditionalPhoto(
      ConnectUser user, ConnectProvider connectProvider) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      height: 400.v,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.h)),
      child: Stack(
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(16.h),
            child: user.user.profile.coverImage != null &&
                !connectProvider.connectUsers[user.user.email]![
                'coverImageFailed']!
                ? CachedNetworkImage(
              imageUrl: user.user.profile.coverImage!,
              fit: BoxFit.cover,
              width: double.infinity,
              height: double.infinity,
              errorWidget: (context, url, error) {
                return Image.asset(ImageConstant.imgImage1,
                    fit: BoxFit.cover,
                    width: double.infinity,
                    height: double.infinity);
              },
            )
                : Image.asset(ImageConstant.imgImage1,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity),
          ),
          Positioned(
            bottom: 16.v,
            left: 16.h,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 10.v),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.9),
                borderRadius: BorderRadius.circular(20.h),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.favorite_border, size: 18.h, color: Colors.black),
                  SizedBox(width: 6.h),
                  Text('Compliment',
                      style: theme.textTheme.bodyMedium!
                          .copyWith(fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCausesSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My causes and communities",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Wrap(
            spacing: 10.h,
            runSpacing: 10.v,
            children: [
              _buildSimpleTag('Black Lives Matter'),
              _buildSimpleTag('Environmentalism'),
              _buildSimpleTag('Human rights'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLanguagesSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Languages",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Wrap(
            spacing: 10.h,
            runSpacing: 10.v,
            children: [
              _buildInterestChip(Icons.chat_bubble_outline, 'English'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLocationSection(ConnectUser user) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My location",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Row(
            children: [
              Icon(Icons.location_on, size: 24.h),
              SizedBox(width: 10.h),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Iwo, Osun',
                        style: theme.textTheme.bodyLarge!
                            .copyWith(fontWeight: FontWeight.w500)),
                    Text(
                        user.distance != null
                            ? '~${user.distance.toInt()} km away'
                            : '~48 km away',
                        style: theme.textTheme.bodyMedium!
                            .copyWith(color: Colors.grey[600])),
                  ],
                ),
              ),
            ],
          ),
          SizedBox(height: 16.v),
          Wrap(
            spacing: 10.h,
            runSpacing: 10.v,
            children: [
              _buildSimpleTag('Lives in Lagos'),
              _buildSimpleTag('From Ibadan'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBioSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "My bio",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Text(
            "Kind soul with a big smile. I love good food (fried rice is my weakness) and deep conversations. I'm here for something real, not just vibes honesty and kindness mean everything to me.",
            style: theme.textTheme.bodyMedium!
                .copyWith(height: 1.6, color: Colors.black87),
          ),
          SizedBox(height: 16.v),
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 10.v),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(25.h),
              border: Border.all(color: Colors.grey[400]!),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.favorite_border, size: 18.h),
                SizedBox(width: 8.h),
                Text('Compliment',
                    style: theme.textTheme.bodyMedium!
                        .copyWith(fontWeight: FontWeight.w500)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAboutMeSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "About me",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Wrap(
            spacing: 10.h,
            runSpacing: 10.v,
            children: [
              _buildSectionChip(Icons.straighten, '160 cm'),
              _buildSectionChip(Icons.fitness_center, 'Almost never'),
              _buildSectionChip(Icons.school, 'Undergraduate degree'),
              _buildSectionChip(Icons.wine_bar, 'No'),
              _buildSectionChip(Icons.smoke_free, 'No'),
              _buildSectionChip(Icons.wc, 'Woman'),
              _buildSectionChip(Icons.help_outline, 'Not sure'),
              _buildSectionChip(Icons.child_care, "Don't have kids"),
              _buildSectionChip(Icons.stars, 'Taurus'),
              _buildSectionChip(Icons.sentiment_satisfied, 'Christian'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLookingForBottomSection() {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.h),
      padding: EdgeInsets.all(20.h),
      decoration: BoxDecoration(
        color: Colors.grey[100],
        borderRadius: BorderRadius.circular(16.h),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "I'm looking for",
            style: theme.textTheme.titleLarge!.copyWith(
              fontWeight: FontWeight.w600,
              color: Colors.black,
            ),
          ),
          SizedBox(height: 16.v),
          Wrap(
            spacing: 10.h,
            runSpacing: 10.v,
            children: [
              _buildLookingChip(Icons.search, 'A long-term relationship'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildLookingChip(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.h, vertical: 10.v),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(25.h),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16.h, color: Colors.black87),
          SizedBox(width: 8.h),
          Text(label,
              style:
              theme.textTheme.bodyMedium!.copyWith(color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildInterestChip(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.h, vertical: 10.v),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(25.h),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16.h, color: Colors.black87),
          SizedBox(width: 8.h),
          Text(label,
              style:
              theme.textTheme.bodyMedium!.copyWith(color: Colors.black87)),
        ],
      ),
    );
  }

  Widget _buildSimpleTag(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.h, vertical: 10.v),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(25.h),
      ),
      child: Text(label,
          style: theme.textTheme.bodyMedium!.copyWith(color: Colors.black87)),
    );
  }

  Widget _buildSectionChip(IconData icon, String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 14.h, vertical: 10.v),
      decoration: BoxDecoration(
        color: Colors.grey[300],
        borderRadius: BorderRadius.circular(25.h),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 16.h, color: Colors.black87),
          SizedBox(width: 8.h),
          Text(label,
              style:
              theme.textTheme.bodyMedium!.copyWith(color: Colors.black87)),
        ],
      ),
    );
  }
}

/// Formats a [UserAddress] object into a readable address string.
String formatAddress(UserAddress address) {
  String formattedAddress = '';
  if (address.streetAddress.isNotEmpty) {
    formattedAddress = address.streetAddress;
  }
  if (address.city.isNotEmpty) {
    formattedAddress += ' ${address.city} ';
  }
  if (address.state.isNotEmpty) {
    formattedAddress += '${address.state}, ';
  }
  formattedAddress += address.country;
  return formattedAddress;
}