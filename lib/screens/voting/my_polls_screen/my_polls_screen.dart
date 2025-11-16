import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:repository/polls/active/active_polls_bloc.dart';
import 'package:repository/polls/active/active_polls_events.dart';
import 'package:repository/polls/all/all_polls_bloc.dart';
import 'package:repository/polls/all/all_polls_events.dart';
import 'package:repository/polls/ended/ended_polls_bloc.dart';
import 'package:repository/polls/ended/ended_polls_events.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/voting/create_poll.dart';

import '../../../widgets/admob_widget.dart';
import '../../../widgets/adverts_widget.dart';
import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/app_bar/appbar_trailing_image.dart';
import '../../auth/token_manager.dart';
import '../active_polls.dart';
import '../all_polls.dart';
import '../ended_polls.dart';

enum PollClass {
  all,
  active,
  ended,
}

class MyPollsScreen extends StatefulWidget {
  const MyPollsScreen({super.key});

  @override
  MyPollsScreenState createState() => MyPollsScreenState();
}

class MyPollsScreenState extends State<MyPollsScreen>
    with TickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  void getAllPolls() async {
    final allPollBloc = BlocProvider.of<AllPollsBloc>(context);
    final authToken = await TokenManager().getToken();
    allPollBloc.add(
      GetAllPolls(
        token: authToken!,
        isUserPolls: true,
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
    if (_tabController.index == 0) {
      getAllPolls();
    } else if (_tabController.index == 1) {
      getActivePolls();
    } else if (_tabController.index == 2) {
      getEndedPolls();
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        backgroundColor: appTheme.gray100,
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: SizeUtils.width,
          child: RefreshIndicator(
            onRefresh: _handleRefresh,
            color: Colors.white,
            backgroundColor: theme.primaryColor,
            child: ListView(
              padding: EdgeInsets.only(top: 11.v),
              children: [
                // MyBannerAdWidget(
                //   adSize: AdSize.largeBanner,
                // ),
                SizedBox(
                  height: 10.v,
                ),
                _buildTabBar(),
                SizedBox(
                  height: SizeUtils.height * 0.71,
                  child: TabBarView(
                    controller: _tabController,
                    children: const [
                      AllPollsScreen(
                        onView: true,
                      ),
                      ActivePollsScreen(
                        onView: true,
                      ),
                      EndedPollsScreen(
                        onView: true,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: GestureDetector(
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) {
                  return const CreatePollScreen();
                },
              ),
            );
          },
          child: CircleAvatar(
            backgroundColor: theme.colorScheme.primaryContainer,
            radius: 30.adaptSize,
            child: Icon(
              Icons.add,
              size: 30.adaptSize,
              color: Colors.white,
            ),
          ),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 37.h,
      leading: AppbarLeadingImage(
        onTap: () => Navigator.pop(context),
        imagePath: ImageConstant.imgArrowDown,
        margin: EdgeInsets.only(
          left: 13.h,
          top: 29.v,
          bottom: 14.v,
        ),
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "My polls",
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

  Widget _buildHeader(BuildContext context) {
    return SizedBox(
      height: 125.v,
      width: double.maxFinite,
      child: Stack(
        alignment: Alignment.bottomLeft,
        children: [
          Align(
            alignment: Alignment.topCenter,
            child: _buildHeaderImage(),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: _buildNavigationButton(),
          ),
          _buildTabBar(),
        ],
      ),
    );
  }

  Widget _buildHeaderImage() {
    return SizedBox(
      height: 58.v,
      width: 349.h,
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgEasterSales01v3,
            height: 58.v,
            width: 340.h,
            alignment: Alignment.center,
          ),
          CustomImageView(
            imagePath: ImageConstant.imgImages12,
            height: 58.v,
            width: 349.h,
            alignment: Alignment.center,
          ),
        ],
      ),
    );
  }

  Widget _buildNavigationButton() {
    return Container(
      height: 41.v,
      width: 35.h,
      margin: EdgeInsets.only(bottom: 27.v),
      padding: EdgeInsets.symmetric(
        horizontal: 4.h,
        vertical: 10.v,
      ),
      decoration: AppDecoration.outlineBlack.copyWith(
        borderRadius: BorderRadiusStyle.roundedBorder17,
      ),
      child: CustomImageView(
        imagePath: ImageConstant.imgArrowRight,
        height: 20.adaptSize,
        width: 20.adaptSize,
        alignment: Alignment.centerLeft,
      ),
    );
  }

  Widget _buildTabBar() {
    return TabBar(
      controller: _tabController,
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
