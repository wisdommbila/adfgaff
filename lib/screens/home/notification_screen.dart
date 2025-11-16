import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository/home/home.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import '../../core/app_export.dart';
import '../../widgets/app_bar/appbar_title.dart';
import 'package:timeago/timeago.dart' as timeago;

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  @override
  void initState() {
    getNotifications();
    super.initState();
  }

  void getNotifications() async {
    final notifyBloc = BlocProvider.of<NotificationBloc>(context);
    final token = await TokenManager().getToken();

    notifyBloc.add(GetNotifications(token: token!));
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: AppBar(
          leading: IconButton(
            onPressed: () => Navigator.pop(context),
            icon: const Icon(Icons.arrow_back),
            color: theme.primaryColor,
          ),
          centerTitle: true,
          title: const AppbarTitle(text: 'Notifications'),
        ),
        body: BlocBuilder<NotificationBloc, NotificationStates>(
          builder: (context, state) {
            if (state is NotificationLoadedState) {
              final notifications = state.notifications.data;
              return Padding(
                padding: const EdgeInsets.all(10.0),
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // MyBannerAdWidget(
                      //   adSize: AdSize.largeBanner,
                      // ),
                      Text(
                        'You have ${notifications.length} new notifications',
                        style: theme.textTheme.titleMedium,
                      ),
                      SizedBox(
                        height: 10.v,
                      ),
                      Column(
                        children: List.generate(
                          notifications.length,
                          (i) => NotificationCard(
                            notifications: notifications[i],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            } else if (state is NotificationFailure) {
              return const CustomErrorWidget(
                title: 'Notifications will appear here',
              );
            }
            return Center(
              child: SizedBox(
                height: 50,
                width: 50,
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key, required this.notifications});
  final notifications;
  @override
  Widget build(BuildContext context) {
    final time = timeago.format(notifications.createdAt);
    return Container(
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          CircleAvatar(
            radius: 20,
            backgroundColor: appTheme.whitePurple,
            child: Icon(Icons.bookmark_add),
          ),
          const SizedBox(
            width: 10,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: MediaQuery.of(context).size.width - 90,
                child: Text(
                  notifications.content,
                  style: theme.textTheme.titleMedium,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
                ),
              ),
              const SizedBox(
                height: 5,
              ),
              Text(
                time,
                style: theme.textTheme.bodyMedium,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
