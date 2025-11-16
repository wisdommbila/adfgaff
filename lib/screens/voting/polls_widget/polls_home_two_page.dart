// import 'package:api/api.dart';
// import 'package:api/models/user/user.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:twogeda/models/polls_model.dart';
// import 'package:twogeda/screens/auth/token_manager.dart';
// import 'package:twogeda/screens/voting/polls_home_tab_container_screen/polls_home_tab_container_screen.dart';
// import 'package:repository/polls/polls.dart';
// import 'package:shimmer/shimmer.dart';
// import '../../../core/app_export.dart';
// import 'widgets/pollshometwo_item_widget.dart';
//
// class PollsHomeTwoPage extends StatefulWidget {
//   const PollsHomeTwoPage(
//       {Key? key, required this.onView, required this.pollClass})
//       : super(key: key);
//   final bool onView;
//   final PollClass pollClass;
//   @override
//   PollsHomeTwoPageState createState() => PollsHomeTwoPageState();
// }
//
// class PollsHomeTwoPageState extends State<PollsHomeTwoPage> {
//   @override
//   void initState() {
//     // TODO: implement initState
//     getPolls(widget.pollClass);
//     super.initState();
//   }
//
//   void getPolls(PollClass pollClass) async {
//     final pollBloc = BlocProvider.of<PollsBloc>(context);
//     final authToken = await TokenManager().getToken();
//     if (pollClass == PollClass.all) {
//       pollBloc.add(GetAllPolls(token: authToken!));
//     } else if (pollClass == PollClass.active) {
//       pollBloc.add(GetActivePolls(token: authToken!));
//     } else {
//       pollBloc.add(GetEndedPolls(token: authToken!));
//     }
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     return BlocBuilder<PollsBloc, PollsState>(
//       buildWhen: (prev, current){
//         if(widget.pollClass == PollClass.all && (prev is FetchingAllPollsState && (current is AllPollsFetchedState || current is PollsErrorState))){
//           return true;
//         } else if (widget.pollClass == PollClass.active && (prev is FetchingActivePollsState && (current is ActivePollsFetchedState || current is PollsErrorState))){
//           return true;
//         } else if (widget.pollClass == PollClass.ended && (prev is FetchingEndedPollsState && (current is EndedPollsFetchedState || current is PollsErrorState))){
//           return true;
//         } else {
//           return false;
//         }
//       },
//       builder: (context, state) {
//         print(state);
//         if (state is EndedPollsFetchedState) {
//           final polls = state.poll.data;
//           return _buildPollsHomeTwo(polls);
//         } else if (state is ActivePollsFetchedState) {
//           final polls = state.poll.data;
//           return _buildPollsHomeTwo(polls);
//         } else if (state is AllPollsFetchedState) {
//           final polls = state.poll.data;
//           return _buildPollsHomeTwo(polls);
//         } else if (state is PollsErrorState) {
//           return Center(
//             child: Text(state.message),
//           );
//         } else {
//           return _buildPollsShimmer();
//         }
//       },
//     );
//   }
//
//   Widget _buildPollsHomeTwo(List<Polls> polls) {
//     return ListView.separated(
//       shrinkWrap: true,
//       physics: const NeverScrollableScrollPhysics(),
//       separatorBuilder: (context, index) => SizedBox(height: 14.v),
//       itemCount: polls.length,
//       itemBuilder: (context, index) {
//         return PollsWidget(
//           polls: polls[index],
//           onView: widget.onView,
//           onTapFrame: () => _onTapFrame(context),
//         );
//       },
//     );
//   }
//
//   Widget _buildPollsShimmer() {
//     return Shimmer.fromColors(
//       baseColor: theme.primaryColor,
//       highlightColor: Colors.white,
//       child: Column(
//         children: [
//           Container(
//             height: 200.v,
//             margin: EdgeInsets.all(10.adaptSize),
//             width: double.infinity,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadiusStyle.circleBorder20,
//             ),
//           ),
//           // SizedBox(
//           //   height: 10.v,
//           // ),
//           Container(
//             height: 40.v,
//             margin: EdgeInsets.all(10.adaptSize),
//             width: double.infinity,
//             decoration: BoxDecoration(
//               color: Colors.white,
//               borderRadius: BorderRadiusStyle.circleBorder20,
//             ),
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _onTapFrame(BuildContext context) {
//     //Navigator.pushNamed(context, AppRoutes.pollResultScreen);
//   }
// }
