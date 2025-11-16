import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:provider/provider.dart';
import 'package:repository/polls/polls.dart';
import 'package:shimmer/shimmer.dart';
import 'package:twogeda/screens/voting/polls_widget/polls_widget.dart';
import '../../../core/app_export.dart';
import '../../core/providers/poll_provider.dart';

class AllPollsScreen extends StatefulWidget {
  const AllPollsScreen({
    super.key,
    required this.onView,
  });
  final bool onView;
  @override
  AllPollsScreenState createState() => AllPollsScreenState();
}

class AllPollsScreenState extends State<AllPollsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    getPolls();
    super.initState();
  }

  void getPolls() async {
    final allPollBloc = BlocProvider.of<AllPollsBloc>(context);
    final authToken = await TokenManager().getToken();
    allPollBloc.add(
      GetAllPolls(
        token: authToken!,
        isUserPolls: widget.onView,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AllPollsBloc, AllPollsState>(
      builder: (context, state) {
        if (state is AllPollsFetchedState) {
          final polls = state.poll.data;
          SchedulerBinding.instance.addPostFrameCallback((frame) {
            Provider.of<PollProvider>(context, listen: false)
                .saveAllPolls(polls);
          });
          if (polls.isNotEmpty) {
            return _buildPollsHomeTwo(polls);
          } else {
            return const CustomErrorWidget(
              title: 'You have not created any polls yet!',
            );
          }
        } else if (state is AllPollsErrorState) {
          return CustomErrorWidget(title: state.message);
        } else {
          return _buildPollsShimmer();
        }
      },
    );
  }

  Widget _buildPollsHomeTwo(List<Polls> polls) {
    return ListView.separated(
      shrinkWrap: true,
      //physics: const NeverScrollableScrollPhysics(),
      separatorBuilder: (context, index) => SizedBox(height: 14.v),
      itemCount: polls.length,
      itemBuilder: (context, index) {
        return PollsWidget(
          polls: polls[index],
          onView: widget.onView,
          onTapFrame: () => _onTapFrame(context),
        );
      },
    );
  }

  Widget _buildPollsShimmer() {
    return Shimmer.fromColors(
      baseColor: theme.primaryColor,
      highlightColor: Colors.white,
      child: Column(
        children: [
          Container(
            height: 200.v,
            margin: EdgeInsets.all(10.adaptSize),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadiusStyle.circleBorder20,
            ),
          ),
          // SizedBox(
          //   height: 10.v,
          // ),
          Container(
            height: 40.v,
            margin: EdgeInsets.all(10.adaptSize),
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadiusStyle.circleBorder20,
            ),
          ),
        ],
      ),
    );
  }

  void _onTapFrame(BuildContext context) {
    //Navigator.pushNamed(context, AppRoutes.pollResultScreen);
  }
}
