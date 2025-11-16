import 'package:dotted_border/dotted_border.dart';
import 'package:image_picker/image_picker.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:geocoding/geocoding.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/ticketPages/buyTicket/presentation/comps/reciever_details.dart';

import 'event_loc_map.dart';

class EventInfoStep extends StatefulWidget {
  final GlobalKey<FormState> formKey;
  final TextEditingController titleController;
  final TextEditingController descriptionController;
  final TextEditingController platformController;
  final TextEditingController websiteUrlController;
  final Function(XFile?) onImageSelected; // Callback function
  final TextEditingController imageController;
  final TextEditingController locationController;
  final TextEditingController startDateController;
  final TextEditingController startTimeController;
  final TextEditingController endTimeController;
  final TextEditingController endDateController;
  final int currentStep;
  final LatLng selectedLocation;

  const EventInfoStep({
    super.key,
    required this.formKey,
    required this.startTimeController,
    required this.endTimeController,
    required this.startDateController,
    required this.endDateController,
    required this.titleController,
    required this.descriptionController,
    required this.platformController,
    required this.websiteUrlController,
    required this.onImageSelected, // Add this line
    required this.imageController,
    required this.currentStep,
    required this.selectedLocation,
    required this.locationController,
  });

  @override
  State<EventInfoStep> createState() => _EventInfoStepState();
}

class _EventInfoStepState extends State<EventInfoStep> {
  LatLng? selectedLocation;
  bool isOnlineLocation = false;
  XFile? _image;

  Future<void> _getImage() async {
    final ImagePicker picker = ImagePicker();
    final XFile? image = await picker.pickImage(source: ImageSource.gallery);

    if (image != null) {
      setState(() {
        _image = image;
        widget.onImageSelected(
            _image); // Notify the parent about the selected image
      });
    }
  }

  Future<String> _getAddressFromLocation(LatLng location) async {
    try {
      List<Placemark> placemarks = await placemarkFromCoordinates(
        location.latitude,
        location.longitude,
      );

      if (placemarks.isNotEmpty) {
        Placemark firstPlacemark = placemarks.first;
        String address = '${firstPlacemark.street}, ${firstPlacemark.locality}';
        return address;
      } else {
        return "Address not found";
      }
    } catch (e) {
      print("Error retrieving address: $e");
      return "Error retrieving address";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: widget.formKey,
      autovalidateMode: AutovalidateMode.always,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Event info",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                "Tell us a bit about your event",
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          MyTextField(
            labelText: 'Event title',
            controller: widget.titleController,
            hintText: 'Enter your event title. Make it clear and concise',
          ),
          const Text(
            "0/50 words",
            style: TextStyle(
              fontSize: 8,
              fontWeight: FontWeight.w400,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          MyTextField(
            labelText: 'Event description',
            maxLines: 5,
            controller: widget.descriptionController,
            hintText:
                'Enter your event details. It may contain FAQs and what attendees should expect from the event',
          ),
          const SizedBox(
            height: 10,
          ),
          const Text(
            'Cover Image',
            style: TextStyle(
              fontSize: 16,
              //fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(
            height: 10,
          ),
          _uploadImage(),
          const SizedBox(
            height: 20,
          ),
          MyTextField(
            labelText: isOnlineLocation ? 'Platform name' : 'Venue name',
            controller: widget.platformController,
            hintText: isOnlineLocation
                ? 'skype, google meet, webinar, etc.'
                : 'Name of hotel building or event center',
          ),
          const SizedBox(
            height: 10,
          ),
          TextButton(
            onPressed: () {
              setState(() {
                isOnlineLocation = !isOnlineLocation;
              });
            },
            child: Row(
              children: [
                Icon(isOnlineLocation ? Icons.location_on : Icons.computer),
                Text(
                  isOnlineLocation ? " Set location" : ' Online event?',
                  style: theme.textTheme.bodyMedium!.copyWith(
                    color: theme.primaryColor,
                  ),
                ),
              ],
            ),
          ),
          MyTextField(
            labelText:
                isOnlineLocation ? 'Website link or URL' : 'Venue address',
            controller: widget.websiteUrlController,
            hintText: isOnlineLocation
                ? 'https:www.2geda.net'
                : 'Give a clear address to help your attendees locate your event',
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: CustomDatePicker(
                  labelText: 'Start date',
                  hintText: 'select start date',
                  controller: widget.startDateController,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: CustomTimePicker(
                  labelText: 'Start time',
                  hintText: 'select start time',
                  controller: widget.startTimeController,
                ),
              ),
            ],
          ),
          const SizedBox(
            height: 10,
          ),
          Row(
            children: [
              Expanded(
                child: CustomDatePicker(
                  labelText: 'End date',
                  hintText: 'select end date',
                  controller: widget.endDateController,
                ),
              ),
              const SizedBox(
                width: 10,
              ),
              Expanded(
                child: CustomTimePicker(
                  labelText: 'End time',
                  hintText: 'select end time',
                  controller: widget.endTimeController,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _uploadImage() {
    return DottedBorder(
      strokeWidth: 2,
      color: appTheme.blueGray10001,
      padding: const EdgeInsets.all(10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            onPressed: _getImage,
            icon: const Icon(
              Icons.file_upload_outlined,
            ),
            iconSize: 40,
          ),
          const Text(
            "Upload event image",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w400,
            ),
          ),
          if (_image?.name != null)
            Column(
              children: [
                const SizedBox(height: 8),
                Text(
                  "Image: ${_image!.name}",
                  style: const TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          const SizedBox(height: 8),
          Text(
            "Upload a compelling image. We recommend using at least a 2160x1080px (2:1 ratio) image that's no larger than 10MB",
            style: theme.textTheme.bodyMedium?.copyWith(
              fontSize: 12,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  // Function to show the location picker
  Future<void> _showLocationPicker(BuildContext context) async {
    LatLng? pickedLocation = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => LocationPickerScreen(),
      ),
    );

    // Update the selected location
    if (pickedLocation != null) {
      setState(() {
        selectedLocation = pickedLocation;
      });

      // Convert selected location to address
      String address = await _getAddressFromLocation(pickedLocation);
      print("Selected Location: $address");

      // Send address through a controller
      widget.locationController.text = address;
    }
  }
}

class CustomDatePicker extends StatefulWidget {
  const CustomDatePicker({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.controller,
  });
  final String labelText;
  final String hintText;
  final TextEditingController controller;

  @override
  State<CustomDatePicker> createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker>
    with RestorationMixin {
  final RestorableDateTime _selectedDate = RestorableDateTime(DateTime.now());
  late final RestorableRouteFuture<DateTime?> _restorableDatePickerRouteFuture =
      RestorableRouteFuture<DateTime?>(
    onComplete: _selectDate,
    onPresent: (NavigatorState navigator, Object? arguments) {
      return navigator.restorablePush(
        _datePickerRoute,
        arguments: _selectedDate.value.millisecondsSinceEpoch,
      );
    },
  );

  @pragma('vm:entry-point')
  static Route<DateTime> _datePickerRoute(
    BuildContext context,
    Object? arguments,
  ) {
    return DialogRoute<DateTime>(
      context: context,
      builder: (BuildContext context) {
        return DatePickerDialog(
          restorationId: 'date_picker_dialog',
          initialEntryMode: DatePickerEntryMode.calendarOnly,
          initialDate: DateTime.fromMillisecondsSinceEpoch(arguments! as int),
          firstDate: DateTime(2024),
          lastDate: DateTime(2100),
        );
      },
    );
  }

  void _selectDate(DateTime? newSelectedDate) {
    if (newSelectedDate != null) {
      setState(() {
        _selectedDate.value = newSelectedDate;
        widget.controller.text =
            '${newSelectedDate.year}-${newSelectedDate.month}-${newSelectedDate.day}';
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return MyTextField(
      onTap: () {
        _restorableDatePickerRouteFuture.present();
      },
      prefixIcon: Icon(
        Icons.calendar_today,
        color: appTheme.gray700,
      ),
      readOnly: true,
      labelText: widget.labelText,
      controller: widget.controller,
      hintText: widget.hintText,
    );
  }

  @override
  // TODO: implement restorationId
  String? get restorationId => 'ticket';

  @override
  void restoreState(RestorationBucket? oldBucket, bool initialRestore) {
    registerForRestoration(_selectedDate, 'selected_date');
    registerForRestoration(
        _restorableDatePickerRouteFuture, 'date_picker_route_future');
  }
}

class CustomTimePicker extends StatefulWidget {
  const CustomTimePicker({
    super.key,
    required this.labelText,
    required this.hintText,
    required this.controller,
  });
  final String labelText;
  final String hintText;
  final TextEditingController controller;

  @override
  State<CustomTimePicker> createState() => _CustomTimePickerState();
}

class _CustomTimePickerState extends State<CustomTimePicker> {
  @override
  Widget build(BuildContext context) {
    return MyTextField(
      onTap: () async {
        final TimeOfDay? time = await showTimePicker(
          context: context,
          initialTime: TimeOfDay.now(),
          //initialEntryMode: entryMode,
          //barrierColor: theme.primaryColor,
          builder: (BuildContext context, Widget? child) {
            return Theme(
              data: theme,
              child: Directionality(
                textDirection: TextDirection.ltr,
                child: MediaQuery(
                  data: MediaQuery.of(context).copyWith(
                    alwaysUse24HourFormat: true,
                  ),
                  child: child!,
                ),
              ),
            );
          },
        );
        setState(() {
          widget.controller.text = '${time!.hour}:${time.minute}:00';
        });
      },
      prefixIcon: Icon(
        Icons.access_time,
        color: appTheme.gray700,
      ),
      readOnly: true,
      labelText: widget.labelText,
      controller: widget.controller,
      hintText: widget.hintText,
    );
  }
}
