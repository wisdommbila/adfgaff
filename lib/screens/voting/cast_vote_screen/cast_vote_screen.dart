import 'package:appinio_swiper/appinio_swiper.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:twogeda/core/providers/poll_provider.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/voting/active_polls.dart';
import 'package:twogeda/screens/voting/all_polls.dart';
import 'package:twogeda/screens/voting/ended_polls.dart';
import 'package:twogeda/widgets/adverts_widget.dart';
import 'package:provider/provider.dart';
import 'package:repository/polls/polls.dart';
import 'package:shimmer/shimmer.dart';

import '../../../core/app_export.dart';
import '../../../widgets/admob_widget.dart';
import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/app_bar/appbar_trailing_image.dart';
import '../../auth/token_manager.dart';
import '../polls_widget/polls_widget.dart';

class CastVoteScreen extends StatefulWidget {
  const CastVoteScreen({super.key});

  @override
  CastVoteScreenState createState() => CastVoteScreenState();
}

class CastVoteScreenState extends State<CastVoteScreen>
    with TickerProviderStateMixin {
  TextEditingController searchController = TextEditingController();

  TextEditingController iconamoonshieldyesfillController =
      TextEditingController();

  late TabController tabviewController;

  @override
  void initState() {
    getSuggestedPolls();
    tabviewController = TabController(length: 3, vsync: this);
    super.initState();
  }

  void getSuggestedPolls() async {
    final pollBloc = BlocProvider.of<SuggestedPollsBloc>(context);
    final authToken = await TokenManager().getToken();
    pollBloc.add(GetSuggestedPolls(token: authToken!));
  }

  void getAllPolls() async {
    final allPollBloc = BlocProvider.of<AllPollsBloc>(context);
    final authToken = await TokenManager().getToken();
    allPollBloc.add(
      GetAllPolls(
        token: authToken!,
        isUserPolls: false,
      ),
    );
  }

  void getActivePolls() async {
    final activePollBloc = BlocProvider.of<ActivePollsBloc>(context);
    final authToken = await TokenManager().getToken();
    activePollBloc.add(GetActivePolls(token: authToken!));
  }

  void getEndedPolls() async {
    final endedPollBloc = BlocProvider.of<EndedPollsBloc>(context);
    final authToken = await TokenManager().getToken();
    endedPollBloc.add(GetEndedPolls(token: authToken!));
  }

  Future<void> _handleRefresh () async {
    getSuggestedPolls();
    if(tabviewController.index == 0) {
      getAllPolls();
    } else if (tabviewController.index == 1) {
      getActivePolls();
    } else if (tabviewController.index == 2) {
      getEndedPolls();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: appTheme.gray10001,
      appBar: _buildAppBar(context),
      body: SizedBox(
        width: SizeUtils.width,
        child:  RefreshIndicator(
          onRefresh: _handleRefresh,
          color: Colors.white,
          backgroundColor: theme.primaryColor,
          child: ListView(
            padding: EdgeInsets.only(top: 13.v),
            children: [
              // MyBannerAdWidget(
              //   adSize: AdSize.largeBanner,
              // ),
              SizedBox(height: 20.v),
              Padding(
                padding: EdgeInsets.only(left: 12.h),
                child: Text(
                  "Suggested polls",
                  style: CustomTextStyles.titleMediumBlack900,
                ),
              ),
              SizedBox(height: 14.v),
              SizedBox(
                height: SizeUtils.height * 0.32,
                child: BlocBuilder<SuggestedPollsBloc, SuggestedPollsState>(
                    builder: (context, state) {
                  if (state is SuggestedPollsFetchedState) {
                    final polls = state.polls.data;
                    SchedulerBinding.instance.addPostFrameCallback((frame) {
                      Provider.of<PollProvider>(context, listen: false)
                          .saveAllPolls(polls);
                    });
                    if (polls.isNotEmpty) {
                      return AppinioSwiper(
                        backgroundCardScale: 1,
                        loop: true,
                        backgroundCardOffset: const Offset(5, -5),
                        cardCount: polls.length,
                        cardBuilder: (BuildContext context, int index) {
                          return Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: PollsWidget(
                              polls: polls[index],
                              onView: false,
                              isSuggested: true,
                              showElevation: true,
                            ),
                          );
                        },
                      );
                    } else {
                      return CustomErrorWidget(
                        title: 'No votes available',
                        height: SizeUtils.height * 0.25,
                      );
                    }
                  } else if (state is SuggestedPollsErrorState) {
                    return Center(
                      child: Text(state.message),
                    );
                  } else {
                    return Padding(
                      padding: const EdgeInsets.all(10.0),
                      child: Shimmer.fromColors(
                        baseColor: theme.primaryColor,
                        highlightColor: Colors.white,
                        child: Container(
                          height: double.infinity,
                          width: double.infinity,
                          padding: EdgeInsets.all(8.0.adaptSize),
                          decoration: BoxDecoration(
                            color: appTheme.whiteA700,
                            borderRadius: BorderRadiusStyle.circleBorder20,
                          ),
                        ),
                      ),
                    );
                  }
                }),
              ),
              SizedBox(height: 10.v),
              _buildTabview(context),
              SizedBox(
                height: SizeUtils.height * 0.71,
                child: TabBarView(
                  controller: tabviewController,
                  children: const [
                    AllPollsScreen(
                      onView: false,
                    ),
                    ActivePollsScreen(
                      onView: false,
                    ),
                    EndedPollsScreen(
                      onView: false,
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

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 45.h,
      leading: AppbarLeadingImage(
        onTap: () => Navigator.pop(context),
        imagePath: ImageConstant.imgArrowDownBlack900,
        margin: EdgeInsets.only(
          left: 13.h,
          top: 25.v,
          bottom: 10.v,
        ),
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "Cast vote",
      ),
      actions: [
        AppbarTrailingImage(
          imagePath: ImageConstant.imgFrame236,
          margin: EdgeInsets.fromLTRB(13.h, 21.v, 13.h, 6.v),
        ),
      ],
      styleType: Style.bgOutline,
    );
  }

  /// Section Widget
  Widget _buildTabview(BuildContext context) {
    return TabBar(
      controller: tabviewController,
      isScrollable: true,
      labelColor: appTheme.gray10001,
      unselectedLabelColor: appTheme.black900,
      indicator: BoxDecoration(
        borderRadius: BorderRadius.circular(20.adaptSize),
        color: theme.primaryColor,
      ),
      tabAlignment: TabAlignment.center,
      indicatorSize: TabBarIndicatorSize.tab,
      dividerColor: Colors.white,
      //indicatorWeight: 150.h,
      //indicatorPadding: EdgeInsets.all(10.h),
      tabs: const [
        Tab(text: "All"),
        Tab(text: "Active"),
        Tab(text: "Ended"),
      ],
    );
  }
}
