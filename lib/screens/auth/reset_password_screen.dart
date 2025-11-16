import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/login.dart';
import 'package:twogeda/screens/auth/verifyotp.dart';
import 'package:repository/auth/auth.dart';
import 'package:twogeda/widgets/SideBar/sidebar.dart';
import 'package:twogeda/widgets/custom_toast.dart';

import '../../constants/app_constants.dart';
import '../../utils/custom_snackbar.dart';
import '../../widgets/SideBar/sidebar_layout.dart';
import '../home/homepage.dart';

class ResetPasswordScreen extends StatefulWidget {
  const ResetPasswordScreen({super.key, required this.otp, required this.email,});
  final String otp;
  final String email;
  @override
  State<ResetPasswordScreen> createState() => _ResetPasswordScreenState();
}

class _ResetPasswordScreenState extends State<ResetPasswordScreen> {
  final TextEditingController password = TextEditingController();
  final TextEditingController confirmPassword = TextEditingController();
  bool isLoading = false;
  final _formKey = GlobalKey<FormState>();
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: appTheme.whiteA700, //
        centerTitle: true,
        title: Text('Reset Password', style: theme.textTheme.titleLarge,),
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
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (_) => const LoginPage(),
              ),
                  (route) => false,
            );
          } else if (state is AuthErrorState) {
            setState(() {
              isLoading = false;
            });
            showToast(context, state.message, true);
          }
        },
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  const Text(
                    "Reset your password",
                    style: TextStyle(
                      fontSize: 17,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                  const SizedBox(height: 20),
                  TextFormField(
                    controller: password,
                    decoration: InputDecoration(
                      labelText: 'New password', // Label text for the input field
                      hintText:
                      'Enter your new password', // Hint text for the input field
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                            8.0), // Set the border radius to 8
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your password';
                      }
                      // You can add more validation logic here as needed
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  TextFormField(
                    controller: confirmPassword,
                    onChanged: (value){
                      _formKey.currentState!.validate();
                    },
                    decoration: InputDecoration(
                      labelText: 'Confirm new password', // Label text for the input field
                      hintText:
                      'Confirm new password', // Hint text for the input field
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                            8.0), // Set the border radius to 8
                      ),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please confirm your password';
                      }
                      if(confirmPassword != password){
                        return 'password doesn\'t match';
                      }
                      // You can add more validation logic here as needed
                      return null;
                    },
                  ),
                  const SizedBox(
                    height: 20,
                  ),
                  const Text(
                    'Password must contain Capital and small letters, number or symbols.',
                    style: TextStyle(
                      fontSize: 13,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  // TextButton(
                  //   onPressed: () {
                  //     setState(() {
                  //       _isUsingPhoneNumber = !_isUsingPhoneNumber;
                  //     });
                  //   },
                  //   style: TextButton.styleFrom(
                  //     foregroundColor: const Color(0xff4e0ca2),
                  //   ),
                  //   child: Text(
                  //     _isUsingPhoneNumber
                  //         ? "Use Email instead"
                  //         : "Use Phone number instead",
                  //     style: const TextStyle(
                  //       fontSize: 17,
                  //       fontWeight: FontWeight.w500,
                  //     ),
                  //   ),
                  // ),
                  SizedBox(
                    height: MediaQuery.of(context).size.height *
                        0.5, // Adjust the fraction as needed
                  ),
                  if (isLoading)
                    const Center(
                      child: CircularProgressIndicator(
                        color: mypurple,
                      ),
                    )
                  else
                    ElevatedButton(
                      onPressed: () {
                        setState(() {
                          isLoading = true;
                        });
                        final authBloc = BlocProvider.of<AuthBloc>(context);
                        authBloc.add(
                          ResetPassword(
                            info: {
                              'password': password.text,
                              'otp': widget.otp,
                              'email': widget.email,
                            },
                          ),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor:
                        const Color(0xff4e0ca2), // Change background color
                        minimumSize:
                        const Size(500, 60), // Increase width and height
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(30), // Add border radius
                        ),
                      ),
                      child: const Text(
                        "Reset",
                        style: TextStyle(
                          fontSize: 17,
                          color: Colors.white,
                          fontWeight: FontWeight.w500,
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
