import 'package:api/api.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/poll_provider.dart';

import '../../../widgets/app_bar/appbar_title.dart';
import '../../../widgets/app_bar/appbar_trailing_image.dart';
import 'widgets/pollresult_item_widget.dart';
import 'package:flutter/material.dart';

class PollResultScreen extends StatefulWidget {
  const PollResultScreen({super.key, required this.polls});
  final Polls polls;
  @override
  State<PollResultScreen> createState() => _PollResultScreenState();
}

class _PollResultScreenState extends State<PollResultScreen> {
  @override
  void initState() {
    // TODO: Polls result

    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: SizeUtils.width,
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(10),
            child:
                Consumer<PollProvider>(builder: (context, pollProvider, any) {
              PollModel? poll = pollProvider.pollVotes[widget.polls.id];
              if (poll != null) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      widget.polls.question,
                      style: theme.textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                    SizedBox(height: 6.v),
                    Text(
                      "${poll.totalVotesCount} votes",
                      style: theme.textTheme.titleLarge!.copyWith(
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(
                      width: double.infinity,
                      child: Divider(
                        thickness: 1,
                      ),
                    ),
                    Column(
                      children: List.generate(poll.pollOptions.length, (i) {
                        PollOption option = poll.pollOptions[i];
                        return CustomExpansionTile(
                          title: option.content,
                          votesCount: option.votes.toString(),
                          voters: option.voters!,
                        );
                      }),
                    ),
                  ],
                );
              } else {
                return const SizedBox();
              }
            }),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return CustomAppBar(
      leadingWidth: 37.h,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
      ),
      centerTitle: true,
      title: AppbarTitle(
        text: "Poll Result",
        titleTextColor: appTheme.black900,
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
}

class CustomExpansionTile extends StatelessWidget {
  const CustomExpansionTile({
    super.key,
    required this.title,
    required this.votesCount,
    required this.voters,
  });
  final String title;
  final String votesCount;
  final List<ProfileInfo> voters;
  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: Alignment.center,
      margin: EdgeInsets.only(bottom: 10.v),
      child: ExpansionTile(
        // trailing: CustomImageView(
        //   imagePath: ImageConstant.imgArrowUp,
        //   height: 24.adaptSize,
        //   width: 24.adaptSize,
        //   margin: EdgeInsets.only(
        //     top: 4.v,
        //     bottom: 5.v,
        //   ),
        // ),
        shape: Border.all(
          style: BorderStyle.none,
        ),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleLarge!.copyWith(
                      //fontWeight: FontWeight.bold,
                      ),
                ),
                SizedBox(height: 2.v),
                Text(
                  "$votesCount votes",
                  style: theme.textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14.fSize,
                  ),
                ),
              ],
            ),
          ],
        ),
        children: List.generate(
          voters.length,
          (index) => PollVoter(
            voter: voters[index],
          ),
        ),
      ),
    );
  }
}
