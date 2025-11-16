import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:repository/polls/polls.dart';


class ClosePollPopUp extends StatelessWidget {
  const ClosePollPopUp({super.key, required this.poll, required this.onClose});
  final Polls poll;
  final void Function() onClose;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 351.h,
      height: SizeUtils.height * 0.23,
      child: Column(
        children: [
          //
          // SizedBox(height: 18.v),
          SizedBox(
            width: 320.h,
            child: Text(
              "This poll will not be made available anymore and would be marked as ended. Are you sure you want to close this poll?",
              maxLines: 3,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium,
            ),
          ),
          SizedBox(height: 19.v),
          CustomElevatedButton(
            onPressed: () async {
              onClose.call();
              final pollsBloc = BlocProvider.of<PollsBloc>(context);
              final authToken = await TokenManager().getToken();
              pollsBloc.add(
                ClosePoll(
                  token: authToken!,
                  pollId: poll.id.toString(),
                ),
              );
              if (context.mounted) {
                Navigator.pop(context);
              }
            },
            text: "Close poll",
            margin: EdgeInsets.only(right: 6.h),
            buttonStyle: CustomButtonStyles.fillRedA,
            buttonTextStyle: CustomTextStyles.bodyMediumGray10001,
          ),
          SizedBox(height: 15.v),
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(
              "Go back",
              style: theme.textTheme.bodyMedium,
            ),
          ),
          SizedBox(height: 5.v),
        ],
      ),
    );
  }
}
