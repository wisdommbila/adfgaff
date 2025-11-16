import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http_parser/http_parser.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:repository/profile/profile.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import '../../../../widgets/custom_text_form_field.dart';

class VerificationScreen extends StatefulWidget {
  const VerificationScreen({super.key});

  @override
  State<VerificationScreen> createState() => _VerificationScreenState();
}

class _VerificationScreenState extends State<VerificationScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _professionController = TextEditingController();
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _link1Controller = TextEditingController();
  final TextEditingController _link2Controller = TextEditingController();
  final TextEditingController _link3Controller = TextEditingController();
  bool isLoading = false;
  PlatformFile? idImage;
  @override
  void dispose() {
    _nameController.dispose();
    _professionController.dispose();
    _link1Controller.dispose();
    _link2Controller.dispose();
    _link3Controller.dispose();
    super.dispose();
  }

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
          appBar: _buildAppBar(),
          body: _buildBody(),
        ),
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return CustomAppBar(
      leadingWidth: 43.h,
      leading: AppbarLeadingImage(
        onTap: (){
          Navigator.pop(context);
        },
        imagePath: ImageConstant.imgArrowDownBlack9000426x25,
        margin: EdgeInsets.only(
          left: 18.h,
        ),
      ),
      centerTitle: true,
      title: Text(
        'Verification',
        style: theme.textTheme.titleMedium!.copyWith(
          color: theme.primaryColor,
          fontSize: 20,
        ),
      ),
      actions: [_buildVerificationIcon()],
      styleType: Style.bgShadow,
    );
  }

  Widget _buildVerificationIcon() {
    return Container(
      height: 30.adaptSize,
      width: 30.adaptSize,
      margin: EdgeInsets.fromLTRB(0, 0, 26.h, 0),
      child: Stack(
        alignment: Alignment.center,
        children: [
          CustomImageView(
            imagePath: ImageConstant.imgStar1,
            height: 30.adaptSize,
            width: 30.adaptSize,
          ),
          CustomImageView(
            imagePath: ImageConstant.imgCheckCircle,
            height: 17.adaptSize,
            width: 17.adaptSize,
            margin: EdgeInsets.all(6.h),
          ),
        ],
      ),
    );
  }

  Widget _buildBody() {
    return BlocListener<ProfileBloc, ProfileState>(
      listener: (context, state) {
        if (state is ProfileVerifiedState) {
          setState(() {
            isLoading = false;
          });
          showToast(context, 'Verification sent');
        } else if (state is ProfileErrorState) {
          if (isLoading) {
            showToast(
              context,
              state.message,
              true,
            );
          }
          setState(() {
            isLoading = false;
          });
        }
      },
      child: SingleChildScrollView(
        padding: EdgeInsets.only(
          bottom: MediaQuery.of(context).viewInsets.bottom,
        ),
        child: Form(
          key: _formKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.h, vertical: 19.v),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(),
                SizedBox(height: 16.v),
                _buildInputFields(),
                SizedBox(height: 26.v),
                _buildLinkSection(),
                SizedBox(height: 11.v),
                _buildIDUploadSection(),
                SizedBox(height: 28.v),
                _buildSubmitButton(),
                SizedBox(height: 5.v),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: 11.h),
          child: Text(
            "Account Verification",
            style: CustomTextStyles.titleSmallBlack90004,
          ),
        ),
        SizedBox(height: 10.v),
        Container(
          width: 291.h,
          margin: EdgeInsets.only(left: 11.h, right: 43.h),
          child: Text(
            "To verify your account, certain procedures are required and that will determine if we'll verify your account or not",
            maxLines: 3,
            overflow: TextOverflow.ellipsis,
            style: CustomTextStyles.bodyMediumBlack90004,
          ),
        ),
      ],
    );
  }

  Widget _buildInputFields() {
    return Column(
      children: [
        _buildTextField(
          controller: _nameController,
          labelText: "Legal name",
        ),
        SizedBox(height: 14.v),
        _buildTextField(
          controller: _professionController,
          labelText: "Work or Profession",
          textInputAction: TextInputAction.done,
        ),
      ],
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String labelText,
    TextInputAction? textInputAction,
  }) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 8.h),
      child: CustomTextFormField(
        controller: controller,
        labelText: labelText,
        labelStyle: CustomTextStyles.bodyMediumBlack90004Light,
        textInputAction: textInputAction,
      ),
    );
  }

  Widget _buildLinkSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        _buildLinkInstructions(),
        SizedBox(height: 12.v),
        _buildLinkInputs(),
      ],
    );
  }

  Widget _buildLinkInstructions() {
    return Container(
      width: 332.h,
      margin: EdgeInsets.only(left: 11.h, right: 2.h),
      child: Text(
        "Please paste Three(3) Links where your name has been mentioned and your picture(s) Show clearly.\nThese context must be of a good reputation and contribution to the Community.",
        maxLines: 4,
        overflow: TextOverflow.ellipsis,
        style: CustomTextStyles.bodySmallBlack90004.copyWith(height: 1.44),
      ),
    );
  }

  Widget _buildLinkInputs() {
    return Column(
      children: [
        _buildLinkRow(1, _link1Controller),
        SizedBox(height: 5.v),
        Divider(thickness: 1, indent: 11.h),
        SizedBox(height: 22.v),
        _buildLinkRow(
          2,
          _link2Controller,
        ),
        SizedBox(height: 5.v),
        Divider(
          indent: 11.h,
          thickness: 1,
        ),
        SizedBox(height: 22.v),
        _buildLinkRow(3, _link3Controller),
        SizedBox(height: 5.v),
        Divider(
          indent: 11.h,
          thickness: 1,
        ),
      ],
    );
  }

  Widget _buildIDUploadSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          width: 256.h,
          margin: EdgeInsets.only(left: 11.h),
          child: Text(
            idImage != null
                ? '${idImage?.name}'
                : "Upload a clear front picture of any Government issued ID : Show details clearly.",
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: CustomTextStyles.bodySmallBlack9000412_1,
          ),
        ),
        SizedBox(height: 11.v),
        _buildSelectFileButton(),
      ],
    );
  }

  Widget _buildSelectFileButton() {
    return CustomElevatedButton(
      onPressed: () async {
        PlatformFile? image = await pickImageFromGallery();
        if (image != null) {
          setState(() {
            idImage = image;
          });
        } else {
          // Handle the case where the user canceled the picker
          if (kDebugMode) {
            print('No image selected');
          }
        }
      },
      height: 40.v,
      width: 141.h,
      text: "Select file",
      margin: EdgeInsets.only(left: 11.h),
      leftIcon: Container(
        margin: EdgeInsets.only(right: 5.h),
        child: CustomImageView(
          imagePath: ImageConstant.imgCamera,
          height: 25.adaptSize,
          width: 25.adaptSize,
        ),
      ),
      buttonStyle: CustomButtonStyles.fillBlack,
      buttonTextStyle: CustomTextStyles.bodyMediumWhiteA700_1,
    );
  }

  Widget _buildSubmitButton() {
    return Container(
      margin: EdgeInsets.only(left: 5.h),
      child: CustomElevatedButton(
        width: double.infinity,
        height: 70.v,
        text: "Send request",
        buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
          color: appTheme.whiteA700,
        ),
        onPressed: _handleSubmit,
      ),
    );
  }

  Widget _buildLinkRow(int linkNumber, TextEditingController controller) {
    return Padding(
      padding: EdgeInsets.only(left: 11.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Row(
              children: [
                Text(
                  "Link $linkNumber:- ",
                  style: theme.textTheme.titleMedium,
                ),
                Expanded(child: _buildLinkDisplay(controller)),
              ],
            ),
          ),
          CustomElevatedButton(
            height: 30.v,
            width: 68.h,
            text: "Paste",
            buttonStyle: CustomButtonStyles.fillPrimaryTL10,
            buttonTextStyle: CustomTextStyles.bodySmallWhiteA700Light,
            onPressed: () => _pasteLink(linkNumber, controller),
          ),
        ],
      ),
    );
  }

  Future<void> _pasteLink(
      int linkNumber, TextEditingController controller) async {
    ClipboardData? clipboardData =
        await Clipboard.getData(Clipboard.kTextPlain);
    if (clipboardData != null && clipboardData.text != null) {
      setState(() {
        controller.text = clipboardData.text!;
      });
    }
  }

  Widget _buildLinkDisplay(TextEditingController controller) {
    return Text(
      controller.text.isNotEmpty ? controller.text : 'No link pasted',
      style: theme.textTheme.titleMedium!.copyWith(color: theme.primaryColor),
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
    );
  }

  void _handleSubmit() async {
    if ((_formKey.currentState?.validate() ?? false) && idImage != null) {
      setState(() {
        isLoading = true;
      });
      final profileBloc = BlocProvider.of<ProfileBloc>(context);
      final token = await TokenManager().getToken();
      final data = FormData.fromMap({
        'legal_name': _nameController.text,
        'work': _professionController.text,
        'link1': _link1Controller.text,
        'link2': _link2Controller.text,
        'link3': _link3Controller.text,
        'id_image': await MultipartFile.fromFile(
          idImage!.path!,
          filename: idImage!.name,
          contentType: MediaType(
            'image',
            'jpeg',
          ),
        )
      });
      profileBloc.add(
        VerifyProfile(
          token: token!,
          data: data,
        ),
      );
      // Navigator.pushNamed(context, AppRoutes.sucessfulScreen);
    }
  }
}

Future<PlatformFile?> pickImageFromGallery() async {
  FilePickerResult? result = await FilePicker.platform.pickFiles(
    type: FileType.image,
  );
  if (result != null) {
    return result.files.first;
  } else {
    // User canceled the picker
    return null;
  }
}
