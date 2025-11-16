import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/screens/auth/login.dart';
import 'package:twogeda/screens/auth/verifyotp.dart';
import 'package:twogeda/widgets/textfield/togeda_textfield.dart';
import 'package:country_picker/country_picker.dart';
import 'package:twogeda/screens/intro/no_internet_screen.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import '../../APIServices/authentication_api_services.dart';
import '../../constants/app_constants.dart';
import '../../theme/theme_helper.dart';
import '../../utils/connectivity_helper.dart';
import '../../widgets/custom_toast.dart';
import 'token_manager.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final AuthenticationApiService registrationApiService =
      AuthenticationApiService();
  final TokenManager tokenManager = TokenManager();

  bool _isObscured = true;
  bool _isUsingPhoneNumber = false;
  final FocusNode _emailFocusNode = FocusNode();
  bool _showNotice = false;

  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _referralController = TextEditingController();
  Country selectedCountry = Country.parse('NG'); // Default to Nigeria

  final _formSignUpKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _emailFocusNode.addListener(() {
      setState(() {
        _showNotice = _emailFocusNode.hasFocus;
      });
    });
  }

  @override
  void dispose() {
    _emailController.dispose();
    _phoneController.dispose();
    _usernameController.dispose();
    _passwordController.dispose();
    _referralController.dispose();
    _emailFocusNode.dispose();
    _showNotice = false;
    super.dispose();
  }

  bool _isLoading = false;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
        appBar: AppBar(
          elevation: 1,
          backgroundColor: appTheme.whiteA700,
          centerTitle: true,
          leading: GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: const Icon(
              Icons.arrow_back,
              color: Colors.black,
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
          listener: (context, state) async {
            if (state is RegisteredState) {
              setState(() {
                _isLoading = false;
              });
              // await tokenManager.saveToken(state.user.data.token);
              if (context.mounted) {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => VerifyOTPPage(
                      email: _emailController.text,
                      phoneNumber:
                          _isUsingPhoneNumber ? '+${selectedCountry.phoneCode}${_phoneController.text.trim()}' : null,
                    ),
                  ),
                );
              }
            } else if (state is AuthErrorState) {
              setState(() {
                _isLoading = false;
              });
              showToast(context, state.message, true);
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0),
            child: SingleChildScrollView(
              child: Form(
                key: _formSignUpKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 20),
                    Text(
                        _isUsingPhoneNumber
                            ? 'Sign up with Phone'
                            : 'Sign up with email',
                        style: GoogleFonts.ubuntu(
                          fontWeight: FontWeight.w500,
                          fontSize: 17,
                          color: Colors.black,
                        )),
                    const SizedBox(height: 20),
                    if (!_isUsingPhoneNumber)
                      TogedaTextField(
                        controller: _emailController,
                        labelText: 'Input email address',
                        keyboardType: TextInputType.emailAddress,
                        validator: (value) {
                          // if (value == null || value.isEmpty) {
                          //   return 'Please enter your email';
                          // }
                          // if (!isValidEmail(value)) {
                          //   return 'Please enter a valid email address.';
                          // }
                          return null;
                        },
                      )
                    else
                      TogedaTextField(
                        controller: _phoneController,
                        labelText: 'Phone Number',
                        isPhoneNumber: true,
                        keyboardType: TextInputType.phone,
                        onCountryChanged: (Country country) {
                          setState(() {
                            selectedCountry = country;
                          });
                        },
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
                    Text(
                      "We'll verify the ${_isUsingPhoneNumber ? 'Phone number' : 'email'} provided to be sure it belongs to you",
                      style: const TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w300,
                      ),
                    ),
                    const SizedBox(height: 20),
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
                    const SizedBox(height: 20),
                    TogedaTextField(
                      controller: _usernameController,
                      labelText: 'Username',
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter your username';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TogedaTextField(
                      controller: _passwordController,
                      labelText: 'Create password',
                      obscureText: _isObscured,
                      suffixIcon: IconButton(
                        onPressed: () {
                          setState(() {
                            _isObscured = !_isObscured;
                          });
                        },
                        icon: Icon(
                          _isObscured ? Icons.visibility : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                      ),
                      keyboardType: TextInputType.text,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter a password';
                        }
                        return null;
                      },
                    ),
                    const SizedBox(height: 20),
                    TogedaTextField(
                      controller: _referralController,
                      labelText: 'Referral Code (Optional)',
                      keyboardType: TextInputType.text,
                    ),
                    const SizedBox(height: 20),
                    Text.rich(
                      TextSpan(
                        text: "Already have an account? ",
                        style: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w300,
                        ),
                        children: [
                          TextSpan(
                            text: "Sign in",
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w500,
                              color: Color(0xff4e0ca2),
                            ),
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const LoginPage(),
                                  ),
                                );
                              },
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: MediaQuery.of(context).size.height * 0.1),
                    _isLoading
                        ? const Center(
                            child: CircularProgressIndicator(
                              color: mypurple,
                            ),
                          )
                        : ElevatedButton(
                            onPressed: () {
                              _handleRegistration(context);
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xff4e0ca2),
                              minimumSize: const Size(500, 70),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(30),
                              ),
                            ),
                            child: const Text(
                              "Continue",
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
        ));
  }

  Future<void> _handleRegistration(BuildContext context) async {
    if (_formSignUpKey.currentState!.validate()) {
      _formSignUpKey.currentState!.save();
      setState(() => _isLoading = true);

      // Validate inputs
      if (_usernameController.text.isEmpty ||
          _passwordController.text.isEmpty ||
          (_emailController.text.isEmpty && _phoneController.text.isEmpty)) {
        setState(() => _isLoading = false);
        showToast(context, "Please fill in all required fields", true);
        return;
      }

      // if (!_isUsingPhoneNumber && !isValidEmail(_emailController.text.trim())) {
      //   setState(() => _isLoading = false);
      //   showToast(context, "Please enter a valid email address", true);
      //   return;
      // }

      // Check internet
      final hasConnection =
          await InternetConnectionChecker.instance.hasConnection;
      if (!hasConnection) {
        showToast(context, "No internet connection.", true);
        return;
      }

      if (!mounted) return;
      setState(() => _isLoading = true);

      final phone = _isUsingPhoneNumber
          ? '+${selectedCountry.phoneCode}${_phoneController.text.trim()}'
          : null;
      final referral = _referralController.text.trim().isNotEmpty
          ? _referralController.text.trim()
          : null;
      final email = _emailController.text.trim().isNotEmpty
          ? _emailController.text.trim()
          : null;

      try {
        Map<String, dynamic> info = {
          'email': email,
          'password': _passwordController.text.trim(),
          'username': _usernameController.text.trim(),
          'phone_number': phone,
          'referred_code': referral,
        };

        final authBloc = BlocProvider.of<AuthBloc>(context);
        authBloc.add(RegisterEvent(info: info));
      } catch (e) {
        showToast(context, "Registration failed. Please try again.", true);
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  bool isValidEmail(String email) {
    // __define-ocg__
    final varOcg = RegExp(r'^[A-Za-z0-9._-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,4}$');
    return varOcg.hasMatch(email);
  }
}
