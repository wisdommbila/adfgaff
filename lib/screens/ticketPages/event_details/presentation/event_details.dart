import 'package:api/models/tickets/event.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/widgets/adverts_widget.dart';

import '../../../../core/utils/adverts.dart';
import '../../../../theme/custom_button_style.dart';
import '../../../../theme/theme_helper.dart';
import '../../../../widgets/admob_widget.dart';
import '../../../../widgets/custom_elevated_button.dart';
import '../../../../widgets/custom_image_view.dart';
import '../../../../widgets/custom_toast.dart';
import '../../../../widgets/ticket/presentation/comps/ticket_widget.dart';
import '../../../auth/token_manager.dart';
import '../../buyTicket/presentation/comps/ticket_details.dart';

class EventDetailsPage extends StatefulWidget {
  final Event event;

  const EventDetailsPage({
    super.key,
    required this.event,
  });

  @override
  State<EventDetailsPage> createState() => _EventDetailsPageState();
}

class _EventDetailsPageState extends State<EventDetailsPage> {
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: Colors.white,
          title: const Text(
            'Event Details',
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
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CachedNetworkImage(
                  imageUrl: widget.event.eventImage,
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
                Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.event.title,
                        style: const TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 7),
                      Row(
                        children: [
                          const Icon(
                            Icons.location_on,
                            color: Color.fromRGBO(92, 92, 92, 1.0),
                          ),
                          const SizedBox(width: 2),
                          Text(
                            widget.event.venueName,
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 7),
                      Row(
                        children: [
                          const Icon(Icons.calendar_month,
                              color: Color.fromRGBO(92, 92, 92, 1.0)),
                          const SizedBox(width: 2),
                          Text(
                            '${convertEventDate(widget.event.startDate)}, ${convertToAmPmFormat(widget.event.startTime)}',
                            style: const TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: CustomElevatedButton(
                              onPressed: () async {
                                final token = await TokenManager().getToken();
                                final Map<String, dynamic> data = {
                                  "title": widget.event.title,
                                  "description": widget.event.description,
                                  "venue_name": widget.event.venueName,
                                  "venue_address": widget.event.venueAddress,
                                  "event_category": widget.event.eventCategory,
                                  "start_date": widget.event.startDate,
                                  "start_time": widget.event.startTime,
                                  "end_date": widget.event.endDate,
                                  "end_time": widget.event.endTime,
                                  "ticket_types": widget.event.ticketTypes
                                      .map((t) => t.toJson())
                                      .toList(),
                                  "show_tickets_remaining":
                                  widget.event.showTicketsRemaining,
                                  "is_public": widget.event.isPublic,
                                  "is_private": widget.event.isPrivate,
                                  "transaction_fee_option":
                                  widget.event.transactionFeeOption,
                                };
                                if (context.mounted) {
                                  setState(() {
                                    isLoading = true;
                                  });
                                  context.read<TicketCubit>().promoteEvent(
                                    eventId: widget.event.id,
                                    token: token!,
                                    data: data,
                                  );
                                }
                              },
                              height: 40,
                              text: 'Promote event',
                              buttonStyle: CustomButtonStyles.outlineBlackTL5,
                              buttonTextStyle: theme.textTheme.titleMedium,
                            ),
                          ),
                          const SizedBox(width: 20),
                          Expanded(
                            child: CustomElevatedButton(
                              height: 40,
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        SelectTicketScreen(event: widget.event),
                                  ),
                                );
                              },
                              text: 'Get ticket',
                              buttonStyle: CustomButtonStyles.fillPurpleTL5,
                              buttonTextStyle:
                              theme.textTheme.titleMedium!.copyWith(
                                color: appTheme.whiteA700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(8.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          border: Border.all(
                            width: 1,
                            color: appTheme.blueGray10001,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Ticket Information",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      width: 1, color: Colors.grey.shade300)),
                              child: Column(
                                children: List.generate(
                                  widget.event.ticketTypes.length,
                                      (index) {
                                    final ticketType =
                                    widget.event.ticketTypes[index];
                                    return Column(
                                      children: [
                                        TicketTypeWidget(
                                          title: ticketType.name,
                                          inStock: ticketType.quantity > 0,
                                          ticketPrice:
                                          ticketType.price.toString(),
                                        ),
                                        if (index <
                                            widget.event.ticketTypes.length - 1)
                                          Divider(
                                            thickness: 1,
                                            color: Colors.grey.shade300,
                                            height: 10,
                                          ),
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 20),
                      Container(
                        padding: const EdgeInsets.all(8.0),
                        width: MediaQuery.of(context).size.width,
                        decoration: BoxDecoration(
                          shape: BoxShape.rectangle,
                          border: Border.all(
                            width: 1,
                            color: appTheme.blueGray10001,
                          ),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              "Event calendar",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.all(10),
                              padding: const EdgeInsets.all(10),
                              decoration: BoxDecoration(
                                shape: BoxShape.rectangle,
                                border: Border.all(
                                  width: 1,
                                  color: Colors.grey.shade300,
                                ),
                              ),
                              child: Column(
                                children: [
                                  Row(
                                    children: [
                                      Text(
                                        convertEventDate(
                                            widget.event.startDate),
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.all(5),
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                            width: 1,
                                            color: theme.primaryColor
                                                .withOpacity(.7),
                                          ),
                                          borderRadius:
                                          BorderRadius.circular(5),
                                        ),
                                        child: Text(
                                          "${widget.event.ticketTypes.fold<int>(0, (sum, t) => sum + t.quantity)} tickets",
                                          style: theme.textTheme.titleMedium!
                                              .copyWith(
                                            color: theme.primaryColor
                                                .withOpacity(.7),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  Align(
                                    alignment: Alignment.topLeft,
                                    child: Text(
                                      convertToAmPmFormat(
                                          widget.event.startTime),
                                      style:
                                      theme.textTheme.titleMedium?.copyWith(
                                        color: appTheme.blackGray,
                                        fontWeight: FontWeight.normal,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 20),
                                  CustomElevatedButton(
                                    height: 40,
                                    width: 100,
                                    onPressed: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              SelectTicketScreen(
                                                event: widget.event,
                                              ),
                                        ),
                                      );
                                    },
                                    text: 'Get ticket',
                                    buttonStyle: CustomButtonStyles
                                        .fillPurpleWithOpacityTL5,
                                    buttonTextStyle:
                                    theme.textTheme.titleMedium!.copyWith(
                                      color: appTheme.whiteA700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TicketTypeWidget extends StatelessWidget {
  const TicketTypeWidget({
    super.key,
    required this.title,
    required this.ticketPrice,
    required this.inStock,
  });

  final String title;
  final String ticketPrice;
  final bool inStock;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(10),
      padding: const EdgeInsets.all(8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: theme.textTheme.titleMedium?.copyWith(
              color: appTheme.blackGray,
            ),
          ),
          const SizedBox(width: 30),
          Column(
            children: [
              Text(
                "₦$ticketPrice",
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  fontFamily: 'Roboto',
                ),
              ),
              Text(
                inStock ? "Selling" : 'Out of stock',
                style: TextStyle(
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: inStock ? appTheme.green800 : appTheme.redA700,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

String convertToAmPmFormat(String timeString) {
  List<String> parts = timeString.split(':');
  int hour = int.parse(parts[0]);
  int minute = int.parse(parts[1]);

  String period = hour >= 12 ? 'PM' : 'AM';

  hour = hour % 12;
  hour = hour == 0 ? 12 : hour;

  String formattedHour = hour.toString();
  String formattedMinute = minute.toString().padLeft(2, '0');

  return '$formattedHour:$formattedMinute $period';
}