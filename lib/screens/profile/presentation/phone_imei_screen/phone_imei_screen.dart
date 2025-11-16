import 'package:api/api.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/profile/presentation/phone_imei_screen/widgets/phoneimei_item_widget.dart';
import 'package:repository/profile/phone/phone.dart';

import '../../../../widgets/app_bar/appbar_title.dart';

class PhoneImeiScreen extends StatefulWidget {
  const PhoneImeiScreen({super.key, required this.phones});

  final List<UserPhone> phones;

  @override
  State<PhoneImeiScreen> createState() => _PhoneImeiScreenState();
}

class _PhoneImeiScreenState extends State<PhoneImeiScreen> {
  List<UserPhone> phones = [];
  bool isLoading = false;
  int deletedIndex = 0;
  @override
  void initState() {
    // TODO: implement initState
    phones = widget.phones;
    super.initState();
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
          appBar: _buildAppBar(context),
          body: BlocListener<PhoneBloc, PhoneState>(
            listener: (context, state) {
              if (state is UserPhoneDeletedState) {
                setState(() {
                  isLoading = false;
                  phones.removeAt(deletedIndex);
                });

                ///TODO: Show toast here.
                if (kDebugMode) {
                  print('Phone id deleted successfully');
                }
              } else if (state is PhoneFailure) {
                setState(() {
                  isLoading = false;
                });
                if (kDebugMode) {
                  print(state.message);
                }

                ///TODO: Show toast here.
              }
            },
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 18.h, vertical: 21.v),
              child: ListView.separated(
                physics: const NeverScrollableScrollPhysics(),
                shrinkWrap: true,
                separatorBuilder: (context, index) {
                  return SizedBox(height: 10.v);
                },
                itemCount: phones.length,
                itemBuilder: (context, index) {
                  return PhoneImeiItemWidget(
                    onDelete: () async {
                      setState(() {
                        isLoading = true;
                      });
                      final phoneBloc = BlocProvider.of<PhoneBloc>(context);
                      final token = await TokenManager().getToken();
                      phoneBloc.add(
                        DeleteUserPhoneEvent(
                          token!,
                          phones[index].id!,
                        ),
                      );
                    },
                    phone: phones[index],
                  );
                },
              ),
            ),
          ),
          //floatingActionButton: _buildFloatingActionButton(context),
        ),
      ),
    );
  }

  /// Section Widget
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return AppBar(
      //leadingWidth: 42.h,
      leading: IconButton(
        onPressed: () => Navigator.pop(context),
        icon: const Icon(Icons.arrow_back),
      ),
      centerTitle: true,
      title: const AppbarTitle(text: "Phone IMEI"),
      elevation: 3.0,
      backgroundColor: appTheme.whiteA700,
    );
  }

  /// Section Widget
  Widget _buildFloatingActionButton(BuildContext context) {
    return CustomFloatingButton(
      height: 50,
      width: 50,
      backgroundColor: appTheme.purple900,
      child: CustomImageView(
        imagePath: ImageConstant.imgGrid,
        height: 25.0.v,
        width: 25.0.h,
      ),
    );
  }

  /// Navigates to the phoneImeiSerialNumberScreen when the action is triggered.
  onTapArrowDown(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.phoneImeiSerialNumberScreen);
  }
}
