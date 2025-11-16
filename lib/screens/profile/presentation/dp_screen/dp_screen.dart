import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

/// DpScreen is a stateless widget that displays a profile picture screen.
/// It consists of a custom app bar and a centered, circular profile image.
class DpScreen extends StatelessWidget {
  const DpScreen({
    super.key,
    required this.dp,
  });
  final String dp;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(
            Icons.arrow_back,
          ),
        ),
      ),
      body: SizedBox(
        width: SizeUtils.width, // Uses a custom width utility
        child: SingleChildScrollView(
          padding: EdgeInsets.only(
              top: 125
                  .v), // .v is likely a custom extension for vertical padding
          child: _buildProfileImage(dp),
        ),
      ),
    );
  }

  /// Builds the main profile image widget.
  ///
  /// Returns a [Widget] that displays a circular profile image.
  Widget _buildProfileImage(String dp) {
    return Container(
      margin: EdgeInsets.only(left: 3.h, bottom: 5.v),
      decoration: AppDecoration.fillBluegray100, // Custom decoration
      child: CustomImageView(
        imagePath: dp,
        width: 372.h,
        height: 372.v,
        radius: BorderRadius.circular(186.h),
      ),
    );
  }
}
