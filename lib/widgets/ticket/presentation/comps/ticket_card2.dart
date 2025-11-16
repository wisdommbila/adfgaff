import 'package:api/models/tickets/event.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:repository/tickets/cubits/ticket_cubit.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/ticketPages/sellTicket/presentation/create_event.dart';
import 'package:twogeda/widgets/ticket/presentation/comps/ticket_widget.dart';

import '../../../../core/utils/adverts.dart';
import '../../../../screens/auth/token_manager.dart';
import '../../../../screens/ticketPages/event_details/presentation/event_details.dart';

class TicketWidget2 extends StatelessWidget {
  final Event event;
  final void Function() onPromote;
  final bool isSell;
  const TicketWidget2({
    super.key,
    this.isSell = false,
    required this.onPromote,
    required this.event,
  });

  String truncateWithEllipsis(String text, int maxChars) {
    if (text.length <= maxChars) {
      return text;
    }
    return '${text.substring(0, maxChars)}...';
  }

  void promotePost(BuildContext context) async {
    final ticketCubit = BlocProvider.of<TicketCubit>(context);
    final token = await TokenManager().getToken();
    final Map<String, dynamic> data = {
      "title": event.title,
      "description": event.description,
      "venue_name": event.venueName,
      "venue_address": event.venueAddress,
      "event_category": event.eventCategory,
      "start_date": event.startDate,
      "start_time": event.startTime,
      "end_date": event.endDate,
      "end_time": event.endTime,
      "ticket_types": event.ticketTypes
          .map((t) => {
        "name": t.name,
        "quantity": t.quantity,
        "price": t.price,
      })
          .toList(),
      "show_tickets_remaining": event.showTicketsRemaining,
      "is_public": event.isPublic,
      "is_private": event.isPrivate,
      "transaction_fee_option": event.transactionFeeOption,
    };
    ticketCubit.promoteEvent(
      eventId: event.id,
      token: token!,
      data: data,
    );
    onPromote.call();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: isSell
          ? BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: appTheme.blueGray10001),
      )
          : null,
      padding: EdgeInsets.all(isSell ? 10.0 : 8.0),
      margin: isSell ? const EdgeInsets.all(10.0) : null,
      child: Column(
        children: [
          Row(
            children: [
              ClipRRect(
                clipBehavior: Clip.hardEdge,
                borderRadius: BorderRadius.circular(12),
                child: CachedNetworkImage(
                  height: isSell ? 112.v : 80.v,
                  width: 100.h,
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
              SizedBox(
                width: 10.v,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      convertEventDate(event.startDate),
                      style: theme.textTheme.titleMedium!.copyWith(
                        color: theme.primaryColor,
                      ),
                    ),
                    const SizedBox(
                      height: 5.0,
                    ),
                    Text(
                      event.title,
                      style: theme.textTheme.titleMedium!.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(
                      height: 5.0,
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.location_on,
                          color: appTheme.gray700,
                        ),
                        Text(
                          truncateWithEllipsis(event.venueName, 30),
                          style: theme.textTheme.titleMedium,
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            event.description,
                            maxLines: 3,
                            softWrap: true,
                            style: theme.textTheme.titleMedium?.copyWith(
                              color: appTheme.gray700,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10.0,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              if (!isSell)
                Expanded(
                  child: CustomElevatedButton(
                    onPressed: () {
                      promotePost(context);
                    },
                    height: 33,
                    text: 'Promote event',
                    buttonStyle: CustomButtonStyles.outlinePurpleTL5,
                    buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                      color: appTheme.purple900,
                    ),
                  ),
                ),
              if (!isSell)
                const SizedBox(
                  width: 20,
                ),
              if (!isSell)
                Expanded(
                  child: CustomElevatedButton(
                    height: 33,
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (context) => EventDetailsPage(
                            event: event,
                          ),
                        ),
                      );
                    },
                    text: 'Get ticket',
                    buttonStyle: CustomButtonStyles.fillPurpleTL5,
                    buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                      color: appTheme.whiteA700,
                    ),
                  ),
                ),
              if (isSell)
                Expanded(
                  child: CustomElevatedButton(
                    height: 33,
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => CreateTicketPage(
                            event: event,
                            isEdit: true,
                          ),
                        ),
                      );
                    },
                    text: 'Edit',
                    horizontalAlignment: MainAxisAlignment.spaceEvenly,
                    leftIcon: Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(
                        FontAwesomeIcons.penToSquare,
                        color: appTheme.whiteA700,
                        size: 17,
                      ),
                    ),
                    buttonStyle: CustomButtonStyles.fillPurpleTL5,
                    buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                      color: appTheme.whiteA700,
                    ),
                  ),
                ),
              if (isSell)
                Expanded(
                  child: CustomElevatedButton(
                    onPressed: () {
                      // Implement summary functionality
                    },
                    height: 33,
                    horizontalAlignment: MainAxisAlignment.spaceEvenly,
                    leftIcon: Align(
                      alignment: Alignment.centerLeft,
                      child: Icon(
                        Icons.info,
                        color: theme.primaryColor,
                        size: 17,
                      ),
                    ),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    text: 'Summary',
                    buttonStyle: CustomButtonStyles.outlinePurpleTL5,
                    buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                      color: appTheme.purple900,
                    ),
                  ),
                ),
              if (isSell)
                Expanded(
                  child: CustomElevatedButton(
                    onPressed: () {
                      promotePost(context);
                    },
                    height: 33,
                    text: 'Report',
                    buttonStyle: CustomButtonStyles.outlinePurpleTL5,
                    buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                      color: appTheme.purple900,
                    ),
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}