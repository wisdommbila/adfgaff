// ignore_for_file: must_be_immutable
import 'package:api/models/tickets/event.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/widgets/admob_widget.dart';
import 'package:twogeda/widgets/ticket/presentation/comps/ticket_card2.dart';

import '../../../../widgets/adverts_widget.dart';
import '../../../../widgets/ticket/presentation/comps/event_card.dart';
import '../../../../widgets/ticket/presentation/comps/past_event_card.dart';
import '../services/fetch_active_events.dart';
import 'state/events_loading_state.dart';

class MyEventsPage extends StatefulWidget {
  MyEventsPage({
    super.key,
  });

  @override
  State<MyEventsPage> createState() => _MyEventsPageState();
}

class _MyEventsPageState extends State<MyEventsPage> {
  void getMyEvents() async {
    final ticketBloc = BlocProvider.of<TicketBloc>(context);
    final token = await TokenManager().getToken();
    ticketBloc.add(GetMyEvents(token: token!));
  }

  @override
  void initState() {
    // TODO: implement initState
    getMyEvents();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3, // Define the number of tabs
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: Colors.white,
          title: const Text(
            'My Events',
            style: TextStyle(color: Colors.black),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/2geda-purple.png'),
            )
          ],
          bottom: const TabBar(
            tabs: [
              Tab(text: 'Upcoming'), // Replace with your tab titles
              Tab(text: 'Active events'),
              Tab(text: 'Past events'),
            ],
            labelColor: Colors.black,
          ),
        ),
        body: BlocBuilder<TicketBloc, TicketState>(builder: (context, state) {
          if (state is MyEventsFetchedState) {
            return Column(
              children: [
                Expanded(
                  child: TabBarView(
                    children: [
                      EventList(events: state.myEvents.upcomingEvents),
                      EventList(events: state.myEvents.activeEvents),
                      EventList(events: state.myEvents.pastEvents),
                    ],
                  ),
                ),
                // Container(
                //   padding: EdgeInsets.symmetric(horizontal: 10.h),
                //   height: 70.v,
                //   width: double.infinity,
                //   child: MyBannerAdWidget(
                //     adSize: AdSize.banner,
                //   ),
                // ),
              ],
            );
          } else if (state is TicketFailureState) {
            return CustomErrorWidget(
              title: state.message,
              refresh: true,
              onRefresh: () {
                getMyEvents();
              },
            );
          } else {
            return Center(
              child: SizedBox(
                height: 40,
                width: 40,
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                ),
              ),
            );
          }
        }),
      ),
    );
  }
}

class EventList extends StatelessWidget {
  const EventList({super.key, required this.events});
  final List<Event> events;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: MediaQuery.of(context).size.height,
      child: ListView.builder(
        itemCount: events.length,
        itemBuilder: (context, i) {
          return TicketWidget2(
            isSell: true,
            event: events[i],
            onPromote: () {
              // setState(() {
              //   isLoading = true;
              // });
            },
          );
        },
      ),
    );
  }
}
