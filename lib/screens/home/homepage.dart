import 'dart:convert';
import 'dart:async';
import 'dart:developer';

import 'package:api/api.dart';
import 'package:api/models/home/post/file_post_model.dart';
import 'package:api/models/home/post/files.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:get/get.dart';
import 'package:repository/search/bloc/search_bloc.dart';
import 'package:repository/search/search_repository.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:flutter/material.dart' hide CarouselController;
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/APIServices/notification_service.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/post_provider.dart';
import 'package:twogeda/core/utils/adverts.dart';
import 'package:twogeda/screens/auth/login.dart';
import 'package:twogeda/screens/home/notification_screen.dart';
import 'package:twogeda/screens/home/widget/home_shimmers.dart';
import 'package:twogeda/screens/home/widget/job_widget.dart';
import 'package:twogeda/screens/home/widget/music_carousel_widget.dart';
import 'package:twogeda/screens/voting/promote_poll_bottomsheet/promote_poll_bottomsheet.dart';
import 'package:twogeda/utils/mytext.dart';
import 'package:twogeda/widgets/admob_widget.dart';
import 'package:provider/provider.dart';
import 'package:repository/home/home.dart';

import '../../APIServices/location_service.dart';
import '../../local_data/shared_pref.dart';
import '../../utils/webview_page.dart';
import '../../widgets/custom_text_form_field.dart';
import '../../widgets/custom_ticket_widget.dart';
import '../../widgets/custom_toast.dart';
import '../auth/token_manager.dart';
import '../chats/bloc/chat_bloc.dart';
import '../chats/bloc/chat_event.dart';
import '../chats/bloc/chat_states.dart';
import 'create_post.dart';
import 'search_page.dart';
import 'widget/error_widget.dart';
import 'widget/lifestyle_row.dart';
import 'widget/mock_data.dart';
import 'widget/post_card.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with WidgetsBindingObserver {
  final ScrollController _scrollController = ScrollController();
  String authToken = '';
  int userId = 0;
  bool isLoading = false;
  int _currentFeedPage = 1;
  int _currentJobPage = 1;
  bool _isLoadingMore = false;

  // Add location servicex
  final LocationService _locationService = LocationService();
  Position? _lastKnownLocation;

  final List<String> _categories = [
    'All posts',
    'Image',
    'Video',
    'Music',
    'voice note',
    'File',
    'Jobs',
  ];

  final editTextController = TextEditingController();
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    getUserToken();
    getUserId();
    // updateToken();

    Future.delayed(Duration(seconds: 2), () {
      SchedulerBinding.instance.addPostFrameCallback((timeStamp) async {
        String token = await NotificationService.getDeviceToken();
        print(token);
        print("KING SG");
        if (_selectedIndex == 0) {
          getHomeFeeds();
        }
        showAdvert();

        _initializeChatService();

        // Initialize location tracking
        // _initializeLocationTracking();

        WidgetsBinding.instance.addObserver(this);
        _startAutoRefresh();
      });
    });

    _scrollController.addListener(_onScroll);
  }

  // Add this new method to initialize location tracking
  void _initializeLocationTracking() async {
    if (authToken.isEmpty) {
      log("Cannot start location tracking - no auth token");
      return;
    }

    // Request initial location
    final position = await _locationService.getCurrentLocation();
    if (position != null) {
      setState(() {
        _lastKnownLocation = position;
      });
      await _locationService.updateLocationOnServer(
        authToken,
        position.latitude,
        position.longitude,
      );
    }

    // Start periodic location tracking (every 5 minutes)
    _locationService.startLocationTracking(
      token: authToken,
      interval: Duration(minutes: 5), // Adjust interval as needed
      onLocationUpdate: (position) {
        if (!mounted) return;
        setState(() {
          _lastKnownLocation = position;
        });
        log("Location updated: ${position.latitude}, ${position.longitude}");
      },
      onError: (error) {
        log("Location tracking error: $error");
      },
    );

    log("Location tracking initialized");
  }

  Timer? _autoRefreshTimer;

  void _initializeChatService() {
    if (authToken.isNotEmpty && userId != 0) {
      try {
        final chatBloc = BlocProvider.of<ChatBloc>(context, listen: false);
        chatBloc.add(ChatInitializeEvent(
          userId: userId,
          jwtToken: authToken,
        ));

        print("Chat service initialized for user $userId");
      } catch (e) {
        print("Error initializing chat service: $e");
      }
    } else {
      print(
          "Cannot initialize chat - missing credentials: token=${authToken.isNotEmpty}, userId=$userId");
    }
  }

  void _startAutoRefresh() {
    _autoRefreshTimer?.cancel();
    _autoRefreshTimer = Timer.periodic(Duration(minutes: 2), (_) {
      if (!mounted) return;
      getHomeFeeds();
      log("Auto refresh triggered");
    });
  }

  void _stopAutoRefresh() {
    _autoRefreshTimer?.cancel();
  }

  void getUserToken() async {
    final token = await TokenManager().getToken();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;
      setState(() {
        authToken = token!;
      });

      // updateToken();
    });


  }

  void getUserId() async {
    final encodedUser = await TokenManager().getUserInfo();
    final decodedUser = jsonDecode(encodedUser ?? '');
    final ProfileInfo user = ProfileInfo.fromJson(decodedUser);
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;
      setState(() {
        userId = user.id;
      });
    });
  }

  Future<void> getHomeFeeds([String? filter]) async {
    if (!mounted) return;
    final homeBloc = BlocProvider.of<HomeBloc>(context);
    _currentFeedPage = 1;
    setState(() {
      _isLoadingMore = false;
    });
    print("GET TOKEN $authToken");
    homeBloc.add(GetHomeFeeds(token: authToken, filter: filter, page: 1));
  }

  Future<void> loadMoreHomeFeeds([String? filter]) async {
    if (!mounted) return;
    if (filter != null) return;
    final homeBloc = BlocProvider.of<HomeBloc>(context);
    setState(() {
      _isLoadingMore = true;
    });
    _currentFeedPage++;
    print("Loading more feeds: page=$_currentFeedPage, filter=$filter");
    homeBloc.add(LoadMoreHomeFeeds(
        token: authToken, filter: null, page: _currentFeedPage));
  }

  Future<void> updateToken() async {
    String? token = await TokenManager().getFCMToken();

    print("FCM KEYYYYYY $token");
    if (!mounted) return;
    final homeBloc = BlocProvider.of<HomeBloc>(context);

    Map<String, dynamic> data = <String, dynamic>{};
    data = {"device_token": token};

    print("GET TOKEN $authToken");
    homeBloc.add(UpdateToken(token: authToken, data: data));
  }

  Future<void> getJobPosts() async {
    if (authToken.isEmpty && !mounted) return;
    final homeBloc = BlocProvider.of<HomeBloc>(context);
    _currentJobPage = 1;
    setState(() {
      _isLoadingMore = false;
    });
    homeBloc.add(GetJobPosts(token: authToken, page: 1));
  }

  Future<void> loadMoreJobPosts() async {
    if (!mounted) return;
    final homeBloc = BlocProvider.of<HomeBloc>(context);
    setState(() {
      _isLoadingMore = true;
    });
    _currentJobPage++;
    print("Loading more jobs: page=$_currentJobPage");
    homeBloc.add(LoadMoreJobPosts(token: authToken, page: _currentJobPage));
  }

  void _onScroll() {
    if (_scrollController.position.pixels >=
        _scrollController.position.maxScrollExtent - 200) {
      print(
          "Scroll trigger: index=$_selectedIndex, isLoadingMore=$_isLoadingMore");
      final homeBloc = BlocProvider.of<HomeBloc>(context);
      final state = homeBloc.state;

      if (_isLoadingMore ||
          state is HomeMaxFeedsReached ||
          state is JobMaxPostsReached) {
        print("Max reached or already loading, no more loading");
        return;
      }

      if (_selectedIndex == 0) {
        loadMoreHomeFeeds();
      } else if (_selectedIndex == 6) {
        loadMoreJobPosts();
      }
    }
  }

  CarouselSliderController buttonCarouselController =
      CarouselSliderController();

  void showAdvert() {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.transparent,
      useSafeArea: false,
      builder: (context) {
        return Scaffold(
          backgroundColor: Colors.transparent,
          body: Container(
            width: double.infinity,
            height: double.infinity,
            decoration: const BoxDecoration(
              image: DecorationImage(
                image: AssetImage(
                  Adverts.homeAdvert,
                ),
                fit: BoxFit.fill,
              ),
            ),
            child: SafeArea(
              child: Stack(
                children: [
                  Positioned(
                    top: 20,
                    right: 20,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.black.withOpacity(0.5),
                        shape: BoxShape.circle,
                      ),
                      child: IconButton(
                        onPressed: () => Navigator.pop(context),
                        icon: const Icon(
                          Icons.close,
                          color: Colors.white,
                          size: 24,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Future<void> _handleRefresh() async {
    if (!mounted) return;
    if (_selectedIndex == 0) {
      await getHomeFeeds();
    } else if (_selectedIndex == 4) {
      const String filter = 'voice_note';
      await getHomeFeeds(filter);
    } else if (_selectedIndex == 6) {
      await getJobPosts();
    } else {
      await getHomeFeeds(_categories[_selectedIndex].toLowerCase());
    }
  }

  // Update the didChangeAppLifecycleState method
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    super.didChangeAppLifecycleState(state);
    log("App Lifecycle State: $state");

    if (state == AppLifecycleState.resumed) {
      _startAutoRefresh();

      // Restart location tracking when app resumes
      if (authToken.isNotEmpty) {
        // if (!_locationService.isTracking) {
        //   _initializeLocationTracking();
        // }
      }

      if (authToken.isNotEmpty && userId != 0) {
        try {
          final chatBloc = BlocProvider.of<ChatBloc>(context, listen: false);
          if (chatBloc.state is! ChatConnectedState) {
            _initializeChatService();
          }
        } catch (e) {
          log("Error reconnecting chat on app resume: $e");
        }
      }
      log("App Resumed");
    } else if (state == AppLifecycleState.paused ||
        state == AppLifecycleState.inactive) {
      _stopAutoRefresh();

      // Stop location tracking when app is paused to save battery
      // _locationService.stopLocationTracking();

      log("App Paused or inactive");
    }
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ChatBloc, ChatState>(
      listener: (context, chatState) {
        if (chatState is ChatConnectedState) {
          log("Chat connected successfully");
        } else if (chatState is ChatErrorState) {
          log("Chat connection failed: ${chatState.error}");
        } else if (chatState is ChatDisconnectedState) {
          log("Chat disconnected");
        }
      },
      child: ModalProgressHUD(
        inAsyncCall: isLoading,
        progressIndicator: CircularProgressIndicator(
          color: theme.primaryColor,
        ),
        child: Scaffold(
          backgroundColor: appTheme.gray100,
          appBar: AppBar(
            scrolledUnderElevation: 5,
            leading: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Image.asset(purpleIcon),
            ),
            backgroundColor: Colors.white,
            actions: [
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => BlocProvider(
                        create: (_) => SearchBloc(SearchRepository()),
                        child: const SearchPage(),
                      ),
                    ),
                  );
                },
                icon: const Icon(
                  Icons.search_outlined,
                  color: Colors.black,
                ),
              ),
              IconButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const NotificationScreen(),
                    ),
                  );
                },
                icon: Stack(
                  children: [
                    const Icon(
                      Icons.notifications_outlined,
                      color: Colors.black,
                    ),
                    Positioned(
                      right: 0,
                      top: 0,
                      child: Container(
                        width: 12,
                        height: 12,
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          body: BlocListener<PostBloc, PostStates>(
            listenWhen: (prev, current) {
              return isLoading;
            },
            listener: (context, state) async {
              if (state is PostCreatedState) {
                if (!mounted) return;
                setState(() {
                  isLoading = false;
                });
                showToast(context, state.post.message);
              } else if (state is PostRequestCompleted) {
                if (!mounted) return;
                setState(() {
                  isLoading = false;
                });
                if (state.data != null) {
                  final success = await Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => WebViewPage(
                        paymentUrl: state.data!['payment_url'],
                      ),
                    ),
                  );
                  if (!mounted) return;
                  if (success) {
                    if (context.mounted) showToast(context, 'Post promoted');
                  } else {
                    if (context.mounted) {
                      showToast(context, 'Failed to promote post');
                    }
                  }
                } else {
                  showToast(context, state.message);
                }
              } else if (state is PostFailure) {
                if (kDebugMode) {
                  print('error happened');
                }
                if (!mounted) return;
                setState(() {
                  isLoading = false;
                });
                showToast(context, state.message, true);
              }
            },
            child: Container(
              color: appTheme.gray100,
              child: RefreshIndicator(
                onRefresh: _handleRefresh,
                color: Colors.white,
                backgroundColor: theme.primaryColor,
                child: BlocBuilder<HomeBloc, HomeStates>(
                  builder: (context, state) {
                    if (state is HomeInitial || state is HomeLoading) {
                      return _buildShimmerContent();
                    }

                    return _buildMainContent(state);
                  },
                ),
              ),
            ),
          ),
          floatingActionButton: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              FloatingActionButton(
                heroTag: null,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(100.h),
                ),
                onPressed: () async {
                  final result = await Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => const PostCreationScreen(),
                    ),
                  );
                  if (!mounted) return;

                  if (result != null && result) {
                    if (!mounted) return;
                    _handleRefresh();
                  }
                },
                backgroundColor: const Color(0xff4e0ca2),
                child: const Icon(
                  Icons.add,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildShimmerContent() {
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        SliverToBoxAdapter(
          child: Column(
            children: [
              // const ExchangeRateTicker(
              //   exchangeRates: [
              //     'Today\'s rates 🪙 Ojaja coin  1 0NC - \$0.0001',
              //     '🪙 Lord coin  1 LDC - \$0.0001'
              //   ],
              // ),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: appTheme.gray300),
                  ),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    const LifestyleRow(),
                    SizedBox(
                      height: 10,
                      child: Divider(
                        color: appTheme.gray300,
                        thickness: 1,
                      ),
                    ),
                    SizedBox(height: 5),
                    _buildCategorySelector(),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              const SizedBox(height: 7),
            ],
          ),
        ),
        SliverToBoxAdapter(
          child: Container(
            color: Colors.white,
            child: const HomeShimmers(),
          ),
        ),
      ],
    );
  }

  Widget _buildMainContent(HomeStates state) {
    return CustomScrollView(
      controller: _scrollController,
      slivers: [
        // Header section with categories
        SliverToBoxAdapter(
          child: Column(
            children: [
              // const ExchangeRateTicker(
              //   exchangeRates: [
              //     'Today\'s rates 🪙 Ojaja coin  1 0NC - \$0.0001',
              //     '🪙 Lord coin  1 LDC - \$0.0001'
              //   ],
              // ),
              Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: appTheme.gray300),
                  ),
                  color: Colors.white,
                ),
                child: Column(
                  children: [
                    const LifestyleRow(),
                    SizedBox(
                      height: 10,
                      child: Divider(
                        color: appTheme.gray300,
                        thickness: 1,
                      ),
                    ),
                    SizedBox(height: 5),
                    _buildCategorySelector(),
                    const SizedBox(height: 10),
                  ],
                ),
              ),
              const SizedBox(height: 7),
            ],
          ),
        ),

        // Main content
        if (state is HomeFeedsFetched ||
            state is HomeMoreFeedsLoaded ||
            state is HomeMaxFeedsReached)
          _buildFeedContent(state)
        else if (state is JobPostsFetched ||
            state is JobMorePostsLoaded ||
            state is JobMaxPostsReached)
          _buildJobContent(state)
        else if (state is HomeFailure)
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              child: _handleFailureState(state),
            ),
          )
        else
          SliverToBoxAdapter(
            child: Container(
              color: Colors.white,
              child: CustomErrorWidget(title: "An unexpected error occurred"),
            ),
          ),
      ],
    );
  }

  Widget _buildCategorySelector() {
    return Container(
      // padding: EdgeInsets.symmetric(horizontal: 10.h),
      height: 35,
      child: ListView.builder(
        padding: EdgeInsets.zero,
        scrollDirection: Axis.horizontal,
        itemCount: _categories.length,
        itemBuilder: (_, index) => GestureDetector(
          onTap: () {
            if (!mounted) return;
            setState(() {
              _selectedIndex = index;
            });
            if (index == 0) {

              getHomeFeeds();
            } else if (index == 4) {
              const String filter = 'voice_note';
              getHomeFeeds(filter);
            } else if (index == 6) {
              getJobPosts();
            } else {
              getHomeFeeds(_categories[index].toLowerCase());
            }
          },
          child: selectedCategory(
            _categories[index],
            _selectedIndex == index ? mypurple : Colors.white,
          ),
        ),
      ),
    );
  }

  Widget _buildFeedContent(HomeStates state) {
    final feeds = state is HomeFeedsFetched
        ? state.feeds
        : state is HomeMoreFeedsLoaded
            ? (state as HomeMoreFeedsLoaded).allFeeds
            : (state as HomeMaxFeedsReached).allFeeds;

    if (feeds.isEmpty) {
      return SliverToBoxAdapter(
        child: Container(
          color: Colors.white,
          child: CustomErrorWidget(title: 'No posts available'),
        ),
      );
    }

    if (_selectedIndex != 0) {
      // Non-main feed categories
      List<PostModel> posts = List.generate(feeds.length, (index) {
        FilePostModel filePost = feeds[index];
        return PostModel(
          id: filePost.postId,
          textContent: '',
          files: [
            Files(
              fileFormatType: filePost.fileFormatType,
              postId: filePost.postId,
              fileId: filePost.fileId,
              file: filePost.file,
              fileType: filePost.fileType,
            )
          ],
          location: '',
          hashtags: filePost.hashtags,
          taggedUsers: filePost.taggedUsers,
          userReactions: filePost.userReactions,
          reaction: filePost.reaction,
          isBusinessPost: false,
          isPersonalPost: false,
          isRepost: false,
          isJobPost: false,
          totalCommentCount: filePost.totalCommentCount,
          user: filePost.user,
          createdAt: '',
          postUrl: filePost.postUrl,
        );
      });

      SchedulerBinding.instance.addPostFrameCallback((frame) {
        Provider.of<PostProvider>(context, listen: false)
            .addAllPosts(posts, userId);
      });

      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index < posts.length) {
              return _buildPostCard(posts[index]);
            } else if (_isLoadingMore && state is! HomeMaxFeedsReached) {
              return const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(child: CircularProgressIndicator()),
              );
            } else if (state is HomeMaxFeedsReached) {
              return const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(child: Text('No more posts to load')),
              );
            }
            return null;
          },
          childCount: posts.length + 1,
        ),
      );
    } else {
      // Main feed with mixed content
      List<Music> musics = feeds.whereType<Music>().toList();
      List<PostModel> posts = feeds.whereType<PostModel>().toList();

      SchedulerBinding.instance.addPostFrameCallback((frame) {
        Provider.of<PostProvider>(context, listen: false)
            .addAllPosts(posts, userId);
      });

      List<Widget> feedItems = [];

      for (int i = 0; i < posts.length; i++) {
        feedItems.add(_buildPostCard(posts[i]));

        // Add special widgets at specific positions
        if (i == 1) {
          feedItems.add(MusicCardsWidget().paddingSymmetric(horizontal: 15));
        } else if (i == 2) {
          feedItems.add(EventCardsWidget().paddingSymmetric(horizontal: 15));
        } else if (i == 5) {
          feedItems.add(
              PeopleYouMayKnowCard(users: MockFeedData.getPeopleYouMayKnow())
                  .paddingSymmetric(horizontal: 15));
        } else if (i == 7) {
          feedItems.add(PollCard(poll: MockFeedData.getSamplePoll())
              .paddingSymmetric(horizontal: 15));
        } else if (i == 9) {
          feedItems.add(MovieCardsWidget().paddingSymmetric(horizontal: 15));
        } else if (i == 11) {
          feedItems.add(BusinessRecommendationsCard(
                  businesses: MockFeedData.getBusinesses())
              .paddingSymmetric(horizontal: 15));
        } else if (i == 13 && musics.isNotEmpty) {
          feedItems.add(MusicCarouselWidget(musics: musics)
              .paddingSymmetric(horizontal: 15));
        }
      }

      return SliverList(
        delegate: SliverChildBuilderDelegate(
          (context, index) {
            if (index < feedItems.length) {
              return Container(
                color: Colors.white,
                child: feedItems[index],
              );
            } else if (_isLoadingMore && state is! HomeMaxFeedsReached) {
              return Container(
                color: Colors.white,
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(child: CircularProgressIndicator()),
                ),
              );
            } else if (state is HomeMaxFeedsReached) {
              return Container(
                color: Colors.white,
                child: const Padding(
                  padding: EdgeInsets.all(8.0),
                  child: Center(child: Text('No more posts to load')),
                ),
              );
            }
            return null;
          },
          childCount: feedItems.length + 1,
        ),
      );
    }
  }

  Widget _buildJobContent(HomeStates state) {
    final posts = state is JobPostsFetched
        ? state.posts
        : state is JobMorePostsLoaded
            ? (state as JobMorePostsLoaded).allPosts
            : (state as JobMaxPostsReached).allPosts;

    return SliverList(
      delegate: SliverChildBuilderDelegate(
        (context, index) {
          if (index < posts.length) {
            return Container(
              color: Colors.white,
              child: JobWidget(
                jobPost: posts[index],
                onApply: () {
                  if (!mounted) return;
                  setState(() {
                    isLoading = true;
                  });
                },
              ),
            );
          } else if (_isLoadingMore && state is! JobMaxPostsReached) {
            return Container(
              color: Colors.white,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(child: CircularProgressIndicator()),
              ),
            );
          } else if (state is JobMaxPostsReached) {
            return Container(
              color: Colors.white,
              child: const Padding(
                padding: EdgeInsets.all(8.0),
                child: Center(child: Text('No more jobs to load')),
              ),
            );
          }
          return null;
        },
        childCount: posts.length + 1,
      ),
    );
  }

  Widget _buildPostCard(PostModel post) {
    final actualPost = post.isRepost ? post.repost! : post;
    final createdAt = actualPost.createdAt.isNotEmpty
        ? DateTime.parse(actualPost.createdAt)
        : DateTime.now();
    final time = timeago.format(createdAt);
    final repostTime =
        post.isRepost ? timeago.format(DateTime.parse(post.createdAt)) : '';

    return Container(
      color: Colors.white,
      child: PostCard(
        post: post,
        time: time,
        repostTime: repostTime,
        onSave: () async {
          _handleSavePost(post);
        },
        onPromote: () {
          modalBottomWidget(context, post);
        },
        onEdit: () async {
          _showEditDialog(context, post);
        },
        onDelete: () async {
          _deletePost(context, post.id.toString());
        },
      ),
    );
  }

  Widget _handleFailureState(HomeFailure state) {
    if (state.message == 'Given token not valid for any token type') {
      Navigator.pushAndRemoveUntil(
        context,
        MaterialPageRoute(
          builder: (context) => const LoginPage(),
        ),
        (Route<dynamic> route) => false,
      );
    }
    return CustomErrorWidget(title: state.message);
  }

  void _handleSavePost(PostModel post) async {
    if (!mounted) return;
    setState(() {
      isLoading = true;
    });

    final postBloc = BlocProvider.of<PostBloc>(context);
    postBloc.add(SavePost(
      token: authToken,
      postId: post.id.toString(),
    ));
  }

  Future<void> _deletePost(BuildContext context, String postId) async {
    final postBloc = BlocProvider.of<PostBloc>(context);

    postBloc.add(
      DeletePost(
        token: authToken,
        postId: postId,
      ),
    );

    showToast(
      context,
      'Post deleted successfully',
      false,
    );
  }

  Future<void> _showEditDialog(BuildContext context, PostModel post) async {
    final TextEditingController editController = TextEditingController();
    editController.text = post.textContent;

    return showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: const Text('Edit Post'),
          content: CustomTextFormField(
            controller: editController,
            hintText: 'Edit your post content',
            maxLines: 5,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () async {
                final textContent = editController.text.trim();
                if (textContent.isEmpty) {
                  if (context.mounted) {
                    showToast(
                      context,
                      'Post content cannot be empty',
                      true,
                    );
                  }
                  return;
                }

                Navigator.of(context).pop();
                _editPost(context, post, textContent);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  Future<void> _editPost(
      BuildContext context, PostModel post, String editedContent) async {
    if (editedContent.isEmpty) {
      if (context.mounted) {
        showToast(
          context,
          'Post content cannot be empty',
          true,
        );
      }
      return;
    }
    final postBloc = BlocProvider.of<PostBloc>(context);

    final Map<String, dynamic> data = {
      'text_content': editedContent,
    };

    postBloc.add(
      EditPost(
        token: authToken,
        postId: post.id.toString(),
        data: data,
      ),
    );
  }

  Future modalBottomWidget(BuildContext context, PostModel post) {
    return showModalBottomSheet(
        context: context,
        builder: (context) {
          return StatefulBuilder(builder: (context, setNewState) {
            return PromotionBottomSheet(
              title: 'Amplify Your Reach!',
              description:
                  'Promote your post and expand your audience effortlessly with our powerful promotion tool',
              postId: post.id,
              onSend: () {
                if (!mounted) return;
                setState(() {
                  isLoading = true;
                });
                Navigator.pop(context);
              },
            );
          });
        });
  }

  // Update the dispose method
  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    _stopAutoRefresh();

    // Dispose location service
    _locationService.dispose();

    try {
      final chatBloc = BlocProvider.of<ChatBloc>(context, listen: false);
      chatBloc.add(ChatDisconnectEvent());
      log("Chat service disconnected");
    } catch (e) {
      log("Error disconnecting chat service: $e");
    }

    super.dispose();
  }

  // Optional: Add a method to manually update location
  Future<void> _manualLocationUpdate() async {
    if (authToken.isEmpty) return;

    final position = await _locationService.getCurrentLocation();
    if (position != null) {
      setState(() {
        _lastKnownLocation = position;
      });

      final success = await _locationService.updateLocationOnServer(
        authToken,
        position.latitude,
        position.longitude,
      );

      if (mounted) {
        showToast(
          context,
          success ? 'Location updated' : 'Failed to update location',
          !success,
        );
      }
    }
  }
}

// ExchangeRateTicker widget
class ExchangeRateTicker extends StatefulWidget {
  final List<String> exchangeRates;

  const ExchangeRateTicker({
    Key? key,
    required this.exchangeRates,
  }) : super(key: key);

  @override
  State<ExchangeRateTicker> createState() => _ExchangeRateTickerState();
}

class _ExchangeRateTickerState extends State<ExchangeRateTicker>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<Offset> _animation;
  int currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(seconds: 10),
      vsync: this,
    );

    _animation = Tween<Offset>(
      begin: const Offset(1.0, 0.0),
      end: const Offset(-1.0, 0.0),
    ).animate(CurvedAnimation(
      parent: _animationController,
      curve: Curves.linear,
    ));

    _animationController.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        setState(() {
          currentIndex = (currentIndex + 1) % widget.exchangeRates.length;
        });
        _animationController.reset();
        _animationController.forward();
      }
    });

    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 35,
      color: Colors.purple.shade50,
      child: ClipRect(
        child: AnimatedBuilder(
          animation: _animation,
          builder: (context, child) {
            return SlideTransition(
              position: _animation,
              child: Container(
                width: double.infinity,
                alignment: Alignment.center,
                child: Text(
                  widget.exchangeRates[currentIndex],
                  style: TextStyle(
                    color: Colors.purple.shade700,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                  textAlign: TextAlign.center,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class CoinsRow extends StatelessWidget {
  const CoinsRow({
    super.key,
    required this.isLordCoin,
  });

  final bool isLordCoin;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CustomImageView(
          imagePath: isLordCoin
              ? ImageConstant.imgLordCoinFront
              : ImageConstant.imgOoniCoinF1,
        ),
        Text(
          isLordCoin ? 'Lord coin' : 'Ooni coin',
          style: theme.textTheme.titleMedium,
        ),
      ],
    );
  }
}

Widget movieCard(BuildContext context) {
  final size = MediaQuery.of(context).size;
  return ConstrainedBox(
    constraints: BoxConstraints(
      maxHeight: size.height * 0.35,
      minHeight: 200,
    ),
    child: Container(
      width: size.width * 0.5,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: Colors.blue,
      ),
      child: Column(
        children: [
          const Spacer(),
          Padding(
            padding:
                const EdgeInsets.symmetric(horizontal: 10).copyWith(bottom: 10),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    myText(
                      'Drive in Theatre',
                      Colors.white,
                      15,
                      FontWeight.w500,
                      TextAlign.center,
                    ),
                    const SizedBox(height: 3),
                    myText(
                      'Action [2022]',
                      Colors.black,
                      13,
                      FontWeight.w300,
                      TextAlign.center,
                    ),
                  ],
                ),
                const Icon(
                  Icons.more_vert,
                  color: Colors.white,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget ticketCard(BuildContext context) {
  final size = MediaQuery.of(context).size;
  return ConstrainedBox(
    constraints: BoxConstraints(
      maxHeight: size.height * 0.33,
      minHeight: 180,
    ),
    child: Container(
      width: size.width * 0.65,
      decoration: BoxDecoration(
          color: Colors.white, borderRadius: BorderRadius.circular(15)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Stack(
            children: [
              ClipRRect(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(15),
                    topRight: Radius.circular(15)),
                child: Image.asset(
                  banner3,
                  width: size.width * 0.65,
                  height: size.height * 0.16,
                  fit: BoxFit.cover,
                ),
              ),
              Positioned(
                top: 10,
                left: 10,
                right: 10,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(3),
                      decoration: BoxDecoration(
                          color: mypurple,
                          borderRadius: BorderRadius.circular(3)),
                      child: myText('Live event', Colors.white, 13,
                          FontWeight.w300, TextAlign.center),
                    ),
                    Image.asset(
                      whiteIcon,
                      height: 30,
                      width: 30,
                    ),
                  ],
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                myText('Meta app unveil', Colors.black, 18, FontWeight.bold,
                    TextAlign.center),
                myText('Thur,17 Aug 2023-Eko Hotel...', Colors.black, 14,
                    FontWeight.w200, TextAlign.center),
                SizedBox(
                  height: size.height * 0.02,
                ),
                Center(
                  child: Container(
                    height: 43,
                    width: 110,
                    decoration: BoxDecoration(
                        color: mypurple,
                        borderRadius: BorderRadius.circular(10)),
                    child: Center(
                      child: myText('Get ticket', Colors.white, 15,
                          FontWeight.w200, TextAlign.center),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}

Widget musicPoster(BuildContext context) {
  final size = MediaQuery.of(context).size;
  return ConstrainedBox(
    constraints: BoxConstraints(
      maxHeight: size.height * 0.25,
      minHeight: 150,
    ),
    child: Container(
      padding: const EdgeInsets.all(5),
      width: size.width * 0.45,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(5),
            child: Image.asset(
              music,
              width: size.width * 0.45,
              height: size.height * 0.14,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 3),
          myText('Time to party', Colors.black, 15, FontWeight.w500,
              TextAlign.center),
          const SizedBox(height: 3),
          myText('Alan walker', Colors.black, 13, FontWeight.w300,
              TextAlign.center),
        ],
      ),
    ),
  );
}

Widget selectedCategory(String name, Color color) => Container(
      width: 90,
      padding: const EdgeInsets.only(top: 0, left: 5, right: 5, bottom: 3),
      decoration:
          BoxDecoration(color: color, borderRadius: BorderRadius.circular(23)),
      child: Center(
        child: Text(
          name,
          textAlign: TextAlign.center,
          style: theme.textTheme.titleMedium!.copyWith(
            color: color == mypurple ? Colors.white : Colors.black,
            fontWeight: FontWeight.w400,
          ),
        ),
      ),
    );
