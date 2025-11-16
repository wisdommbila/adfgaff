import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/ticketPages/sellTicket/presentation/search_event.dart';

import '../../../../../widgets/admob_widget.dart';
import '../../../../../widgets/adverts_widget.dart';
import '../../../search_ticket_page.dart';
import '../../widgets/events_row.dart';
import '../../widgets/ticket_listview.dart';
import '../../widgets/ticket_shimmer_loading_widget.dart';
import 'event_catgories.dart';

class BuyTicketPage extends StatefulWidget {
  const BuyTicketPage({super.key});

  @override
  State<BuyTicketPage> createState() => _BuyTicketPageState();
}

class _BuyTicketPageState extends State<BuyTicketPage> {
  @override
  void initState() {
    // TODO: implement initState
    getAllTickets();
    super.initState();
  }

  void getAllTickets() async {
    final ticketBloc = BlocProvider.of<TicketBloc>(context);
    final token = await TokenManager().getToken();
    ticketBloc.add(GetAllEvents(token: token!));
  }

  Future<void> _handleRefresh () async {
    getAllTickets();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        elevation: 0,
        iconTheme: const IconThemeData(color: Colors.black),
        backgroundColor: Colors.white,
        title: const Text(
          'Buy Ticket',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/2geda-purple.png'),
          )
        ],
      ),
      body: RefreshIndicator(
        onRefresh: _handleRefresh,
        color: Colors.white,
        backgroundColor: theme.primaryColor,
        child: ListView(
          children: [
            const Padding(
              padding: EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "Discover events",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  SizedBox(
                    height: 5,
                  ),
                  Text(
                    "Great events are happening around you ",
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Row(
                children: [
                  Expanded(
                    // Wrap the TextFormField with Expanded
                    child: TextFormField(
                      onFieldSubmitted: (value) async {
                        final term = value ?? '';
                        final ticketCubit =
                            BlocProvider.of<TicketCubit>(context);
                        final token = await TokenManager().getToken();
                        ticketCubit.findEvent(token: token!, term: term);
                        if (context.mounted) {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => EventSearchScreen(term: term),
                            ),
                          );
                        }
                      },
                      decoration: InputDecoration(
                        prefixIcon:
                            const Icon(Icons.search), // Icon as a prefix
                        hintText: 'Find events', // Placeholder text
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                          borderSide: BorderSide(
                            width: 2,
                            color: appTheme.blueGray10001,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                          borderSide: BorderSide(
                            width: 2,
                            color: appTheme.blueGray10001,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(
                            10,
                          ),
                          borderSide: BorderSide(
                            width: 2,
                            color: appTheme.blueGray10001,
                          ),
                        ),
                      ),
                      // Add any other properties and handlers as needed
                    ),
                  ),
                  const SizedBox(
                    width: 20,
                  ),
                  // Container(
                  //   height: 55,
                  //   width: 55,
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(10),
                  //     border: Border.all(
                  //       width: 1,
                  //       color: appTheme.blueGray10001,
                  //     ),
                  //   ),
                  //   child: IconButton(
                  //     icon: const Icon(Icons.sort),
                  //     onPressed: () {
                  //       Navigator.push(
                  //         context,
                  //         MaterialPageRoute(
                  //           builder: (context) => const SearchTicketPage(),
                  //         ),
                  //       );
                  //     },
                  //   ),
                  // ),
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
            BlocBuilder<TicketBloc, TicketState>(
              builder: (context, state) {
                if (state is AllEventsFetchedState) {
                  return Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Column(
                      children: [
                        EventsRow(
                          title: 'Popular Events',
                          events: state.tickets.popularEvents,
                        ),
                        SizedBox(
                          height: 10.v,
                        ),
                        TicketsListView(
                          events: state.tickets.popularEvents,
                        ),
                        SizedBox(
                          height: 10.v,
                        ),
                        EventsRow(
                          title: 'Promoted Events',
                          events: state.tickets.promotedEvents,
                        ),
                        SizedBox(
                          height: 10.v,
                        ),
                        TicketsListView(
                          events: state.tickets.promotedEvents,
                        ),
                        SizedBox(
                          height: 10.v,
                        ),
                        EventCategory(
                          categories: state.categories,
                          allEvents: [
                            ...state.tickets.popularEvents,
                            ...state.tickets.promotedEvents,
                            ...state.tickets.eventsThisWeek,
                          ],
                        ),
                        SizedBox(
                          height: 10.v,
                        ),
                        EventsRow(
                          title: 'Events this week',
                          events: state.tickets.eventsThisWeek,
                        ),
                        SizedBox(
                          height: 10.v,
                        ),
                        TicketsListView(
                          events: state.tickets.eventsThisWeek,
                        ),
                        SizedBox(
                          height: 10.v,
                        ),
                        // Container(
                        //   padding: EdgeInsets.symmetric(horizontal: 10.h),
                        //   height: 70.v,
                        //   width: double.infinity,
                        //   child: MyBannerAdWidget(
                        //     adSize: AdSize.banner,
                        //   ),
                        // ),
                        //const ProductListWidget(),
                        //const UserListWidget(),
                      ],
                    ),
                  );
                } else if (state is TicketFailureState) {
                  return CustomErrorWidget(
                    title: state.message,
                    refresh: true,
                    onRefresh: () {
                      getAllTickets();
                    },
                  );
                } else {
                  return const TicketShimmerLoadingWidget();
                }
              },
            ),
          ],
        ),
      ),
    );
  }
}
