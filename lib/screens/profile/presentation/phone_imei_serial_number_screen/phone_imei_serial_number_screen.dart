import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:twogeda/screens/profile/presentation/add_new_screen/add_new_screen.dart';
import 'package:twogeda/screens/profile/presentation/phone_imei_screen/phone_imei_screen.dart';
import 'package:twogeda/widgets/app_bar/appbar_title.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:repository/profile/phone/phone.dart';
import 'package:shimmer/shimmer.dart';

class PhoneImeiSerialNumberScreen extends StatefulWidget {
  const PhoneImeiSerialNumberScreen({super.key});

  @override
  State<PhoneImeiSerialNumberScreen> createState() =>
      _PhoneImeiSerialNumberScreenState();
}

class _PhoneImeiSerialNumberScreenState
    extends State<PhoneImeiSerialNumberScreen> {
  List<UserPhone> imei = [];
  List<UserPhone> serialNumber = [];
  bool isLoading = true;
  bool onError = false;
  String errorMessage = '';

  @override
  void initState() {
    // TODO: implement initState
    getPhoneList(context);
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: _buildAppBar(context),
        body: SizedBox(
          width: double.maxFinite,
          child: BlocListener<PhoneBloc, PhoneState>(
            listener: (context, state) {
              if (state is UserPhonesLoadedState) {
                final phones = state.phones.data;
                setState(() {
                  isLoading = false;
                  imei = phones
                      .where((element) => element.category == 'imei')
                      .toList();
                  serialNumber = phones
                      .where((element) => element.category == 'serial_number')
                      .toList();
                });
              } else if (state is PhoneFailure) {
                if (context.mounted) {
                  setState(() {
                    isLoading = false;
                    onError = true;
                    errorMessage = state.message;
                  });
                }
              }
            },
            child: isLoading
                ? const PhoneLoadingShimmer()
                : onError
                    ? CustomErrorWidget(
                        title: errorMessage,
                      )
                    : Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SizedBox(height: 15.v),
                          ImeiCard(
                            onTap: () {
                              onError = false;
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PhoneImeiScreen(
                                    phones: imei,
                                  ),
                                ),
                              );
                            },
                            title: "Phone IMEI",
                            subTitle: imei.length.toString(),
                          ),
                          SizedBox(
                            height: 12.v,
                          ),
                          ImeiCard(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => PhoneImeiScreen(
                                    phones: serialNumber,
                                  ),
                                ),
                              );
                            },
                            title: "Serial number",
                            subTitle: serialNumber.length.toString(),
                          ),
                          SizedBox(
                            height: 12.v,
                          ),
                        ],
                      ),
          ),
        ),
        floatingActionButton: _buildFloatingActionButton(context),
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
        text: "Phone IMEI/ Gadget serial no",
      ),
      //styleType: Style.bgShadow,
    );
  }

  /// Section Widget
  Widget _buildFloatingActionButton(BuildContext context) {
    return CustomFloatingButton(
      onTap: () async {
        final result = Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => const AddNewNumberScreen(),
          ),
        );
        setState(() {});
      },
      height: 50,
      width: 50,
      radius: BorderRadius.circular(100),
      backgroundColor: appTheme.purple900,
      child: CustomImageView(
        imagePath: ImageConstant.imgGrid,
        height: 25.0.v,
        width: 25.0.h,
      ),
    );
  }

  /// Navigates to the phoneImeiScreen when the action is triggered.
  onTapFrame(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.phoneImeiScreen);
  }

  /// Navigates to the serialNumberScreen when the action is triggered.
  onTapFrame1(BuildContext context) {
    // Navigator.pushNamed(context, AppRoutes.serialNumberScreen);
  }
}

void getPhoneList(BuildContext context) async {
  final phoneBloc = BlocProvider.of<PhoneBloc>(context);
  final token = await TokenManager().getToken();
  phoneBloc.add(GetUserPhonesEvent(token!));
}

class ImeiCard extends StatelessWidget {
  const ImeiCard(
      {super.key, this.onTap, required this.title, required this.subTitle});
  final void Function()? onTap;
  final String title;
  final String subTitle;
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: 18.h),
        padding: EdgeInsets.symmetric(horizontal: 9.h, vertical: 8.v),
        decoration: AppDecoration.outlineOnPrimary2.copyWith(
          borderRadius: BorderRadiusStyle.roundedBorder5,
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 1.v),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: CustomTextStyles.bodyMedium14,
                  ),
                  SizedBox(
                    height: 4.v,
                  ),
                  Text(
                    "$subTitle entries",
                    style: CustomTextStyles.bodySmallYellow900,
                  ),
                ],
              ),
            ),
            Icon(
              FontAwesomeIcons.chevronRight,
              color: appTheme.black900,
              size: 20.adaptSize,
            ),
          ],
        ),
      ),
    );
  }
}

class PhoneLoadingShimmer extends StatelessWidget {
  const PhoneLoadingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      physics: const NeverScrollableScrollPhysics(),
      shrinkWrap: true,
      separatorBuilder: (context, index) {
        return SizedBox(height: 10.v);
      },
      itemCount: 2,
      itemBuilder: (context, index) {
        return Shimmer.fromColors(
          baseColor: appTheme.gray300,
          highlightColor: appTheme.whiteA700,
          child: Container(
            height: 65.v,
            width: double.infinity,
            margin: EdgeInsets.all(10.v),
            decoration: BoxDecoration(
              color: appTheme.whiteA700,
              borderRadius: BorderRadius.circular(10.v),
            ),
          ),
        );
      },
    );
  }
}

class ErrorWidget extends StatelessWidget {
  const ErrorWidget({
    super.key,
    required this.title,
  });
  final String title;
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Text(title),
    );
  }
}
