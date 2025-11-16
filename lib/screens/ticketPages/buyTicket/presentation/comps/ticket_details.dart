import 'package:api/models/tickets/event.dart';
import 'package:flutter/material.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/widgets/adverts_widget.dart';

import '../../../../../widgets/admob_widget.dart';
import 'reciever_details.dart';

class SelectTicketScreen extends StatefulWidget {
  const SelectTicketScreen({
    super.key,
    required this.event,
  });
  final Event event;

  @override
  State<SelectTicketScreen> createState() => _SelectTicketScreenState();
}

class _SelectTicketScreenState extends State<SelectTicketScreen> {
  late Map<String, int> selectedQuantities;
  late Map<String, num> ticketTotals;
  num total = 0;

  @override
  void initState() {
    super.initState();
    // Initialize selected quantities and totals for each ticket type
    selectedQuantities = {};
    ticketTotals = {};
    for (var ticket in widget.event.ticketTypes) {
      selectedQuantities[ticket.name] = 0;
      ticketTotals[ticket.name] = 0;
    }
  }

  void _updateTotal(String ticketName, int quantity) {
    final ticketType = widget.event.ticketTypes
        .firstWhere((t) => t.name == ticketName);

    setState(() {
      total -= ticketTotals[ticketName] ?? 0;
      final newTotal = ticketType.price * quantity;
      selectedQuantities[ticketName] = quantity;
      ticketTotals[ticketName] = newTotal;
      total += newTotal;
    });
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
          'Ticket Details',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/2geda-purple.png'),
          )
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            Container(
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
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: Center(
                      child: Text("Choose your tickets",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                  ),
                  const Divider(
                    thickness: 1,
                    height: 10,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Text(
                      widget.event.title,
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: theme.primaryColor,
                        fontSize: 20,
                      ),
                    ),
                  ),
                  const Divider(
                    thickness: 1,
                    height: 10,
                  ),
                  ...List.generate(
                    widget.event.ticketTypes.length,
                        (index) {
                      final ticketType = widget.event.ticketTypes[index];
                      return Column(
                        children: [
                          SelectableTicket(
                            title: ticketType.name,
                            ticketPrice: ticketType.price.toString(),
                            ticketQuantity: ticketType.quantity,
                            quantity: selectedQuantities[ticketType.name]
                                .toString(),
                            onChanged: (value) {
                              _updateTotal(
                                ticketType.name,
                                int.parse(value ?? '0'),
                              );
                            },
                          ),
                          if (index < widget.event.ticketTypes.length - 1)
                            const SizedBox(height: 10),
                        ],
                      );
                    },
                  ),
                  Padding(
                    padding: const EdgeInsets.all(10.0),
                    child: Row(
                      children: [
                        Text(
                          "Total",
                          style: theme.textTheme.titleMedium!.copyWith(
                            fontSize: 16,
                          ),
                        ),
                        const Spacer(),
                        Text(
                          '₦ ${total.toStringAsFixed(2)}',
                          style: const TextStyle(
                            fontSize: 20,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 40),
            CustomElevatedButton(
              onPressed: () {
                // Filter out tickets with 0 quantity
                final selectedTickets = selectedQuantities.entries
                    .where((e) => e.value > 0)
                    .toList();

                if (selectedTickets.isEmpty) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('Please select at least one ticket'),
                    ),
                  );
                  return;
                }

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ReceiverDetails(
                      event: widget.event,
                      totalCost: total,
                      selectedTickets: selectedQuantities,
                    ),
                  ),
                );
              },
              text: 'Continue',
              height: 40,
              buttonStyle: CustomButtonStyles.fillPurpleTL10,
              buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                color: appTheme.whiteA700,
              ),
            ),
            SizedBox(
              height: MediaQuery.of(context).size.height * 0.1,
            ),
          ],
        ),
      ),
    );
  }
}

class SelectableTicket extends StatelessWidget {
  const SelectableTicket({
    super.key,
    required this.quantity,
    required this.title,
    required this.ticketPrice,
    required this.ticketQuantity,
    required this.onChanged,
  });

  final String title;
  final String ticketPrice;
  final String quantity;
  final int ticketQuantity;
  final void Function(String?)? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(12.0),
      child: Row(
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: theme.textTheme.titleMedium
                    ?.copyWith(color: appTheme.blackGray, fontSize: 16),
              ),
              Text(
                '₦ $ticketPrice',
                style: TextStyle(
                  fontSize: 14,
                  color: theme.primaryColor,
                  fontFamily: 'Roboto',
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            height: 35,
            width: 80,
            decoration: BoxDecoration(
                color: appTheme.gray10001,
                borderRadius: BorderRadius.circular(5)),
            child: Center(
              child: DropdownButton<String>(
                underline: const SizedBox(),
                items: List.generate(
                  ticketQuantity + 1,
                      (i) => DropdownMenuItem(
                    value: '$i',
                    child: Text(
                      '$i',
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: appTheme.blackGray,
                      ),
                    ),
                  ),
                ),
                value: quantity,
                onChanged: onChanged,
              ),
            ),
          ),
        ],
      ),
    );
  }
}