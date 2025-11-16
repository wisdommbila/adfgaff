import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:repository/auth/auth.dart';

import '../../../../widgets/app_bar/appbar_title.dart';
import '../../../../widgets/custom_text_form_field.dart';
import '../../../auth/login.dart';

class PrivacyAndSecurityPasswordScreen extends StatefulWidget {
  const PrivacyAndSecurityPasswordScreen({super.key});

  @override
  State<PrivacyAndSecurityPasswordScreen> createState() =>
      _PrivacyAndSecurityPasswordScreenState();
}

class _PrivacyAndSecurityPasswordScreenState
    extends State<PrivacyAndSecurityPasswordScreen> {
  TextEditingController passwordController = TextEditingController();

  TextEditingController newPasswordController = TextEditingController();

  TextEditingController confirmPasswordController = TextEditingController();

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();

  bool isLoading = false;
  bool secureExistingPassword = true;
  bool secureNewPassword = true;
  bool secureConfirmPassword = true;

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      progressIndicator: CircularProgressIndicator(
        color: theme.primaryColor,
      ),
      child: SafeArea(
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: _buildAppBar(context),
          body: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) async {
              if (state is AuthRequestCompletedState) {
                setState(() {
                  isLoading = false;
                });
                showToast(
                  context,
                  'Password updated',
                );
                try {
                  await TokenManager().deleteToken();
                  await TokenManager().deleteUserInfo();
                  if (context.mounted) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const LoginPage()),
                          (route) => false,
                    );
                  }
                } catch (e) {
                  debugPrint(e.toString());
                }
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
            child: SizedBox(
              width: SizeUtils.width,
              child: SingleChildScrollView(
                padding: EdgeInsets.only(
                  bottom: MediaQuery.of(context).viewInsets.bottom,
                ),
                child: Form(
                  key: _formKey,
                  child: Container(
                    width: double.maxFinite,
                    padding: EdgeInsets.symmetric(
                      horizontal: 12.h,
                      vertical: 13.v,
                    ),
                    child: Column(
                      children: [
                        _buildPassword(context),
                        SizedBox(height: 14.v),
                        _buildNewPassword(context),
                        SizedBox(height: 14.v),
                        _buildConfirmPassword(context),
                        SizedBox(height: 76.v),
                        _buildChangePassword(context),
                        SizedBox(height: 5.v),
                      ],
                    ),
                  ),
                ),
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
        icon: const Icon(
          Icons.arrow_back,
        ),
        color: theme.primaryColor,
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "Password",
      ),
      actions: [
        CustomImageView(
          imagePath: ImageConstant.appLogo,
          margin: EdgeInsets.only(right: 5.h),
        ),
      ],
    );
  }

  /// Section Widget
  Widget _buildPassword(BuildContext context) {
    return CustomTextFormField(
      controller: passwordController,
      labelText: "Existing password",
      labelStyle: CustomTextStyles.bodySmallBlack90004,
      textInputType: TextInputType.visiblePassword,
      obscureText: secureExistingPassword,
      borderDecoration: TextFormFieldStyleHelper.outlineGrayFTL84,
      filled: true,
      fillColor: appTheme.gray4000c,
      suffix: IconButton(
        onPressed: () {
          setState(() {
            secureExistingPassword = !secureExistingPassword;
          });
        },
        icon: const Icon(Icons.remove_red_eye_outlined),
      ),
    );
  }

  /// Section Widget
  Widget _buildNewPassword(BuildContext context) {
    return CustomTextFormField(
      controller: newPasswordController,
      labelText: "Create new password",
      labelStyle: CustomTextStyles.bodySmallBlack90004,
      textInputType: TextInputType.visiblePassword,
      obscureText: secureNewPassword,
      borderDecoration: TextFormFieldStyleHelper.outlineGrayFTL84,
      filled: true,
      fillColor: appTheme.gray4000c,
      suffix: IconButton(
        onPressed: () {
          setState(() {
            secureNewPassword = !secureNewPassword;
          });
        },
        icon: const Icon(Icons.remove_red_eye_outlined),
      ),
    );
  }

  /// Section Widget
  Widget _buildConfirmPassword(BuildContext context) {
    return CustomTextFormField(
      controller: confirmPasswordController,
      labelText: "Confirm password",
      labelStyle: CustomTextStyles.bodySmallBlack90004,
      textInputAction: TextInputAction.done,
      textInputType: TextInputType.visiblePassword,
      obscureText: secureConfirmPassword,
      borderDecoration: TextFormFieldStyleHelper.outlineGrayFTL84,
      filled: true,
      fillColor: appTheme.gray4000c,
      suffix: IconButton(
        onPressed: () {
          setState(() {
            secureConfirmPassword = !secureConfirmPassword;
          });
        },
        icon: const Icon(Icons.remove_red_eye_outlined),
      ),
    );
  }

  /// Section Widget
  Widget _buildChangePassword(BuildContext context) {
    return CustomElevatedButton(
        height: 58.v,
        text: "Change password",
        margin: EdgeInsets.only(right: 6.h),
        buttonStyle: CustomButtonStyles.fillPrimaryTL12,
        buttonTextStyle: theme.textTheme.bodyLarge!.copyWith(
          color: appTheme.whiteA700,
        ),
        //margin: EdgeInsets.symmetric(horizontal: 8.h),
        onPressed: () async {
          if (passwordController.text.isNotEmpty &&
              newPasswordController.text.isNotEmpty &&
              confirmPasswordController.text.isNotEmpty) {
            if (newPasswordController.text != confirmPasswordController.text) {
              showToast(
                context,
                'Password does\'nt match',
                true,
              );
            } else {
              setState(() {
                isLoading = true;
              });
              final authBloc = BlocProvider.of<AuthBloc>(context);
              final token = await TokenManager().getToken();
              authBloc.add(
                ChangePassword(
                  token: token!,
                  info: {
                    'old_password': passwordController.text,
                    'new_password': confirmPasswordController.text,
                  },
                ),
              );
            }
          } else {
            showToast(
              context,
              'Please enter a password',
              true,
            );
          }
        });
  }

  /// Navigates to the privacyAndSecurityPasswordOneScreen when the action is triggered.
  onTapChangePassword(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.privacyAndSecurityPasswordOneScreen);
  }
}
