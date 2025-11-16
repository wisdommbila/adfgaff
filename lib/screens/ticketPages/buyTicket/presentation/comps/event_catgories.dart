import 'package:api/models/tickets/event.dart';
import 'package:api/models/tickets/ticket_categories.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/icons.dart';
import 'package:twogeda/screens/ticketPages/buyTicket/presentation/comps/all_popular_events.dart';

class EventCategory extends StatefulWidget {
  const EventCategory({
    super.key,
    required this.categories,
    required this.allEvents,
  });
  final TicketCategories categories;
  final List<Event> allEvents;
  @override
  State<EventCategory> createState() => _EventCategoryState();
}

class _EventCategoryState extends State<EventCategory> {
  List<CategoryData> categories = [];
  @override
  void initState() {
    // TODO: implement initState
    categories = [
      CategoryData(
        type: 'Festival',
        number: widget.categories.festival,
        icon: IconsConstant.festival,
      ),
      CategoryData(
        type: 'Concerts',
        number: widget.categories.concerts,
        icon: IconsConstant.music,
      ),
      CategoryData(
        type: 'Fashion',
        number: widget.categories.fashion,
        icon: IconsConstant.fashion,
      ),
      CategoryData(
        type: 'Others',
        number: widget.categories.others,
        icon: IconsConstant.others,
      ),
    ];
    if (kDebugMode) {
      print(widget.allEvents);
    }
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            "Event Categories",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w500,
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: (categories.length / 2).ceil(),
            itemBuilder: (context, index) {
              int startIndex = index * 2;
              int endIndex = startIndex + 2;
              if (endIndex > categories.length) {
                endIndex = categories.length;
              }
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children:
                    categories.sublist(startIndex, endIndex).map((category) {
                  return EventCategoryWidget(
                    onTap: () {
                      List<Event> events = widget.allEvents.where((event) => event.eventCategory.toLowerCase() == category.type.toLowerCase()).toList();
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>
                              AllPopularEvents(events: events),
                        ),
                      );
                    },
                    category: category,
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}

class CategoryData {
  final String type;
  final int number;
  final String icon;

  CategoryData({required this.type, required this.number, required this.icon});
}

class EventCategoryWidget extends StatelessWidget {
  const EventCategoryWidget({
    super.key,
    required this.onTap,
    required this.category,
  });
  final void Function()? onTap;
  final CategoryData category;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Container(
          width: 160,
          height: 100,
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: appTheme.blueGray10001,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                height: 50,
                width: 50,
                padding: const EdgeInsets.all(10),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(70),
                  color: appTheme.whitePurple.withOpacity(0.5),
                ),
                child: CustomImageView(
                  imagePath: category.icon,
                  height: 25,
                  width: 25,
                ),
              ),
              SizedBox(
                width: 10.h,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    category.type,
                    style: theme.textTheme.titleMedium!.copyWith(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const SizedBox(
                    height: 5,
                  ),
                  Text(
                    "${category.number} events",
                    style: theme.textTheme.titleMedium,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
