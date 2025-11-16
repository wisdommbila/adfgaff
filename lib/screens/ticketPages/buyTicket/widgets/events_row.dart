import 'package:api/models/tickets/event.dart';
import 'package:flutter/material.dart';

import '../../../../theme/theme_helper.dart';
import '../presentation/comps/all_popular_events.dart';

class EventsRow extends StatelessWidget {
  const EventsRow({
    super.key,
    required this.title,
    required this.events,
  });
  final String title;
  final List<Event> events;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: theme.textTheme.titleLarge,
        ),
        TextButton(
          onPressed: (){
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => AllPopularEvents(
                  events: events,
                ),
              ),
            );
          },
          child: Text(
            'View all',
            style: theme.textTheme.titleLarge?.copyWith(
              color: appTheme.redOrange,
            ),
          ),
        )
      ],
    );
  }
}
