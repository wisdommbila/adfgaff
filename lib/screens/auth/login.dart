import 'dart:convert';
import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:repository/profile/profile_bloc.dart';
import 'package:repository/profile/profile_events.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/register.dart';
import 'package:repository/auth/auth.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:twogeda/screens/auth/verifyotp.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:country_picker/country_picker.dart';

import 'package:twogeda/screens/intro/no_internet_screen.dart';
import 'package:internet_connection_checker/internet_connection_checker.dart';
import 'package:twogeda/widgets/textfield/togeda_textfield.dart';

import '../../APIServices/authentication_api_services.dart';
import '../../APIServices/user.dart';
import '../../widgets/SideBar/sidebar_layout.dart';
import '../../utils/connectivity_helper.dart';
import '../profile/presentation/edit_profile_info_screen/edit_profile_info_screen.dart';
import 'forgetpassword.dart';
import 'token_manager.dart';

enum LoginType { email, username, phone }

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final AuthenticationApiService signInApiService = AuthenticationApiService();
  final TokenManager tokenManager = TokenManager();

  bool _isObscured = true;
  bool _isChecked = false;
  String authToken = '';
  LoginType _currentLoginType = LoginType.email;

  TextEditingController emailOrPhoneNumberController = TextEditingController();
  TextEditingController passwordController = TextEditingController();
  SharedPreferences? _prefs;
  bool alreadyVerify = true;
  Country selectedCountry = Country.parse('NG'); // Default to Nigeria
  final _formSignUpKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _initPrefs();
  }

  bool _isLoading = false;

  Future<void> _initPrefs() async {
    _prefs = await SharedPreferences.getInstance();
  }

  String get _getTitle {
    switch (_currentLoginType) {
      case LoginType.email:
        return 'Sign-in with email';
      case LoginType.username:
        return 'Sign-in with username';
      case LoginType.phone:
        return 'sign-in with phone';
    }
  }

  String get _getInputHint {
    switch (_currentLoginType) {
      case LoginType.email:
        return 'Input email';
      case LoginType.username:
        return '@Username';
      case LoginType.phone:
        return 'Phone Number';
    }
  }

  void _switchLoginType(LoginType newType) {
    setState(() {
      _currentLoginType = newType;
      emailOrPhoneNumberController.clear(); // Clear input when switching
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      body: BlocListener<AuthBloc, AuthState>(
        listener: (_, state) async {
          if (state is LoggedInState) {
            setState(() {
              _isLoading = false;
            });

            await tokenManager.saveToken(state.user.data.token);
            await tokenManager.saveIsloggedIn(_isChecked);
            await tokenManager.saveRefreshToken(state.user.data.refresh);
            await tokenManager
                .saveUserInfo(jsonEncode(state.user.data.user.toJson()));
            // Handle the successful login, for example, by navigating to the next screen
            if (context.mounted) {
              if (!state.user.data.user.hasProfilePic!) {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const EditProfileInfoScreen(
                      isFromLogin: true,  // Pass true when coming from login
                    ),
                  ),
                );
                return;
              }
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(
                  builder: (context) => const SideBarLayout(),
                ),
              );
            }
          } else if (state is AuthErrorState) {
            setState(() {
              _isLoading = false;
            });
            log("error message: ${state.message}");
            showToast(context, state.message, true);

            if (state.message == 'Verify your email before you log in') {
              alreadyVerify = false;

              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text('Check the at the bottom of the screen',
                      style: TextStyle(color: Colors.white)),
                  backgroundColor: Colors.blueAccent,
                ),
              );
            }
          }
        },
        child: SingleChildScrollView(
          child: Form(
            key: _formSignUpKey,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: 182,
                      width: size.width,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x004f0da3), Color(0xff4f0da3)],
                        ),
                      ),
                      child: Image.asset(
                        'assets/sign-in-img.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 10,
                      ),
                      child: Row(
                        children: [
                          Image.asset(
                            'assets/2geda-logo.png',
                            width: 54,
                            height: 54,
                          ),
                          const SizedBox(
                            width: 10,
                          ),
                          const Column(
                            children: [
                              Text(
                                "Welcome Back, \nexplore fresh updates.",
                                style: TextStyle(
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 20,
                ),
                Container(
                  margin: const EdgeInsets.only(
                    top: 20,
                    right: 20,
                    left: 20,
                  ),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          _getTitle,
                          style: GoogleFonts.ubuntu(
                            fontWeight: FontWeight.w500,
                            fontSize: 17,
                            color: Colors.black,
                          ),
                        ),
                        const SizedBox(
                          height: 10,
                        ),
                        // Input field - changes based on login type
                        TogedaTextField(
                          controller: emailOrPhoneNumberController,
                          labelText: _getInputHint,
                          isPhoneNumber: _currentLoginType == LoginType.phone,
                          keyboardType: _currentLoginType == LoginType.phone
                              ? TextInputType.phone
                              : TextInputType.emailAddress,
                          onCountryChanged: (Country country) {
                            setState(() {
                              selectedCountry = country;
                            });
                          },
                          validator: (value) {
                            if (_currentLoginType == LoginType.email) {
                              // Email validation
                              if (value == null || value.isEmpty) {
                                return 'Please enter your email';
                              }
                              final emailRegex = RegExp(r'^[^@]+@[^@]+\.[^@]+');
                              if (!emailRegex.hasMatch(value)) {
                                return 'Please enter a valid email address';
                              }
                            } else if (_currentLoginType ==
                                LoginType.username) {
                              // Username validation
                              if (value == null || value.isEmpty) {
                                return 'Please enter your username';
                              }
                              if (value.length < 3) {
                                return 'Username must be at least 3 characters';
                              }
                            } else {
                              // Phone number validation
                              if (value == null || value.isEmpty) {
                                return 'Please enter your phone number';
                              }
                              if (value.length < 10) {
                                return 'Please enter a valid phone number';
                              }
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        TogedaTextField(
                          controller: passwordController,
                          labelText: "Password",
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _isObscured = !_isObscured;
                              });
                            },
                            icon: Icon(
                              _isObscured
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.grey,
                            ),
                          ),
                          obscureText: _isObscured,
                          keyboardType: TextInputType.text,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a password';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(
                          height: 20,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            TextButton(
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (_) => const ForgetPasswordPage(),
                                  ),
                                );
                              },
                              child: Text(
                                "Forgot password?",
                                style: theme.textTheme.titleMedium!.copyWith(
                                    color: appTheme.redA700,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400),
                              ),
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
                                Text(
                                  "Keep me signed in",
                                  style: theme.textTheme.titleMedium!.copyWith(
                                      color: Color(0xff797380),
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400),
                                ),
                              ],
                            ),
                          ],
                        ),

                        // Login type toggle buttons
                        const SizedBox(height: 20),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (_currentLoginType != LoginType.email)
                              TextButton(
                                onPressed: () =>
                                    _switchLoginType(LoginType.email),
                                child: Text("Use email",
                                    style: theme.textTheme.titleMedium!
                                        .copyWith(
                                            color: Color(0xff4e0ca2),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400)),
                              ),
                            if (_currentLoginType != LoginType.username)
                              TextButton(
                                onPressed: () =>
                                    _switchLoginType(LoginType.username),
                                child: Text("Use username",
                                    style: theme.textTheme.titleMedium!
                                        .copyWith(
                                            color: Color(0xff4e0ca2),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400)),
                              ),
                            if (_currentLoginType != LoginType.phone)
                              TextButton(
                                onPressed: () =>
                                    _switchLoginType(LoginType.phone),
                                child: Text("Use Phone number",
                                    style: theme.textTheme.titleMedium!
                                        .copyWith(
                                            color: Color(0xff4e0ca2),
                                            fontSize: 13,
                                            fontWeight: FontWeight.w400)),
                              ),
                          ],
                        ),

                        SizedBox(
                          height: MediaQuery.of(context).size.height * 0.1,
                        ),
                        Center(
                          child: TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => const RegisterPage(),
                                ),
                              );
                            },
                            child: Text("New here? Sign Up",
                                style: theme.textTheme.titleMedium!.copyWith(
                                    color: Colors.black,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w500)),
                          ),
                        ),
                        _isLoading
                            ? const Center(
                                child: CircularProgressIndicator(
                                  color: mypurple,
                                ),
                              )
                            : ElevatedButton(
                                onPressed: () async {
                                  _handleLogin();
                                },
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xff4e0ca2),
                                  minimumSize: const Size(500, 70),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(30),
                                  ),
                                ),
                                child: const Text(
                                  'Sign in',
                                  style: TextStyle(
                                    fontSize: 17,
                                    color: Colors.white,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                        SizedBox(height: 10.v),
                        if (!alreadyVerify)
                          Center(
                            child: TextButton(
                              onPressed: () {
                                final email =
                                    emailOrPhoneNumberController.text.trim();

                                if (!isValidEmail(email)) {
                                  showToast(
                                      context,
                                      "Please enter a valid email address.",
                                      true);
                                  return;
                                }

                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => VerifyOTPPage(
                                      email: email,
                                      isForgetPassword: false,
                                      phoneNumber: null,
                                    ),
                                  ),
                                );
                              },
                              child: const Text(
                                "Need to Verify? Click Here",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w900,
                                  color: Colors.orange,
                                ),
                              ),
                            ),
                          ),
                      ],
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

  Future<void> getUserToken() async {
    final token = await TokenManager().getToken();

    setState(() {
      authToken = token!;
    });

    await _getUser();
  }

  Future<void> _getUser() async {
    final profileBloc = context.read<ProfileBloc>();

    profileBloc.add(GetUserProfile(token: authToken));
  }

  Future<void> _handleLogin() async {
    if (_formSignUpKey.currentState!.validate()) {
      _formSignUpKey.currentState!.save();
      setState(() => _isLoading = true);

      // Check internet
      final hasConnection =
          await InternetConnectionChecker.instance.hasConnection;
      if (!hasConnection) {
        setState(() => _isLoading = false);
        showToast(context, "No internet connection.", true);
        return;
      }

      final input = emailOrPhoneNumberController.text.trim();
      final password = passwordController.text.trim();

      if (input.isEmpty || password.isEmpty) {
        setState(() => _isLoading = false);
        showToast(context, 'Please enter your credentials', true);
        return;
      }

      if (!mounted) return;
      setState(() => _isLoading = true);

      Map<String, dynamic> loginData;
      if (_currentLoginType == LoginType.email) {
        loginData = {'email': input, 'password': password};
      } else if (_currentLoginType == LoginType.username) {
        loginData = {'email': input, 'password': password};

        print(loginData);
      } else {
        // For phone, include country code
        final fullPhoneNumber = '+${selectedCountry.phoneCode}$input';
        loginData = {'email': fullPhoneNumber, 'password': password};
      }
      print(loginData);
      try {
        final authBloc = BlocProvider.of<AuthBloc>(context);
        authBloc.add(LoginEvent(info: loginData));

        await getUserToken();
      } catch (e) {
        print(e);
        // showToast(context, "Login failed. Please try again.", true);
        if (mounted) setState(() => _isLoading = false);
      }
    }
  }

  bool isValidEmail(String email) {
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    return emailRegex.hasMatch(email);
  }
}
