import 'package:api/models/tickets/event.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/ticket/presentation/comps/ticket_widget.dart';
import '../../../home/widget/error_widget.dart';

class TicketsListView extends StatelessWidget {
  const TicketsListView({
    super.key,
    required this.events,
  });
  final List<Event> events;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 270.v,
      child: events.isNotEmpty
          ? ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: events.length,
              itemBuilder: (context, i) {
                return TicketWidget(
                  event: events[i],
                );
              },
            )
          : const Center(
              child: CustomErrorWidget(
                title: 'No available events now...',
                height: 200,
              ),
            ),
    );
  }
}
