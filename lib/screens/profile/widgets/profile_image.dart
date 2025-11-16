import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/screens/profile/presentation/dp_screen/dp_screen.dart';

import '../../../core/app_export.dart';

class ProfileImage extends StatefulWidget {
  const ProfileImage({
    super.key,
    required this.onEdit,
    this.getCoverImage,
    this.getProfileImage,
    this.profileImage = '',
    this.coverImage = '',
  });
  final Function(XFile)? getCoverImage;
  final Function(XFile)? getProfileImage;
  final String profileImage;
  final String coverImage;
  final bool onEdit;
  @override
  State<ProfileImage> createState() => _ProfileImageState();
}

class _ProfileImageState extends State<ProfileImage> {
  final ImagePicker _picker = ImagePicker();
  XFile? _coverImage;
  XFile? _profileImage;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: SizeUtils.height * 0.16,
      child: Stack(
        children: [
          Container(
            height: SizeUtils.height * 0.13,
            width: SizeUtils.width,
            decoration: const BoxDecoration(),
            child: Stack(
              children: [
                if (_coverImage != null)
                  Image.file(
                    File(
                      _coverImage?.path ?? '',
                    ),
                    fit: BoxFit.cover,
                    height: SizeUtils.height * 0.13,
                    width: SizeUtils.width,
                  )
                else if (widget.coverImage.isNotEmpty)
                  CachedNetworkImage(
                    imageUrl: widget.coverImage,
                    fit: BoxFit.cover,
                    height: SizeUtils.height * 0.13,
                    width: SizeUtils.width,
                  )
                else
                  Image.asset(
                    banner3,
                    fit: BoxFit.cover,
                    height: SizeUtils.height * 0.13,
                    width: SizeUtils.width,
                  ),
                if (widget.onEdit)
                  Positioned(
                    bottom: 10,
                    right: 20,
                    child: GestureDetector(
                      onTap: () async {
                        try {
                          final pickedImage = await _picker.pickImage(
                            source: ImageSource.gallery,
                          );
                          if (pickedImage != null) {
                            setState(() {
                              _coverImage = pickedImage;
                            });
                            widget.getCoverImage!.call(_coverImage!);
                          }
                        } catch (e) {
                          if (kDebugMode) {
                            print('Error picking image: $e');
                          }
                        }
                      },
                      child: Container(
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                          color: Colors.orange,
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 10,
                          ),
                        ),
                      ),
                    ),
                  )
              ],
            ),
          ),
          Positioned(
            top: SizeUtils.height * 0.04,
            left: 0,
            right: 0,
            child: GestureDetector(
              onTap: widget.onEdit
                  ? null
                  : () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => DpScreen(dp: widget.profileImage.isNotEmpty ? widget.profileImage : ImageConstant.imgEllipse18375x372,),
                  ),
                );
              },
              child: Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    maxRadius: 50,
                    backgroundImage: _profileImage != null
                        ? FileImage(
                            File(
                              _profileImage!.path,
                            ),
                          )
                        : widget.profileImage.isNotEmpty
                            ? CachedNetworkImageProvider(widget.profileImage)
                            : const AssetImage(banner3) as ImageProvider,
                  ),
                  if (widget.onEdit)
                    Positioned(
                      bottom: 10,
                      right: SizeUtils.width * 0.32,
                      child: GestureDetector(
                        onTap: () async {
                          try {
                            final pickedImage = await _picker.pickImage(
                                source: ImageSource.gallery);
                            if (pickedImage != null) {
                              setState(() {
                                _profileImage = pickedImage;
                              });
                              widget.getProfileImage!.call(_profileImage!);
                            }
                          } catch (e) {
                            if (kDebugMode) {
                              print('Error picking image: $e');
                            }
                          }
                        },
                        child: Container(
                          height: 20,
                          width: 20,
                          decoration: BoxDecoration(
                              color: Colors.orange,
                              borderRadius: BorderRadius.circular(15)),
                          child: const Center(
                            child: Icon(
                              Icons.edit,
                              color: Colors.white,
                              size: 10,
                            ),
                          ),
                        ),
                      ),
                    )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
