import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:repository/polls/polls.dart';
import 'package:shimmer/shimmer.dart';
import 'package:twogeda/screens/voting/polls_widget/polls_widget.dart';
import '../../../core/app_export.dart';

class SuggestedPollsScreen extends StatefulWidget {
  const SuggestedPollsScreen({
    super.key,
    required this.onView,
  });
  final bool onView;
  @override
  SuggestedPollsScreenState createState() => SuggestedPollsScreenState();
}

class SuggestedPollsScreenState extends State<SuggestedPollsScreen> {
  @override
  void initState() {
    // TODO: implement initState
    getPolls();
    super.initState();
  }

  void getPolls() async {
    final suggestedPollBloc = BlocProvider.of<SuggestedPollsBloc>(context);
    final authToken = await TokenManager().getToken();
    suggestedPollBloc.add(GetSuggestedPolls(token: authToken!));
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SuggestedPollsBloc, SuggestedPollsState>(
      builder: (context, state) {
        if (state is SuggestedPollsFetchedState) {
          final polls = state.polls.data;
          return _buildPollsHomeTwo(polls);
        } else if (state is SuggestedPollsErrorState) {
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
      physics: const NeverScrollableScrollPhysics(),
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
