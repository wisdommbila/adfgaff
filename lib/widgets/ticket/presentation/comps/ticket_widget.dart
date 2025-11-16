import 'package:api/models/tickets/event.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/adverts.dart';
import 'package:twogeda/core/utils/date_strings.dart';
import 'package:twogeda/core/utils/icons.dart';
import 'package:twogeda/screens/ticketPages/event_details/presentation/event_details.dart';

class TicketWidget extends StatelessWidget {
  final Event event;

  const TicketWidget({
    super.key,
    required this.event,

  });

  String truncateWithEllipsis(String text, int maxChars) {
    if (text.length <= maxChars) {
      return text;
    }
    return '${text.substring(0, maxChars)}...';
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 5.0,
      clipBehavior: Clip.hardEdge,
      child: SizedBox(
        width: 210.h,
        child: Column(
          children: [
            Stack(
              children: [
                Align(
                  alignment: Alignment.topCenter,
                  child: ClipRRect(
                    clipBehavior: Clip.hardEdge,
                    child: CachedNetworkImage(
                      height: 115.v,
                      width: 210.h,
                      imageUrl: event.eventImage,
                      fit: BoxFit.fill,
                      placeholder: (context, img) {
                        return CustomImageView(
                          imagePath: Adverts.eventPlaceHolder,
                        );
                      },
                      errorWidget: (context, img, any) {
                        return CustomImageView(
                          imagePath: Adverts.eventPlaceHolder,
                        );
                      },
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(8.0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 100,
                        height: 30,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(10),
                          color: theme.primaryColor,
                        ),
                        child: Center(
                          child: Text(
                            'Live event',
                            style: theme.textTheme.titleMedium!.copyWith(
                              color: appTheme.whiteA700,
                            ),
                          ),
                        ),
                      ),
                      CustomImageView(
                        imagePath: IconsConstant.toGedaSmall,
                        height: 25,
                        width: 25,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(
                  top: 10.0,
                  bottom: 5.0,
                  left: 10.0,
                  right: 10.0,
                ),
                child: Text(
                  event.title,
                  style: theme.textTheme.titleMedium!.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  truncateWithEllipsis(
                      '${convertEventDate(event.startDate)} - ${event.venueName}',
                      24),
                  maxLines: 1,
                  style: theme.textTheme.titleMedium,
                ),
              ),
            ),
            SizedBox(
              height: 15.v,
            ),
            CustomElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => EventDetailsPage(event: event),
                  ),
                );
              },
              text: 'Get ticket',
              height: 50.v,
              width: 100.h,
              buttonStyle: CustomButtonStyles.fillPrimaryTL12,
              buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                color: appTheme.whiteA700,
              ),
            ),
            SizedBox(
              height: 10.v,
            ),
          ],
        ),
      ),
    );
  }
}

String convertEventDate(String inputDate) {
  // Parse the input string to a DateTime object
  DateTime dateTime = DateTime.parse(inputDate);

  // Create a DateFormat object for the desired output format
  DateFormat outputFormat = DateFormat('E, dd MMM, yyyy');

  // Format the DateTime object to the desired output string
  return outputFormat.format(dateTime);
}
