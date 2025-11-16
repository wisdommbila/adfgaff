import 'dart:convert';

import 'package:api/models/user/additional_photo.dart';
import 'package:http_parser/http_parser.dart';
import 'package:api/api.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/core/providers/user_profile_provider.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/profile/widgets/profile_image.dart';
import 'package:twogeda/widgets/app_bar/appbar_title.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:provider/provider.dart';
import 'package:repository/profile/profile.dart';
import '../../../../widgets/SideBar/sidebar_layout.dart';
import '../../../../widgets/custom_text_form_field.dart';
import '../../../../widgets/textfield/togeda_textfield.dart';
import 'dart:io';

class EditProfileInfoScreen extends StatefulWidget {
  const EditProfileInfoScreen({
    super.key,
    this.isFromLogin = false,
  });

  final bool isFromLogin;

  @override
  State<EditProfileInfoScreen> createState() => _EditProfileInfoScreenState();
}

class _EditProfileInfoScreenState extends State<EditProfileInfoScreen> {
  final TextEditingController userNameController = TextEditingController();
  final TextEditingController firstNameController = TextEditingController();
  final TextEditingController lastNameController = TextEditingController();
  final TextEditingController workController = TextEditingController();
  final TextEditingController cityController = TextEditingController();
  final TextEditingController stateController = TextEditingController();
  final TextEditingController countryController = TextEditingController();
  final TextEditingController bioController = TextEditingController();
  final TextEditingController heightController = TextEditingController();

  List<String> religions = ['Muslim', 'Christianity', 'Indigenous', 'Others'];
  List<String> educationLevels = [
    'High School',
    'Undergraduate degree',
    'Postgraduate degree',
    'Doctorate',
    'Trade School',
    'Other'
  ];
  List<String> exerciseFrequency = [
    'Almost never',
    'Sometimes',
    'Regularly',
    'Very often'
  ];
  List<String> drinkingOptions = ['Yes', 'No', 'Sometimes', 'Socially'];
  List<String> smokingOptions = ['Yes', 'No', 'Sometimes', 'Trying to quit'];
  List<String> zodiacSigns = [
    'Aries', 'Taurus', 'Gemini', 'Cancer', 'Leo', 'Virgo',
    'Libra', 'Scorpio', 'Sagittarius', 'Capricorn', 'Aquarius', 'Pisces'
  ];
  List<String> kidsOptions = [
    "Don't have kids",
    "Have kids",
    "Want kids someday",
    "Don't want kids"
  ];

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  Gender gender = Gender.female;
  bool isLoading = false;
  String selectedReligion = 'Christianity';
  String selectedEducation = 'Undergraduate degree';
  String selectedExercise = 'Almost never';
  String selectedDrinking = 'No';
  String selectedSmoking = 'No';
  String selectedZodiac = 'Taurus';
  String selectedKids = "Don't have kids";

  XFile? coverImage;
  XFile? profilePicture;
  List<XFile> additionalPhotos = []; // New photos to upload
  List<AdditionalPhoto> existingPhotos = []; // Existing photos from server
  List<int> deletedPhotoIds = []; // Track deleted photo IDs

  List<String> selectedInterests = [];
  List<String> selectedLookingFor = [];
  List<String> selectedCauses = [];
  List<String> selectedLanguages = [];
  List<String> selectedPersonalityTraits = [];

  // Available options
  final List<String> availableInterests = [
    'Dancing', 'Action & adventure', 'Deep chats', 'Films',
    'Music', 'Travel', 'Reading', 'Sports', 'Cooking',
    'Photography', 'Art', 'Gaming'
  ];

  final List<String> availableLookingFor = [
    'A long-term relationship',
    'Fun, casual dates',
    'Friendship',
    'Not sure yet'
  ];

  final List<String> availableTraits = [
    'Ambition', 'Kindness', 'Loyalty', 'Honesty',
    'Humor', 'Intelligence', 'Compassion', 'Adventure'
  ];

  final List<String> availableCauses = [
    'Black Lives Matter',
    'Environmentalism',
    'Human rights',
    'Animal welfare',
    'Education',
    'Healthcare'
  ];

  final List<String> availableLanguages = [
    'English', 'Spanish', 'French', 'Yoruba',
    'Igbo', 'Hausa', 'Arabic', 'Chinese'
  ];

  int day = 1;
  int month = 1;
  int year = 1900;
  User? userInfo;

  @override
  void initState() {
    super.initState();
    final userProvider = Provider.of<UserProvider>(context, listen: false);
    if (userProvider.user != null) {
      userInfo = userProvider.user;

      // Basic Info
      firstNameController.text = userInfo!.user.firstName;
      lastNameController.text = userInfo!.user.lastName;
      userNameController.text = userInfo!.user.username ?? '';

      // Work & Bio
      workController.text = userInfo!.occupation ?? '';
      bioController.text = userInfo!.bio ?? '';

      // Location
      cityController.text = userInfo!.address?.city ?? "";
      stateController.text = userInfo!.address?.state ?? "";
      countryController.text = userInfo!.address?.country ?? '';

      // Religion
      selectedReligion = userInfo!.religion ?? 'Christianity';

      // Date of Birth
      if (userInfo!.dateOfBirth != null && userInfo!.dateOfBirth!.isNotEmpty) {
        try {
          final dateParts = userInfo!.dateOfBirth!.split('-');
          if (dateParts.length == 3) {
            year = int.parse(dateParts[0]);
            month = int.parse(dateParts[1]);
            day = int.parse(dateParts[2]);
          }
        } catch (e) {
          if (kDebugMode) print('Error parsing date of birth: $e');
        }
      }

      // Gender
      gender = userInfo!.gender == 'Female'
          ? Gender.female
          : userInfo!.gender == 'Male'
          ? Gender.male
          : Gender.ratherNotSay;

      // Existing additional photos from server
      if (userInfo!.additionalPhotos != null) {
        existingPhotos = List<AdditionalPhoto>.from(userInfo!.additionalPhotos!);
      }

      // ConnectProfile data
      if (userInfo!.connectProfile != null) {
        final connectProfile = userInfo!.connectProfile!;

        // Interests
        if (connectProfile.myInterests != null) {
          selectedInterests = List<String>.from(connectProfile.myInterests!);
        }

        // Looking For (Relationship Type)
        if (connectProfile.relationshipType != null) {
          selectedLookingFor = List<String>.from(connectProfile.relationshipType!);
        }

        // Personality Traits
        if (connectProfile.personalityTraits != null) {
          selectedPersonalityTraits = List<String>.from(connectProfile.personalityTraits!);
        }

        // Causes
        if (connectProfile.causes != null) {
          selectedCauses = List<String>.from(connectProfile.causes!);
        }

        // Languages
        if (connectProfile.languages != null) {
          selectedLanguages = List<String>.from(connectProfile.languages!);
        }

        // Height
        // heightController.text = connectProfile.height?.toString() ?? '';

        // Education
        if (connectProfile.education != null &&
            educationLevels.contains(connectProfile.education)) {
          selectedEducation = connectProfile.education!;
        }

        // Exercise
        if (connectProfile.exercise != null &&
            exerciseFrequency.contains(connectProfile.exercise)) {
          selectedExercise = connectProfile.exercise!;
        }

        // Drinking
        if (connectProfile.drinking != null &&
            drinkingOptions.contains(connectProfile.drinking)) {
          selectedDrinking = connectProfile.drinking!;
        }

        // Smoking
        if (connectProfile.smoking != null &&
            smokingOptions.contains(connectProfile.smoking)) {
          selectedSmoking = connectProfile.smoking!;
        }

        // Zodiac
        if (connectProfile.zodiac != null &&
            zodiacSigns.contains(connectProfile.zodiac)) {
          selectedZodiac = connectProfile.zodiac!;
        }

        // Kids
        if (connectProfile.kids != null &&
            kidsOptions.contains(connectProfile.kids)) {
          selectedKids = connectProfile.kids!;
        }
      }
    }
  }

  Future<void> _pickAdditionalPhotos() async {
    final ImagePicker picker = ImagePicker();
    final List<XFile>? images = await picker.pickMultiImage();
    if (images != null && images.isNotEmpty) {
      setState(() {
        // Limit total photos (existing + new) to 5
        int totalPhotos = existingPhotos.length + additionalPhotos.length;
        int availableSlots = 5 - totalPhotos;

        if (availableSlots > 0) {
          if (images.length <= availableSlots) {
            additionalPhotos.addAll(images);
          } else {
            additionalPhotos.addAll(images.take(availableSlots));
            showToast(context, 'You can only add up to 5 total photos', true);
          }
        } else {
          showToast(context, 'You already have 5 photos', true);
        }
      });
    }
  }

  void _removeNewPhoto(int index) {
    setState(() {
      additionalPhotos.removeAt(index);
    });
  }

  void _removeExistingPhoto(int photoId) {
    setState(() {
      existingPhotos.removeWhere((photo) => photo.id == photoId);
      // Track the deleted photo ID
      if (!deletedPhotoIds.contains(photoId)) {
        deletedPhotoIds.add(photoId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ModalProgressHUD(
        inAsyncCall: isLoading,
        child: Scaffold(
          backgroundColor: Colors.grey[50],
          appBar: AppBar(
            elevation: 0,
            backgroundColor: Colors.white,
            leading: IconButton(
              onPressed: () {
                if (widget.isFromLogin) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SideBarLayout(),
                    ),
                  );
                } else {
                  Navigator.pop(context);
                }
              },
              icon: const Icon(Icons.arrow_back_ios, size: 20),
              color: Colors.black87,
            ),
            centerTitle: true,
            title: Text(
              'Edit Profile',
              style: TextStyle(
                color: Colors.black87,
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            actions: [
              CustomImageView(
                imagePath: ImageConstant.appLogo,
                margin: EdgeInsets.only(right: 16.h),
              ),
            ],
          ),
          body: BlocListener<ProfileBloc, ProfileState>(
            listener: (context, state) {
              if (state is ProfileUpdatedState) {
                setState(() => isLoading = false);
                showToast(context, 'Profile updated successfully');
                Provider.of<UserProvider>(context, listen: false)
                    .updateUser(state.user.data, state.referralCode ?? '');

                if (widget.isFromLogin) {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const SideBarLayout(),
                    ),
                  );
                } else {
                  Navigator.pop(context);
                }
              } else if (state is ProfileErrorState) {
                setState(() => isLoading = false);
                showToast(context, state.message, true);
                if (kDebugMode) print(state.message);
              }
            },
            child: Form(
              key: _formKey,
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    // Profile Image Section
                    Container(
                      color: Colors.white,
                      padding: EdgeInsets.symmetric(vertical: 20.v),
                      child: ProfileImage(
                        onEdit: true,
                        profileImage: userInfo?.profilePicture ?? '',
                        coverImage: userInfo?.coverImage ?? '',
                        getCoverImage: (image) => setState(() => coverImage = image),
                        getProfileImage: (image) => setState(() => profilePicture = image),
                      ),
                    ),

                    SizedBox(height: 16.v),

                    // Additional Photos Section
                    _buildSection(
                      'Additional Photos',
                      Icons.photo_library_outlined,
                      [
                        _buildAdditionalPhotosGrid(),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // Personal Information Section
                    _buildSection(
                      'Personal Information',
                      Icons.person_outline,
                      [
                        TogedaTextField(
                          controller: userNameController,
                          labelText: "Username",
                          suffixIcon: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(Icons.verified_user, size: 16, color: Colors.blue),
                              SizedBox(width: 12),
                            ],
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Username is required';
                            }
                            return null;
                          },
                        ),
                        SizedBox(height: 16.v),
                        Row(
                          children: [
                            Expanded(
                              child: TogedaTextField(
                                controller: firstNameController,
                                labelText: "First name",
                              ),
                            ),
                            SizedBox(width: 12.h),
                            Expanded(
                              child: TogedaTextField(
                                controller: lastNameController,
                                labelText: "Last name",
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 16.v),
                        _buildDateOfBirth(context),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // About Me Section
                    _buildSection(
                      'About Me',
                      Icons.info_outline,
                      [
                        TogedaTextField(
                          controller: bioController,
                          labelText: "Bio",
                          keyboardType: TextInputType.multiline,
                        ),
                        SizedBox(height: 16.v),
                        TogedaTextField(
                          controller: workController,
                          labelText: "Occupation",
                        ),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // My Interests Section
                    _buildSection(
                      'My Interests',
                      Icons.favorite_outline,
                      [
                        _buildMultiSelectChips(
                          availableInterests,
                          selectedInterests,
                              (interests) => setState(() => selectedInterests = interests),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // Looking For Section
                    _buildSection(
                      "I'm Looking For",
                      Icons.search,
                      [
                        Text(
                          'Relationship type',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 12.v),
                        _buildMultiSelectChips(
                          availableLookingFor,
                          selectedLookingFor,
                              (lookingFor) => setState(() => selectedLookingFor = lookingFor),
                        ),
                        SizedBox(height: 20.v),
                        Text(
                          'Important traits',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Colors.black87,
                          ),
                        ),
                        SizedBox(height: 12.v),
                        _buildMultiSelectChips(
                          availableTraits,
                          selectedPersonalityTraits,
                              (traits) => setState(() => selectedPersonalityTraits = traits),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // Causes and Communities Section
                    _buildSection(
                      'My Causes and Communities',
                      Icons.groups_outlined,
                      [
                        _buildMultiSelectChips(
                          availableCauses,
                          selectedCauses,
                              (causes) => setState(() => selectedCauses = causes),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // Languages Section
                    _buildSection(
                      'Languages',
                      Icons.language,
                      [
                        _buildMultiSelectChips(
                          availableLanguages,
                          selectedLanguages,
                              (languages) => setState(() => selectedLanguages = languages),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // Location Section
                    _buildSection(
                      'Location',
                      Icons.location_on_outlined,
                      [
                        TogedaTextField(
                          controller: cityController,
                          labelText: "City",
                        ),
                        SizedBox(height: 16.v),
                        Row(
                          children: [
                            Expanded(
                              child: TogedaTextField(
                                controller: stateController,
                                labelText: "State",
                              ),
                            ),
                            SizedBox(width: 12.h),
                            Expanded(
                              child: TogedaTextField(
                                controller: countryController,
                                labelText: "Country",
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // Detailed About Me Section
                    _buildSection(
                      'More About Me',
                      Icons.person_outline,
                      [
                        TogedaTextField(
                          controller: heightController,
                          labelText: "Height (cm)",
                          keyboardType: TextInputType.number,
                        ),
                        SizedBox(height: 16.v),
                        _buildDropdown(
                          'Education',
                          selectedEducation,
                          educationLevels,
                              (value) => setState(() => selectedEducation = value!),
                        ),
                        SizedBox(height: 16.v),
                        _buildDropdown(
                          'Exercise',
                          selectedExercise,
                          exerciseFrequency,
                              (value) => setState(() => selectedExercise = value!),
                        ),
                        SizedBox(height: 16.v),
                        _buildDropdown(
                          'Drinking',
                          selectedDrinking,
                          drinkingOptions,
                              (value) => setState(() => selectedDrinking = value!),
                        ),
                        SizedBox(height: 16.v),
                        _buildDropdown(
                          'Smoking',
                          selectedSmoking,
                          smokingOptions,
                              (value) => setState(() => selectedSmoking = value!),
                        ),
                        SizedBox(height: 16.v),
                        _buildDropdown(
                          'Zodiac Sign',
                          selectedZodiac,
                          zodiacSigns,
                              (value) => setState(() => selectedZodiac = value!),
                        ),
                        SizedBox(height: 16.v),
                        _buildDropdown(
                          'Kids',
                          selectedKids,
                          kidsOptions,
                              (value) => setState(() => selectedKids = value!),
                        ),
                      ],
                    ),

                    SizedBox(height: 16.v),

                    // Identity Section
                    _buildSection(
                      'Identity',
                      Icons.fingerprint,
                      [
                        _buildReligionDropdown(),
                        SizedBox(height: 20.v),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Gender",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                              color: Colors.black87,
                            ),
                          ),
                        ),
                        SizedBox(height: 12.v),
                        Row(
                          children: [
                            Expanded(
                              child: GenderButton(
                                isSelected: gender == Gender.female,
                                title: 'Female',
                                icon: Icons.female,
                                onTap: () => setState(() => gender = Gender.female),
                              ),
                            ),
                            SizedBox(width: 12.h),
                            Expanded(
                              child: GenderButton(
                                isSelected: gender == Gender.male,
                                title: 'Male',
                                icon: Icons.male,
                                onTap: () => setState(() => gender = Gender.male),
                              ),
                            ),
                          ],
                        ),
                        SizedBox(height: 12.v),
                        GenderButton(
                          isSelected: gender == Gender.ratherNotSay,
                          title: 'Rather not say',
                          icon: Icons.remove_circle_outline,
                          onTap: () => setState(() => gender = Gender.ratherNotSay),
                        ),
                      ],
                    ),

                    SizedBox(height: 32.v),

                    // Save Button
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 20.h),
                      child: _buildSaveButton(context),
                    ),

                    SizedBox(height: 32.v),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSection(String title, IconData icon, List<Widget> children) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.h),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: theme.primaryColor.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(icon, size: 20, color: theme.primaryColor),
              ),
              SizedBox(width: 12.h),
              Text(
                title,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.v),
          ...children,
        ],
      ),
    );
  }

  Widget _buildAdditionalPhotosGrid() {
    int totalPhotos = existingPhotos.length + additionalPhotos.length;
    int totalSlots = totalPhotos < 5 ? totalPhotos + 1 : totalPhotos;

    return Column(
      children: [
        GridView.builder(
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 1,
          ),
          itemCount: totalSlots,
          itemBuilder: (context, index) {
            // Show existing photos first
            if (index < existingPhotos.length) {
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: CustomImageView(
                      imagePath: existingPhotos[index].image,
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => _removeExistingPhoto(existingPhotos[index].id),
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            // Show new photos
            int newPhotoIndex = index - existingPhotos.length;
            if (newPhotoIndex < additionalPhotos.length) {
              return Stack(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.file(
                      File(additionalPhotos[newPhotoIndex].path),
                      fit: BoxFit.cover,
                      width: double.infinity,
                      height: double.infinity,
                    ),
                  ),
                  Positioned(
                    top: 4,
                    right: 4,
                    child: GestureDetector(
                      onTap: () => _removeNewPhoto(newPhotoIndex),
                      child: Container(
                        padding: EdgeInsets.all(4),
                        decoration: BoxDecoration(
                          color: Colors.red,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.close,
                          size: 16,
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }

            // Show add button
            return GestureDetector(
              onTap: _pickAdditionalPhotos,
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: Colors.grey[400]!,
                    width: 2,
                    style: BorderStyle.solid,
                  ),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_photo_alternate, size: 32, color: Colors.grey[600]),
                    SizedBox(height: 4),
                    Text(
                      'Add Photo',
                      style: TextStyle(
                        fontSize: 10,
                        color: Colors.grey[600],
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
        if (totalPhotos < 5)
          Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(
              'You can add up to ${5 - totalPhotos} more photo(s)',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ),
      ],
    );
  }

  Widget _buildMultiSelectChips(
      List<String> options,
      List<String> selected,
      Function(List<String>) onChanged,
      ) {
    return Wrap(
      spacing: 8.h,
      runSpacing: 8.v,
      children: options.map((option) {
        final isSelected = selected.contains(option);
        return GestureDetector(
          onTap: () {
            final newSelected = List<String>.from(selected);
            if (isSelected) {
              newSelected.remove(option);
            } else {
              newSelected.add(option);
            }
            onChanged(newSelected);
          },
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.h, vertical: 10.v),
            decoration: BoxDecoration(
              color: isSelected ? theme.primaryColor : Colors.grey[200],
              borderRadius: BorderRadius.circular(25.h),
              border: Border.all(
                color: isSelected ? theme.primaryColor : Colors.grey[400]!,
                width: 1.5,
              ),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  option,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                    color: isSelected ? Colors.white : Colors.black87,
                  ),
                ),
                if (isSelected) ...[
                  SizedBox(width: 6.h),
                  Icon(
                    Icons.check_circle,
                    size: 16,
                    color: Colors.white,
                  ),
                ],
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDropdown(
      String label,
      String value,
      List<String> items,
      Function(String?) onChanged,
      ) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(196, 196, 196, 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xff282828).withAlpha(15),
          width: 1,
        ),
      ),
      child: DropdownButtonFormField<String>(
        value: value,
        decoration: InputDecoration(
          labelText: label,
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            color: Colors.black.withAlpha(80),
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        ),
        dropdownColor: Colors.white,
        icon: Icon(Icons.keyboard_arrow_down, color: Colors.grey[600]),
        items: items.map((String item) {
          return DropdownMenuItem<String>(
            value: item,
            child: Text(item),
          );
        }).toList(),
        onChanged: onChanged,
      ),
    );
  }

  Widget _buildReligionDropdown() {
    return _buildDropdown(
      'Religion',
      selectedReligion,
      religions,
          (value) => setState(() => selectedReligion = value!),
    );
  }

  Widget _buildDateOfBirth(BuildContext context) {
    return DateOfBirthWidget(
      initialDate: DateTime(year, month, day),
      onDateChanged: (date) {
        setState(() {
          day = date.day;
          month = date.month;
          year = date.year;
        });
      },
    );
  }

  Widget _buildSaveButton(BuildContext context) {
    return ElevatedButton(
      onPressed: () async {
        if (!_formKey.currentState!.validate()) return;

        setState(() => isLoading = true);
        final profileBloc = BlocProvider.of<ProfileBloc>(context);
        final token = await TokenManager().getToken();

        // Prepare NEW additional photos array (only new uploads)
        List<MultipartFile> additionalPhotosFiles = [];
        for (var photo in additionalPhotos) {
          additionalPhotosFiles.add(
            await MultipartFile.fromFile(
              photo.path,
              filename: photo.name,
              contentType: MediaType('image', 'jpeg'),
            ),
          );
        }

        // Build connect_profile object
        final connectProfile = {
          'my_interests': selectedInterests,
          'relationship_type': selectedLookingFor,
          'personality_traits': selectedPersonalityTraits,
          'causes': selectedCauses,
          'languages': selectedLanguages,
          'height': heightController.text.isNotEmpty ? heightController.text : null,
          'education': selectedEducation,
          'exercise': selectedExercise,
          'drinking': selectedDrinking,
          'smoking': selectedSmoking,
          'zodiac': selectedZodiac,
          'kids': selectedKids,
        };

        // Remove null values from connect_profile
        connectProfile.removeWhere((key, value) =>
        value == null || (value is String && value.isEmpty) ||
            (value is List && value.isEmpty)
        );

        // Determine if this is a first upload (PUT) or update (PATCH)
        // Check if user has existing data (bio, occupation, or existing photos)
        final bool hasExistingData = (userInfo?.bio != null && userInfo!.bio!.isNotEmpty) ||
            (userInfo?.occupation != null && userInfo!.occupation!.isNotEmpty) ||
            (userInfo?.additionalPhotos != null && userInfo!.additionalPhotos!.isNotEmpty) ||
            (userInfo?.connectProfile != null);

        final data = {
          'first_name': firstNameController.text,
          'last_name': lastNameController.text,
          'city': cityController.text,
          'username': userNameController.text,
          'state': stateController.text,
          'country': countryController.text,
          'bio': bioController.text,
          'occupation': workController.text,
          'date_of_birth': '$year-${month.toString().padLeft(2, '0')}-${day.toString().padLeft(2, '0')}',
          'gender': gender == Gender.male
              ? 'Male'
              : gender == Gender.female
              ? 'Female'
              : 'Rather not say',
          'religion': selectedReligion,
          'connect_profile': jsonEncode(connectProfile),
          // Only include deleted_additional_photos for PATCH (when updating existing data)
          if (hasExistingData && deletedPhotoIds.isNotEmpty)
            'deleted_additional_photos': deletedPhotoIds,
          // Add new photos
          if (additionalPhotosFiles.isNotEmpty)
            'additional_photos': additionalPhotosFiles,
          if (coverImage != null)
            'cover_image': await MultipartFile.fromFile(
              coverImage!.path,
              filename: coverImage!.name,
              contentType: MediaType('image', 'jpeg'),
            ),
          if (profilePicture != null)
            'profile_picture': await MultipartFile.fromFile(
              profilePicture!.path,
              filename: profilePicture!.name,
              contentType: MediaType('image', 'jpeg'),
            ),
        };

        if (kDebugMode) {
          print('Has Existing Data: $hasExistingData');
          print('Method: ${hasExistingData ? "PATCH" : "PUT"}');
          print('Profile Data:');
          print(data);
          print('\nConnect Profile Object:');
          print(connectProfile);
          if (hasExistingData && deletedPhotoIds.isNotEmpty) {
            print('\nDeleted Photo IDs:');
            print(deletedPhotoIds);
          }
          print('\nNew Photos Count: ${additionalPhotosFiles.length}');
        }

        final formData = FormData.fromMap(data);

        // Use PUT for first upload (no existing data), PATCH for updates (has existing data)
        if (hasExistingData) {
          profileBloc.add(UpdateUserProfile(token: token!, info: formData));
        } else {
          profileBloc.add(CreateUserProfile(token: token!, info: formData));
        }
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: theme.primaryColor,
        foregroundColor: Colors.white,
        elevation: 0,
        minimumSize: Size(double.infinity, 56),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
      ),
      child: Text(
        'Save Changes',
        style: TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}

class GenderButton extends StatelessWidget {
  const GenderButton({
    super.key,
    required this.isSelected,
    required this.title,
    required this.icon,
    this.onTap,
  });

  final bool isSelected;
  final String title;
  final IconData icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: Duration(milliseconds: 200),
        height: 56,
        decoration: BoxDecoration(
          color: isSelected
              ? theme.primaryColor
              : const Color.fromRGBO(196, 196, 196, 0.05),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? theme.primaryColor
                : const Color(0xff282828).withAlpha(15),
            width: 1.5,
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: isSelected ? Colors.white : Colors.black54,
              size: 20,
            ),
            SizedBox(width: 8),
            Text(
              title,
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
                color: isSelected ? Colors.white : Colors.black87,
              ),
            ),
            if (isSelected) ...[
              SizedBox(width: 8),
              Icon(
                Icons.check_circle,
                color: Colors.white,
                size: 18,
              ),
            ],
          ],
        ),
      ),
    );
  }
}

enum Gender {
  male,
  female,
  ratherNotSay,
}

class DateOfBirthWidget extends StatefulWidget {
  final DateTime initialDate;
  final ValueChanged<DateTime> onDateChanged;

  const DateOfBirthWidget({
    super.key,
    required this.initialDate,
    required this.onDateChanged,
  });

  @override
  _DateOfBirthWidgetState createState() => _DateOfBirthWidgetState();
}

class _DateOfBirthWidgetState extends State<DateOfBirthWidget> {
  late TextEditingController _controller;

  @override
  void initState() {
    super.initState();
    _controller = TextEditingController(text: _formatDate(widget.initialDate));
  }

  String _formatDate(DateTime date) {
    final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun',
      'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
    return "${months[date.month - 1]} ${date.day}, ${date.year}";
  }

  Future<void> _selectDate(BuildContext context) async {
    final DateTime firstDate = DateTime(1900);
    final DateTime lastDate = DateTime.now();
    final DateTime safeInitialDate =
    widget.initialDate.isBefore(firstDate) ? firstDate : widget.initialDate;

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: safeInitialDate,
      firstDate: firstDate,
      lastDate: lastDate,
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: ColorScheme.light(
              primary: theme.primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != widget.initialDate) {
      setState(() => _controller.text = _formatDate(picked));
      widget.onDateChanged(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: const Color.fromRGBO(196, 196, 196, 0.05),
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: const Color(0xff282828).withAlpha(15),
          width: 1,
        ),
      ),
      child: TextFormField(
        controller: _controller,
        readOnly: true,
        decoration: InputDecoration(
          labelText: 'Date of Birth',
          labelStyle: TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w300,
            color: Colors.black.withAlpha(80),
          ),
          suffixIcon: Icon(
            Icons.calendar_today_outlined,
            size: 20,
            color: Colors.grey[600],
          ),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        onTap: () => _selectDate(context),
      ),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }
}