import 'package:api/api.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/widgets/custom_text_form_field.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:repository/profile/phone/phone.dart';

import '../../../../widgets/app_bar/appbar_title.dart';

class AddNewNumberScreen extends StatefulWidget {
  const AddNewNumberScreen({super.key, this.isEdit = false, this.phone});
  final bool isEdit;
  final UserPhone? phone;
  @override
  State<AddNewNumberScreen> createState() => _AddNewNumberScreenState();
}

class _AddNewNumberScreenState extends State<AddNewNumberScreen> {
  TextEditingController nameController = TextEditingController();

  TextEditingController idController = TextEditingController();

  List<String> dropdownItemList = ['Imei', 'Serial_number'];
  String category = '';
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  bool isLoading = false;
  @override
  void initState() {
    // TODO: implement initState
    if (widget.isEdit) {
      nameController.text = widget.phone!.phoneName!;
      idController.text = widget.phone!.idNumber!;
      category = widget.phone!.category!;
    }
    getImei();
    super.initState();
  }

  void getImei() async {
    DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
    AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
    if (kDebugMode) {
      print(androidInfo);
    }
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ModalProgressHUD(
        inAsyncCall: isLoading,
        progressIndicator: CircularProgressIndicator(
          color: theme.primaryColor,
        ),
        child: Scaffold(
          resizeToAvoidBottomInset: false,
          appBar: _buildAppBar(context),
          body: BlocListener<PhoneBloc, PhoneState>(
            listener: (context, state) {
              if (state is UserPhoneAddedState) {
                setState(() {
                  isLoading = false;
                });
                showToast(
                  context,
                  state.phone.message,
                );
                Navigator.pop(context, state.phone);
              } else if (state is UserPhoneUpdatedState) {
                setState(() {
                  isLoading = false;
                });
                if (kDebugMode) {
                  print('Phone success message: ${state.phone.message}');
                }
                showToast(
                  context,
                  state.phone.message,
                );
              } else if (state is PhoneFailure) {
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
                      horizontal: 15.h,
                      vertical: 21.v,
                    ),
                    child: Column(
                      children: [
                        CustomTextFormField(
                          borderDecoration:
                              TextFormFieldStyleHelper.outlineGrayFTL8,
                          //contentPadding: EdgeInsets.all(8.h),
                          controller: nameController,
                          hintText: "Preferred name",
                          textStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: appTheme.black900,
                            fontSize: 15.fSize,
                          ),
                          hintStyle: CustomTextStyles.bodySmallBlack9000412_1,
                        ),
                        SizedBox(height: 22.v),
                        CustomTextFormField(
                          controller: idController,
                          borderDecoration:
                              TextFormFieldStyleHelper.outlineGrayFTL8,
                          //contentPadding: EdgeInsets.all(8.h),
                          hintText: "Input",
                          hintStyle: CustomTextStyles.bodySmallBlack9000412_1,
                          textStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: appTheme.black900,
                            fontSize: 15.fSize,
                          ),
                          textInputAction: TextInputAction.done,
                        ),
                        SizedBox(height: 22.v),
                        CustomDropDown(
                          // icon: Container(
                          //   margin: EdgeInsets.fromLTRB(30.h, 18.v, 17.h, 15.v),
                          //   child: Icon(icon),
                          // ),
                          hintText: "Select category",
                          hintStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: appTheme.black900,
                            fontSize: 15.fSize,
                          ),
                          textStyle: theme.textTheme.bodyMedium?.copyWith(
                            color: appTheme.black900,
                            fontSize: 15.fSize,
                          ),
                          //value: category,
                          items: dropdownItemList,
                          onChanged: (value) {
                            setState(() {
                              category = value;
                            });
                          },
                        ),
                        SizedBox(height: 89.v),
                        CustomElevatedButton(
                          onPressed: () async {
                            setState(() {
                              isLoading = true;
                            });
                            final phoneBloc =
                                BlocProvider.of<PhoneBloc>(context);
                            final token = await TokenManager().getToken();
                            if (widget.isEdit) {
                              phoneBloc.add(
                                UpdateUserPhoneEvent(
                                  token!,
                                  widget.phone!.id!,
                                  {
                                    'phone_name': nameController.text,
                                    'category': category.toLowerCase(),
                                    'id_number': idController.text,
                                  },
                                ),
                              );
                            } else {
                              phoneBloc.add(
                                AddUserPhoneEvent(
                                  token!,
                                  {
                                    'phone_name': nameController.text,
                                    'category': category.toLowerCase(),
                                    'id_number': idController.text,
                                  },
                                ),
                              );
                            }
                            if (kDebugMode) {
                              print({
                                'phone_name': nameController.text,
                                'category': category.toLowerCase(),
                                'id_number': idController.text,
                              });
                            }
                          },
                          height: 53.v,
                          text: "Save",
                          buttonTextStyle:
                              CustomTextStyles.titleMediumWhiteA700,
                          margin: EdgeInsets.only(left: 9.h),
                          buttonStyle: CustomButtonStyles.fillPrimary,
                        ),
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
        icon: const Icon(Icons.arrow_back),
      ),
      centerTitle: true,
      title: const AppbarTitle(
        text: "New Input",
      ),
      //styleType: Style.bgShadow,
    );
  }
}
