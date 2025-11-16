import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/utils/icons.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/ticketPages/buyTicket/presentation/comps/reciever_details.dart';
import 'package:twogeda/screens/ticketPages/sellTicket/presentation/sell_ticket.dart';
import 'package:twogeda/widgets/custom_toast.dart';

class PayoutScreen extends StatefulWidget {
  const PayoutScreen(
      {super.key, required this.totalEarnings, required this.currentBalance});
  final String totalEarnings;
  final String currentBalance;
  @override
  State<PayoutScreen> createState() => _PayoutScreenState();
}

class _PayoutScreenState extends State<PayoutScreen> {
  TextEditingController accNameController = TextEditingController();
  TextEditingController accNumController = TextEditingController();

  List<String> accountTypes = [
    'Savings',
    'Current',
  ];

  List<String> banks = [
    'Zenith bank',
    'United bank for africa',
    'Access bank',
    'Access bank (diamond)',
    'Alat by wema',
    'Carbon',
    'Ecobank nigeria',
    'Excel finance bank',
    'Fairmoney microfinance bank',
    'Fidelity bank',
    'First bank of nigeria',
    'First city monument bank',
    'Globus bank',
    'Gomoney',
    'Guaranty trust bank',
    'Heritage bank',
    'Jaiz bank',
    'Keystone bank',
    'Kuda bank',
    'Lotus bank',
    'OPay digital services limited (OPay)',
    'Optimus bank limited',
    'Paga',
    'Palmpay',
    'Parallex bank',
    'Paystack-titan',
    'Pocket app',
    'Polaris bank',
    'Premiumtrust bank',
    'Providus bank',
    'Signature bank ltd',
    'Stanbic ibtc bank',
    'Standard chartered bank',
    'Sterling bank',
    'Suntrust bank',
    'Taj bank',
    'Titan bank',
    'Union bank of nigeria',
    'Unity bank',
    'Wema bank',
  ];

  String accountType = 'savings';
  String bank = 'guaranty trust bank';
  bool isLoading = false;
  TextEditingController amountCont = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: Colors.white,
          title: const Text(
            'Payout',
            style: TextStyle(color: Colors.black),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/2geda-purple.png'),
            )
          ],
        ),
        body: BlocListener<TicketBloc, TicketState>(
          listener: (context, state) {
            if (state is RequestWithdrawalState) {
              setState(() {
                isLoading = false;
              });
              showToast(
                context,
                state.withdrawalResponse.message,
              );
            } else if (state is TicketFailureState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message, true);
            }
          },
          child: Container(
            padding: const EdgeInsets.all(12),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  Row(
                    children: [
                      AccountTabs(
                        color: appTheme.lightGreen,
                        title: 'Total earnings',
                        value: '₦ ${widget.totalEarnings}',
                        valueTextStyle: TextStyle(
                          fontSize: 20,
                          color: appTheme.whiteA700,
                          fontFamily: 'Roboto',
                        ),
                      ),
                      SizedBox(
                        width: 10.h,
                      ),
                      AccountTabs(
                        color: appTheme.gray700,
                        title: 'Current balance',
                        value: '₦ ${widget.currentBalance}',
                        textColor: appTheme.whiteA700,
                        valueTextStyle: TextStyle(
                          fontSize: 20,
                          color: appTheme.whiteA700,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.v,
                  ),
                  Row(
                    children: [
                      AccountTabs(
                        color: appTheme.redOrange,
                        title: 'Total payouts',
                        value: '₦ 3000',
                        width: double.infinity,
                        valueTextStyle: TextStyle(
                          fontSize: 20,
                          color: appTheme.whiteA700,
                          fontFamily: 'Roboto',
                        ),
                        trailing: Row(
                          children: [
                            GestureDetector(
                              onTap: () async {
                                await showDialog<void>(
                                    context: context,
                                    builder: (BuildContext context) {
                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                          borderRadius:
                                              BorderRadius.circular(12),
                                        ),
                                        title: Text(
                                          'Withdrawal request',
                                          style: theme.textTheme.titleLarge,
                                        ),
                                        content: SizedBox(
                                          //width: SizeUtils.width * .8,
                                          child: MyTextField(
                                            controller: amountCont,
                                            prefixIcon: const Text(
                                              '₦',
                                              style: TextStyle(
                                                fontSize: 15,
                                                //color: theme.primaryColor,
                                                fontFamily: 'Roboto',
                                              ),
                                            ),
                                            labelText: 'Amount',
                                            hintText:
                                                'enter amount to withdraw',
                                          ),
                                        ),
                                        actions: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              CustomElevatedButton(
                                                onPressed: () {
                                                  Navigator.pop(context);
                                                },
                                                height: 40,
                                                width: 120,
                                                text: 'Go back',
                                                buttonStyle: CustomButtonStyles
                                                    .outlineBlackTL5,
                                                buttonTextStyle:
                                                    theme.textTheme.titleMedium,
                                              ),
                                              const SizedBox(
                                                width: 20,
                                              ),
                                              CustomElevatedButton(
                                                height: 40,
                                                width: 120,
                                                onPressed: () async {
                                                  Navigator.pop(context);
                                                  setState(() {
                                                    isLoading = true;
                                                  });
                                                  final ticketBloc =
                                                      BlocProvider.of<
                                                          TicketBloc>(context);
                                                  final token =
                                                      await TokenManager()
                                                          .getToken();
                                                  ticketBloc.add(
                                                    RequestWithdrawal(
                                                      token: token!,
                                                      data: {
                                                        "bank_name": bank,
                                                        "account_name":
                                                            accNameController
                                                                .text,
                                                        "account_number":
                                                            accNumController
                                                                .text,
                                                        "amount": num.parse(
                                                            amountCont.text
                                                                    .isNotEmpty
                                                                ? amountCont
                                                                    .text
                                                                : '0'),
                                                      },
                                                    ),
                                                  );
                                                },
                                                text: 'Withdraw',
                                                buttonStyle: CustomButtonStyles
                                                    .fillPurpleTL5,
                                                buttonTextStyle: theme
                                                    .textTheme.titleMedium!
                                                    .copyWith(
                                                  color: appTheme.whiteA700,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ],
                                      );
                                    });
                              },
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Colors.black26,
                                ),
                                child: CustomImageView(
                                  imagePath: IconsConstant.withdraw,
                                  height: 30,
                                  width: 30,
                                  color: appTheme.whiteA700,
                                ),
                              ),
                            ),
                            SizedBox(
                              width: 10.h,
                            ),
                            GestureDetector(
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(5),
                                  color: Colors.black26,
                                ),
                                child: Icon(
                                  Icons.history,
                                  size: 30,
                                  color: appTheme.whiteA700,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(
                    height: 15.v,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      border: Border.all(color: appTheme.gray300),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: const EdgeInsets.all(10),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const SizedBox(
                          height: 20,
                        ),
                        Text(
                          'Withdrawal Information',
                          style: theme.textTheme.titleLarge,
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        MyDropdownButtonFormField(
                          value: bank,
                          items: banks,
                          onChanged: (value) {
                            setState(() {
                              bank = value!;
                            });
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        MyTextField(
                          labelText: 'Account name',
                          controller: accNameController,
                          hintText: 'Awokunle Faith A',
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        MyTextField(
                          labelText: 'Account number',
                          controller: accNumController,
                          hintText: '6739584992',
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        MyDropdownButtonFormField(
                          value: accountType,
                          items: accountTypes,
                          onChanged: (value) {
                            setState(() {
                              accountType = value!;
                            });
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyDropdownButtonFormField extends StatelessWidget {
  const MyDropdownButtonFormField(
      {super.key, this.onChanged, required this.value, required this.items});
  final String value;
  final List<String> items;
  final void Function(String?)? onChanged;
  @override
  Widget build(BuildContext context) {
    return DropdownButtonFormField(
      decoration: InputDecoration(
        labelText: 'Account type',
        labelStyle: theme.textTheme.titleMedium?.copyWith(
          color: appTheme.blackGray,
        ),
        border: OutlineInputBorder(
          borderSide: BorderSide(color: appTheme.blueGray10001),
          borderRadius: BorderRadius.circular(
            5.0,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: appTheme.blueGray10001),
          borderRadius: BorderRadius.circular(
            5.0,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: appTheme.blueGray10001),
          borderRadius: BorderRadius.circular(
            5.0,
          ),
        ),
      ),
      value: value,
      items: items
          .map(
            (type) => DropdownMenuItem(
              value: type.toLowerCase(),
              child: Text(
                type,
                style: theme.textTheme.titleMedium,
              ),
            ),
          )
          .toList(),
      onChanged: onChanged,
    );
  }
}
