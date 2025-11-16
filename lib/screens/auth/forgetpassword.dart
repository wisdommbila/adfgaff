import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/verifyotp.dart';
import 'package:repository/auth/auth.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:country_picker/country_picker.dart';
import '../../constants/app_constants.dart';
import '../../widgets/textfield/togeda_textfield.dart';

class ForgetPasswordPage extends StatefulWidget {
  const ForgetPasswordPage({super.key});

  @override
  State<ForgetPasswordPage> createState() => _ForgetPasswordPageState();
}

class _ForgetPasswordPageState extends State<ForgetPasswordPage> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  bool isLoading = false;
  bool _isUsingPhoneNumber = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 1,
        backgroundColor: const Color(0xffD9D9D9).withAlpha(20),
        centerTitle: true,
        leading: GestureDetector(
          onTap: () {
            Navigator.pop(context);
          },
          child: Icon(
            Icons.arrow_back,
            color: Colors.black.withAlpha(60),
          ),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16.0),
            child: Image.asset(
              'assets/2geda-purple.png',
              width: 40,
              height: 40,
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
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => VerifyOTPPage(
                  email: _emailController.text,
                  isForgetPassword: true,
                  phoneNumber:
                      _isUsingPhoneNumber ? _phoneController.text : null,
                ),
              ),
            );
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
                Text("Reset your password",
                    style: theme.textTheme.titleMedium!.copyWith(
                        color: Colors.black,
                        fontSize: 17,
                        fontWeight: FontWeight.w500)),
                const SizedBox(height: 20),
                if (!_isUsingPhoneNumber)
                  TogedaTextField(
                    controller: _emailController,
                    labelText: 'Input email address',
                    keyboardType: TextInputType.emailAddress,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your email';
                      }
                      return null;
                    },
                  )
                else
                  TogedaTextField(
                    controller: _phoneController,
                    labelText: 'Phone Number',
                    isPhoneNumber: true,
                    keyboardType: TextInputType.phone,
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Please enter your phone number';
                      }
                      if (value.length < 10) {
                        return 'Please enter a valid phone number';
                      }
                      return null;
                    },
                  ),
                const SizedBox(height: 10),
                const Text(
                  "We'll send a verification code to your Phone number or email address to verify that you are 2geda with us.",
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                const SizedBox(height: 20),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    TextButton(
                      onPressed: () {
                        setState(() {
                          _isUsingPhoneNumber = !_isUsingPhoneNumber;
                          if (!_isUsingPhoneNumber) {
                            _phoneController.clear();
                          } else {
                            _emailController.clear();
                          }
                        });
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xff4e0ca2),
                      ),
                      child: Text(
                        _isUsingPhoneNumber
                            ? 'Use Email instead'
                            : 'Use Phone number instead',
                        style: const TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Handle username option if needed
                      },
                      style: TextButton.styleFrom(
                        foregroundColor: const Color(0xff4e0ca2),
                      ),
                      child: const Text(
                        'Use username instead',
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.4,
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
                        ForgotPassword(
                          info: {
                            'email': _emailController.text,
                            'phone': _isUsingPhoneNumber
                                ? _phoneController.text
                                : null,
                          },
                        ),
                      );
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xff4e0ca2),
                      minimumSize: const Size(500, 70),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      "Send code",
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
    );
  }
}
