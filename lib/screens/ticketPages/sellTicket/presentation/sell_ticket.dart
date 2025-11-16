import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/ticketPages/sellTicket/presentation/payout.dart';

import '../../../../models/ticket.dart';
import '../../../../widgets/ticket/presentation/comps/product_wid.dart';
import '../../../../widgets/user_list.dart';
import 'create_event.dart';
import 'my_event.dart';
import 'request_withdrawal.dart';
import 'ticket_report.dart';

class SellTicketPage extends StatefulWidget {
  const SellTicketPage({super.key});

  @override
  State<SellTicketPage> createState() => _SellTicketPageState();
}

class _SellTicketPageState extends State<SellTicketPage> {
  // String selectedValue = 'Monthly';
  // String selectedMonth = "August"; // Default month
  // List<Event> events = [];
  //
  // final List<String> months = [
  //   "January",
  //   "February",
  //   "March",
  //   "April",
  //   "May",
  //   "June",
  //   "July",
  //   "August",
  //   "September",
  //   "October",
  //   "November",
  //   "December",
  // ];

  void getAccountOverview() async {
    final ticketCubit = BlocProvider.of<TicketCubit>(context);
    final token = await TokenManager().getToken();
    ticketCubit.getAccountOverview(token: token!);
  }

  @override
  void initState() {
    // TODO: implement initState
    getAccountOverview();
    super.initState();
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
          'Sell Ticket',
          style: TextStyle(color: Colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset('assets/2geda-purple.png'),
          )
        ],
      ),
      body: Container(
        padding: const EdgeInsets.all(12),
        child: BlocBuilder<TicketCubit, TicketState>(builder: (context, state) {
          if (state is FetchedAccountOverview) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const CreateTicketPage(),
                      ),
                    );
                  },
                  leftIcon: Icon(
                    Icons.add,
                    color: appTheme.whiteA700,
                  ),
                  height: 60,
                  text: '  Create Event',
                  buttonTextStyle: theme.textTheme.titleMedium?.copyWith(
                    color: appTheme.whiteA700,
                  ),
                  buttonStyle: CustomButtonStyles.fillPurpleTL10,
                ),
                SizedBox(
                  height: 15.v,
                ),
                Text(
                  'Account overview',
                  style: theme.textTheme.titleLarge,
                ),
                SizedBox(
                  height: 10.v,
                ),
                Column(
                  children: [
                    Row(
                      children: [
                        AccountTabs(
                          color: appTheme.black900,
                          title: 'Total events',
                          value: '${state.account.totalEvent}',
                        ),
                        SizedBox(
                          width: 10.h,
                        ),
                        AccountTabs(
                          color: appTheme.redOrange,
                          title: 'Total tickets sold',
                          value: '${state.account.totalTicketsSold}',
                        ),
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Row(
                      children: [
                        AccountTabs(
                          color: appTheme.lightGreen,
                          title: 'Total earnings',
                          value: '₦ ${state.account.totalEarning}',
                          valueTextStyle: TextStyle(
                            fontSize: 20,
                            color: appTheme.black900,
                            fontFamily: 'Roboto',
                          ),
                        ),
                        SizedBox(
                          width: 10.h,
                        ),
                        AccountTabs(
                          color: appTheme.gray300,
                          title: 'Current balance',
                          value: '₦ ${state.account.currentBalance}',
                          textColor: appTheme.black900,
                          valueTextStyle: TextStyle(
                            fontSize: 20,
                            color: appTheme.black900,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
                SizedBox(
                  height: 30.v,
                ),
                CustomListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => MyEventsPage(),
                      ),
                    );
                  },
                  title: 'My events',
                  description: 'View and manage all your events',
                ),
                SizedBox(
                  height: 20.v,
                ),
                CustomListTile(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => PayoutScreen(
                          totalEarnings: state.account.totalEarning.toString(),
                          currentBalance: state.account.currentBalance.toString(),
                        ),
                      ),
                    );
                  },
                  title: 'Payouts',
                  description: 'Manage your withdrawals',
                ),
              ],
            );
          } else if (state is TicketFailureState) {
            return CustomErrorWidget(
              title: state.message,
              refresh: true,
              onRefresh: () => getAccountOverview(),
            );
          } else {
            return Center(
              child: SizedBox(
                height: 40,
                width: 40,
                child: CircularProgressIndicator(
                  color: theme.primaryColor,
                ),
              ),
            );
          }
        }),
      ),
    );
  }
}

class AccountTabs extends StatelessWidget {
  const AccountTabs({
    super.key,
    this.textColor = Colors.white,
    this.valueTextStyle,
    this.width = 186,
    this.trailing,
    required this.color,
    required this.title,
    required this.value,
  });
  final Color color;
  final Color textColor;
  final String value;
  final String title;
  final double width;
  final TextStyle? valueTextStyle;
  final Widget? trailing;
  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 110,
        width: width,
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 10,
        ),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: valueTextStyle ??
                      theme.textTheme.titleLarge?.copyWith(
                        color: textColor,
                      ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Text(
                  title,
                  style: theme.textTheme.titleMedium?.copyWith(
                    color: textColor,
                  ),
                ),
              ],
            ),
            if(trailing != null) trailing!,
          ],
        ),
      ),
    );
  }
}

class CustomListTile extends StatelessWidget {
  const CustomListTile({
    super.key,
    this.onTap,
    required this.title,
    required this.description,
  });
  final String title;
  final String description;
  final void Function()? onTap;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: 20,
          horizontal: 20,
        ),
        height: 100,
        width: double.infinity,
        color: appTheme.gray300,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.titleLarge?.copyWith(
                    fontWeight: FontWeight.normal,
                  ),
                ),
                const SizedBox(
                  height: 5,
                ),
                Text(
                  description,
                  style: theme.textTheme.bodyMedium,
                ),
              ],
            ),
            const SizedBox(
              width: 10,
            ),
            const Icon(
              FontAwesomeIcons.chevronRight,
            ),
          ],
        ),
      ),
    );
  }
}
