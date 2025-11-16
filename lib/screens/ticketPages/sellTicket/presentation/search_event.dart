import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/widgets/ticket/presentation/comps/ticket_card2.dart';

import '../../../../theme/theme_helper.dart';
import '../../../auth/token_manager.dart';

class EventSearchScreen extends StatefulWidget {
  const EventSearchScreen({super.key, required this.term,});
  final String term;
  @override
  State<EventSearchScreen> createState() => _EventSearchScreenState();
}

class _EventSearchScreenState extends State<EventSearchScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();
  }

  void findEvents (String term) async{
    final ticketCubit =
    BlocProvider.of<TicketCubit>(context);
    final token = await TokenManager().getToken();
    ticketCubit.findEvent(token: token!, term: term);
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
          'Search',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/2geda-purple.png'),
          ),
        ],
      ),
      body: BlocBuilder<TicketCubit, TicketState>(builder: (context, state) {
        if (state is SearchedEventsState) {
          final events = state.events;
          return ListView.builder(
            itemCount: events.length,
            itemBuilder: (context, i) {
              return TicketWidget2(
                onPromote: () {},
                event: events[i],
              );
            },
          );
        } else if (state is TicketFailureState) {
          return CustomErrorWidget(
            title: state.message,
            refresh: true,
            onRefresh: (){
              findEvents(widget.term);
            },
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
      }),
    );
  }
}
