import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';

import '../../../../widgets/SideBar/bloc_navigation/navigation_bloc.dart';
import '../../buyTicket/presentation/comps/buy_ticket.dart';
import '../../sellTicket/presentation/sell_ticket.dart';

enum Ticket {
  buy,
  sell,
}

class TicketPage extends StatefulWidget {
  const TicketPage({super.key});

  @override
  State<TicketPage> createState() => _TicketPageState();
}

class _TicketPageState extends State<TicketPage> {
  Ticket selectedSection = Ticket.buy;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        leading: GestureDetector(
          onTap: () {
            final navigationBloc = BlocProvider.of<NavigationBloc>(context);
            navigationBloc
                .add(NavigationEvents.HomePageClickedEvent);
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/2geda-purple.png'),
          ),
        ),
        title: const Text(
          'Tickets',
          style: TextStyle(color: Colors.black),
        ),
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: <Widget>[
              const Text(
                "What would you like to do?",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(
                height: 20,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSection = Ticket.buy;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      width: 159,
                      height: 200,
                      decoration: BoxDecoration(
                        color: selectedSection == Ticket.buy
                            ? const Color(0xff4e0ca2)
                            : null,
                        border: selectedSection == Ticket.buy
                            ? null
                            : Border.all(
                                width: 1,
                                color: const Color(0xff4e0ca2),
                              ),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/buy_ticket.png',
                            width: 90,
                            height: 90,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            "Buy ticket",
                            style: theme.textTheme.titleMedium!.copyWith(
                              color: selectedSection == Ticket.buy
                                  ? appTheme.whiteA700
                                  : theme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Spacer(),
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedSection = Ticket.sell;
                      });
                    },
                    child: Container(
                      padding: const EdgeInsets.all(20),
                      width: 159,
                      height: 200,
                      decoration: BoxDecoration(
                        color: selectedSection == Ticket.sell
                            ? const Color(0xff4e0ca2)
                            : null,
                        border: selectedSection == Ticket.sell
                            ? null
                            : Border.all(
                                width: 1,
                                color: const Color(0xff4e0ca2),
                              ),
                        borderRadius: BorderRadius.circular(20.0),
                      ),
                      child: Column(
                        children: [
                          Image.asset(
                            'assets/sell_ticket.png',
                            width: 90,
                            height: 90,
                          ),
                          const SizedBox(
                            height: 20,
                          ),
                          Text(
                            "Sell ticket",
                            style: theme.textTheme.titleMedium!.copyWith(
                              color: selectedSection == Ticket.sell
                                  ? appTheme.whiteA700
                                  : theme.primaryColor,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 70,
              ),
              ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) {
                      if (selectedSection == Ticket.buy) {
                        return const BuyTicketPage();
                      } else {
                        return const SellTicketPage();
                      }
                    }),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff4e0ca2),
                  minimumSize: const Size(500, 60),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: Text(
                  "Continue",
                  style: theme.textTheme.titleMedium!.copyWith(
                    color: appTheme.whiteA700,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
