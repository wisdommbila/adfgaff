import 'package:api/models/tickets/event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/widgets/custom_toast.dart';

import '../../../../../widgets/admob_widget.dart';
import '../../../../../widgets/adverts_widget.dart';
import '../../../../../widgets/ticket/presentation/comps/ticket_card2.dart';

class AllPopularEvents extends StatefulWidget {
  const AllPopularEvents({super.key, required this.events});
  final List<Event> events;
  @override
  State<AllPopularEvents> createState() => _AllPopularEventsState();
}

class _AllPopularEventsState extends State<AllPopularEvents> {
  List<Event> events = []; // Initialize tickets as an empty list
  bool isLoading = false;
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: Colors.white,
          title: const Text(
            'Popular Events',
            style: TextStyle(color: Colors.black),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/2geda-purple.png'),
            )
          ],
        ),
        body: BlocListener<TicketCubit, TicketState>(
          listener: (context, state) {
            if (state is EventRequestDoneState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, state.event.message);
            } else if (state is TicketFailureState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message, true);
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      color: appTheme.gray10001,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(8.0),
                    child: TextFormField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search), // Icon as a prefix
                        hintText: 'Find events', // Placeholder text
                        border: InputBorder.none,
                      ),
                      // Add any other properties and handlers as needed
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height,
                    child: ListView.builder(
                      itemCount: widget.events.length,
                      itemBuilder: (context, i) {
                        return TicketWidget2(
                          event: widget.events[i],
                          onPromote: () {
                            setState(() {
                              isLoading = true;
                            });
                          },
                        );
                      },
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
              ),
            ),
          ),
        ),
      ),
    );
  }
}
