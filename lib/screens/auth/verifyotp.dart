import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/login.dart';
import 'package:twogeda/screens/auth/reset_password_screen.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:repository/auth/auth.dart';

import 'token_manager.dart';

class VerifyOTPPage extends StatefulWidget {
  const VerifyOTPPage({
    super.key,
    required this.email,
    this.isForgetPassword = false,
    this.phoneNumber,
  });
  final String email;
  final String? phoneNumber;
  final bool isForgetPassword;
  @override
  State<VerifyOTPPage> createState() => _VerifyOTPPageState();
}

class _VerifyOTPPageState extends State<VerifyOTPPage> {
  final TextEditingController _otpController = TextEditingController();
  int countdown = 150; // 2 and half minutes in seconds
  bool isResendDisabled = false; // Add this variable
  bool isResend = false;
  bool isLoading = false;
  late Timer timer;

  Future<void> resendOTP() async {
    if (isResendDisabled) {
      return;
    }

    isResendDisabled = true; // Disable the Resend button
    isResend = true;
    countdown = 150; // Restart the countdown
    startCountdown();
    final authBloc = BlocProvider.of<AuthBloc>(context);
    final token = await TokenManager().getToken();

    if (token == null) {
      // Handle the case where the token is not available.
      // You might want to navigate the user to the login screen.
      return;
    }
    authBloc.add(
      ResendOtp(
        verificationType: 'account_verification',
        token: token,
      ),
    );
    if (context.mounted) {
      showToast(context, 'Requesting new otp..');
    }
  }

  @override
  void initState() {
    super.initState();
    startCountdown();
  }

  void startCountdown() {
    timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        if (countdown > 0) {
          countdown--;
        } else {
          timer.cancel(); // Stop the countdown when it reaches 0
          isResendDisabled = false; // Enable the Resend button
        }
      });
    });
  }

  @override
  void dispose() {
    timer.cancel();
    super.dispose();
  }

  String formatDuration(Duration duration) {
    String twoDigits(int n) => n.toString().padLeft(2, '0');
    String minutes = twoDigits(duration.inMinutes.remainder(60));
    String seconds = twoDigits(duration.inSeconds.remainder(60));
    return '$minutes:$seconds';
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: Scaffold(
        appBar: AppBar(
          elevation: 1,
          backgroundColor:
              const Color(0x33d9d9d9), // Set the background color to grey
          leading: GestureDetector(
            onTap: () {
              // Handle back button press here (e.g., pop the current screen)
              Navigator.pop(context);
            },
            child: const Icon(
              Icons.arrow_back, // Use the back icon of your choice
              color: Colors.black, // Customize the color
            ),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.only(right: 16.0), // Adjust the spacing
              child: Image.asset(
                'assets/2geda-purple.png', // Replace with your logo asset
                width: 40, // Adjust the width as needed
                height: 40, // Adjust the height as needed
              ),
            ),
          ],
        ),
        body: BlocListener<AuthBloc, AuthState>(
          listener: (context, state) {
            if (state is AuthRequestCompletedState) {
              setState(() {
                isLoading = false;
              });
              if (isResend) {
                showToast(context, 'Otp sent');
                setState(() {
                  isResend = false;
                });
              } else {
                showToast(context, 'Verified');
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                    builder: (_) => const LoginPage(),
                  ),
                  (route) => false,
                );
              }
            } else if (state is AuthErrorState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message, true);
            }
          },
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text("Please verify your email/phone number",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                      )),
                  const SizedBox(height: 10),
                  const Text(
                    "We sent an otp code to your email/phone number",
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 20),
                  PinCodeTextField(
                    appContext: context,
                    length: 5, // Define the length of the OTP
                    controller: _otpController,
                    onChanged: (otp) {
                      // Handle OTP changes
                    },
                    pinTheme: PinTheme(
                      shape: PinCodeFieldShape.box,
                      borderRadius: BorderRadius.circular(5),
                      fieldHeight: 55,
                      fieldWidth: 53,
                      activeFillColor: const Color(
                        0xff4f0da3,
                      ), // Set the filled color to purple
                      inactiveFillColor: Colors
                          .transparent, // Make the inactive (unfilled) boxes transparent
                      activeColor: const Color(
                        0xff4f0da3,
                      ), // Set the border color to purple when active
                      inactiveColor: const Color(
                        0xff4f0da3,
                      ), // Set the border color to purple when inactive
                      selectedColor: const Color(
                        0xff4f0da3,
                      ), // Set the border color when selected
                      selectedFillColor: const Color(
                        0xff4f0da3,
                      ), // Set the filled color when selected
                    ),
                    keyboardType: TextInputType.number,
                    autoFocus: true,
                    animationType: AnimationType.fade,
                    animationDuration: const Duration(milliseconds: 300),
                    textStyle: const TextStyle(
                      fontSize: 20,
                      color: Colors.white,
                    ),
                    enableActiveFill: true,
                    onCompleted: (value) {
                      String otp = value;
                      setState(() {
                        isLoading = true;
                      });
                      if (widget.isForgetPassword) {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => ResetPasswordScreen(
                              email: widget.email,
                              otp: otp,
                            ),
                          ),
                        );
                      } else {
                        final authBloc = BlocProvider.of<AuthBloc>(context);
                        authBloc.add(
                          VerifyAccount(
                            info: {
                              'email': widget.email.isEmpty ? widget.phoneNumber : widget.email,
                              'otp': otp,
                            },
                          ),
                        );
                      }
                    },
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          formatDuration(
                            Duration(
                              seconds: countdown,
                            ),
                          ),
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        const SizedBox(height: 20),
                        TextButton(
                          onPressed: countdown == 0 ? resendOTP : null,
                          child: const Text(
                            "Didn’t get code?  Resend code",
                            style: TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              decoration: TextDecoration
                                  .underline, // Underline the text
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height * 0.4,
                  ),
                  ElevatedButton(
                    onPressed: _otpController.text.length ==
                            5 // Check if OTP is filled
                        ? () {
                            String otp = _otpController.text;
                            setState(() {
                              isLoading = true;
                            });
                            if (widget.isForgetPassword) {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => ResetPasswordScreen(
                                    email: widget.email,
                                    otp: otp,
                                  ),
                                ),
                              );
                            } else {
                              final authBloc =
                                  BlocProvider.of<AuthBloc>(context);
                              authBloc.add(
                                VerifyAccount(
                                  info: {
                                    'email': widget.email,
                                    'otp': otp,
                                  },
                                ),
                              );
                            }
                          }
                        : null, // Set onPressed to null to disable the button if OTP is not filled
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith<Color>(
                        (states) {
                          if (states.contains(WidgetState.disabled)) {
                            // Set the color for the disabled state here
                            return const Color(
                              0x7f4e0ca2,
                            ); // Replace with your desired color
                          }
                          return const Color(
                            0xff4e0ca2,
                          ); // Color for the enabled state
                        },
                      ),
                      minimumSize: WidgetStateProperty.all(const Size(500, 60)),
                      shape: WidgetStateProperty.all<RoundedRectangleBorder>(
                        RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                    ),
                    child: const Text(
                      "Verify",
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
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
