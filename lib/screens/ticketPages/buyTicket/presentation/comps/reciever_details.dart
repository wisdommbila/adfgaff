import 'dart:math';

import 'package:api/models/tickets/event.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/ticketPages/buyTicket/presentation/comps/payment_success.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../theme/custom_button_style.dart';
import '../../../../../theme/theme_helper.dart';
import '../../../../../utils/webview_page.dart';
import '../../../../../widgets/custom_elevated_button.dart';
import '../../../../../widgets/custom_toast.dart';
import 'make_payment.dart';

class ReceiverDetails extends StatefulWidget {
  const ReceiverDetails({
    super.key,
    required this.event,
    required this.totalCost,
    required this.selectedTickets,
  });

  final Event event;
  final Map<String, int> selectedTickets;
  final num totalCost;

  @override
  State<ReceiverDetails> createState() => _ReceiverDetailsState();
}

class _ReceiverDetailsState extends State<ReceiverDetails> {
  bool _isChecked = false;
  TextEditingController firstName = TextEditingController();
  TextEditingController lastName = TextEditingController();
  TextEditingController emailAddress = TextEditingController();
  TextEditingController address = TextEditingController();

  final _formKey = GlobalKey<FormState>();
  bool isLoading = false;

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
            'Receiver Details',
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
          listener: (context, state) async {
            if (state is TicketPurchaseState) {
              setState(() {
                isLoading = false;
              });
              final success = await Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => WebViewPage(
                    paymentUrl: state.ticket.paystack.authorizationUrl,
                  ),
                ),
              );
              if (success) {
                if (context.mounted) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PaymentSuccess(),
                    ),
                  );
                }
              } else {
                if (context.mounted) {
                  showToast(context, 'Failed please try again', true);
                }
              }
            } else if (state is TicketFailureState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message, true);
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Form(
                key: _formKey,
                child: Column(
                  children: [
                    Text(
                      "Enter receiver details to continue ticket purchase",
                      style: theme.textTheme.titleMedium,
                    ),
                    const SizedBox(
                      height: 20,
                    ),
                    MyTextField(
                      labelText: 'First Name',
                      hintText: 'Enter your first name',
                      controller: firstName,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    MyTextField(
                      labelText: 'Last Name',
                      hintText: 'Enter your last name',
                      controller: lastName,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    MyTextField(
                      labelText: 'Email Address',
                      hintText: 'Enter your email address',
                      controller: emailAddress,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    MyTextField(
                      labelText: 'Address',
                      hintText: 'Enter your address',
                      controller: address,
                    ),
                    SizedBox(
                      height: 10.v,
                    ),
                    Row(
                      children: [
                        Checkbox(
                          value: _isChecked,
                          onChanged: (newValue) {
                            setState(() {
                              _isChecked = newValue!;
                            });
                          },
                        ),
                        Text.rich(
                          TextSpan(
                            text: "I have read and agreed to ",
                            style: const TextStyle(
                              fontSize: 12.5,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                            children: [
                              TextSpan(
                                text: "terms & conditions",
                                style: theme.textTheme.titleMedium!.copyWith(
                                  color: theme.primaryColor,
                                  fontSize: 12.5,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    const url =
                                        'https://example.com/terms_and_conditions';
                                    if (await canLaunch(url)) {
                                      await launch(url);
                                    } else {
                                      throw 'Could not launch $url';
                                    }
                                  },
                              ),
                              const TextSpan(text: " and the \n"),
                              TextSpan(
                                text: "privacy policy",
                                style: theme.textTheme.titleMedium!.copyWith(
                                  color: theme.primaryColor,
                                  fontSize: 12.5,
                                ),
                                recognizer: TapGestureRecognizer()
                                  ..onTap = () async {
                                    const url =
                                        'https://example.com/privacy_policy';
                                    if (await canLaunch(url)) {
                                      await launch(url);
                                    } else {
                                      throw 'Could not launch $url';
                                    }
                                  },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    SizedBox(
                      height: 30.v,
                    ),
                    CustomElevatedButton(
                      onPressed: () async {
                        if (_formKey.currentState!.validate()) {
                          if (!_isChecked) {
                            showToast(
                              context,
                              'Please agree to terms & conditions',
                              true,
                            );
                            return;
                          }

                          final token = await TokenManager().getToken();

                          // Build tickets array dynamically from selectedTickets
                          final ticketsArray = widget.selectedTickets.entries
                              .where((e) => e.value > 0)
                              .map((e) => {
                            "ticket_type": e.key,
                            "quantity": e.value,
                          })
                              .toList();

                          final Map<String, dynamic> data = {
                            "event": {
                              "name": widget.event.title,
                              "description": widget.event.description
                            },
                            "first_name": firstName.text,
                            "last_name": lastName.text,
                            "email": emailAddress.text,
                            "address": address.text,
                            "tickets": ticketsArray,
                            "amount": "${widget.totalCost}"
                          };

                          if (context.mounted) {
                            setState(() {
                              isLoading = true;
                            });
                            context.read<TicketCubit>().buyEvent(
                              eventId: widget.event.id,
                              token: token!,
                              data: data,
                            );
                          }
                        }
                      },
                      text: 'Checkout',
                      height: 50,
                      width: 244,
                      buttonStyle: CustomButtonStyles.fillPurpleTL10,
                      buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                        color: appTheme.whiteA700,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class MyTextField extends StatelessWidget {
  const MyTextField({
    super.key,
    this.maxLines = 1,
    this.keyboardType = TextInputType.text,
    this.readOnly = false,
    this.onTap,
    this.prefixIcon,
    required this.labelText,
    required this.controller,
    required this.hintText,
  });
  final String hintText;
  final String labelText;
  final TextEditingController controller;
  final int maxLines;
  final bool readOnly;
  final TextInputType keyboardType;
  final VoidCallback? onTap;
  final Widget? prefixIcon;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      onTap: onTap,
      keyboardType: keyboardType,
      controller: controller,
      maxLines: maxLines,
      readOnly: readOnly,
      decoration: InputDecoration(
        prefixIcon: prefixIcon,
        labelStyle: theme.textTheme.titleMedium?.copyWith(
          color: appTheme.blackGray,
        ),
        labelText: labelText,
        hintStyle:
        theme.textTheme.titleMedium?.copyWith(color: appTheme.gray700),
        hintText: hintText,
        border: OutlineInputBorder(
          borderSide: BorderSide(color: appTheme.blueGray10001),
          borderRadius: BorderRadius.circular(5.0),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: appTheme.blueGray10001),
          borderRadius: BorderRadius.circular(5.0),
        ),
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: appTheme.blueGray10001),
          borderRadius: BorderRadius.circular(5.0),
        ),
      ),
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Please enter your $labelText';
        }
        if (labelText == 'Email Address') {
          final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
          if (!emailRegex.hasMatch(value)) {
            return 'Please enter a valid email address';
          }
        }
        return null;
      },
    );
  }
}