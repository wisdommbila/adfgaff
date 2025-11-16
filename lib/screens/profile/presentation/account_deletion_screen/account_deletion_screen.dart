
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/screens/auth/login.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:repository/auth/auth.dart';

import '../../../../widgets/app_bar/appbar_title.dart';

// ignore_for_file: must_be_immutable
class AccountDeletionScreen extends StatefulWidget {
  const AccountDeletionScreen({super.key});

  @override
  State<AccountDeletionScreen> createState() => _AccountDeletionScreenState();
}

class _AccountDeletionScreenState extends State<AccountDeletionScreen> {
  String youCanTemporarilyDeactivate = "";

  List<String> radioList = [
    "lbl_24_hours",
    "lbl_7_days",
    "lbl_1_month2",
    "lbl_6_months"
  ];

  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: SafeArea(
        child: Scaffold(
          appBar: _buildAppBar(context),
          body: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthRequestCompletedState) {
                setState(() {
                  isLoading = false;
                });
                showToast(
                  context,
                  'Account deleted',
                );
                TokenManager().deleteToken().then(
                      (value) => Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                        (route) => false,
                      ),
                    );
              } else if (state is AuthErrorState) {
                setState(() {
                  isLoading = false;
                });
                showToast(
                  context,
                  state.message,
                  true,
                );
              }
            },
            child: Container(
              width: double.maxFinite,
              padding: EdgeInsets.symmetric(horizontal: 12.h, vertical: 14.v),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    "You can permanently delete your account, note that your personal info and data are safely secured, but if you wish to delete your account kindly tap on the button below",
                    maxLines: 6,
                    textAlign: TextAlign.justify,
                    overflow: TextOverflow.ellipsis,
                    style: CustomTextStyles.bodyMedium_1
                        .copyWith(height: 1.40, fontSize: 17.fSize),
                  ),
                  const Spacer(flex: 37),
                  CustomElevatedButton(
                    text: "Delete my account",
                    height: 58.v,
                    margin: EdgeInsets.only(left: 9.h, right: 7.h),
                    buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
                      color: appTheme.whiteA700,
                    ),
                    buttonStyle: CustomButtonStyles.fillRedA,
                    onPressed: () async {
                      showDialog(
                          context: context,
                          builder: (context) {
                            return StatefulBuilder(
                                builder: (context, setNewState) {
                              return AlertDialog(
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.h),
                                ),
                                title: Text(
                                  'Delete Account',
                                  style: theme.textTheme.titleLarge,
                                ),
                                content: Text(
                                  'Are you sure you want to continue?',
                                  style: theme.textTheme.titleMedium,
                                ),
                                actions: [
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      CustomElevatedButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                        },
                                        margin: EdgeInsets.only(
                                          left: 9.h,
                                          right: 7.h,
                                        ),
                                        buttonTextStyle:
                                            theme.textTheme.bodyLarge!.copyWith(
                                                //color: appTheme.whiteA700,
                                                ),
                                        width: 120.h,
                                        buttonStyle:
                                            CustomButtonStyles.fillWhite,
                                        text: 'Cancel',
                                      ),
                                      CustomElevatedButton(
                                        onPressed: () async {
                                          setNewState(() {
                                            isLoading = true;
                                          });
                                          Navigator.pop(context);
                                          final authBloc =
                                              BlocProvider.of<AuthBloc>(
                                                  context);
                                          final token =
                                              await TokenManager().getToken();
                                          authBloc.add(
                                            DeleteAccount(
                                              token: token!,
                                            ),
                                          );
                                        },
                                        margin: EdgeInsets.only(
                                            left: 9.h, right: 7.h),
                                        buttonTextStyle:
                                            theme.textTheme.bodyLarge!.copyWith(
                                          color: appTheme.whiteA700,
                                        ),
                                        width: 120.h,
                                        buttonStyle:
                                            CustomButtonStyles.fillRedA,
                                        text: 'Confirm',
                                      ),
                                    ],
                                  ),
                                ],
                              );
                            });
                          });
                    },
                  ),
                  const Spacer(flex: 62)
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
        color: theme.primaryColor,
      ),
      centerTitle: true,
      title: const AppbarTitle(text: "Account Deletion"),
      actions: [
        CustomImageView(
          imagePath: ImageConstant.appLogo,
          margin: EdgeInsets.only(right: 5.h),
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildYouCanTemporarilyDeactivate(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(right: 248.h),
      child: Column(
        children: [
          Padding(
              padding: EdgeInsets.only(right: 5.h),
              child: CustomRadioButton(
                  text: "24 hours",
                  value: radioList[0],
                  groupValue: youCanTemporarilyDeactivate,
                  padding: EdgeInsets.symmetric(vertical: 2.v),
                  onChange: (value) {
                    youCanTemporarilyDeactivate = value;
                  })),
          Padding(
              padding: EdgeInsets.only(top: 12.v, right: 21.h),
              child: CustomRadioButton(
                  text: "7 days",
                  value: radioList[1],
                  groupValue: youCanTemporarilyDeactivate,
                  padding: EdgeInsets.symmetric(vertical: 1.v),
                  onChange: (value) {
                    youCanTemporarilyDeactivate = value;
                  })),
          Padding(
              padding: EdgeInsets.only(top: 12.v, right: 7.h),
              child: CustomRadioButton(
                  text: "1 month",
                  value: radioList[2],
                  groupValue: youCanTemporarilyDeactivate,
                  padding: EdgeInsets.symmetric(vertical: 2.v),
                  onChange: (value) {
                    youCanTemporarilyDeactivate = value;
                  })),
          Padding(
            padding: EdgeInsets.only(top: 12.v),
            child: CustomRadioButton(
              text: "6 months",
              value: radioList[3],
              groupValue: youCanTemporarilyDeactivate,
              padding: EdgeInsets.symmetric(vertical: 2.v),
              onChange: (value) {
                youCanTemporarilyDeactivate = value;
              },
            ),
          ),
        ],
      ),
    );
  }

  /// Navigates to the sucessfulOneScreen when the action is triggered.
  onTapDeactivateMyAccount(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.sucessfulOneScreen);
  }
}
