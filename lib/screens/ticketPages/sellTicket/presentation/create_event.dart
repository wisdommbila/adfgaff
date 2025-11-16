import 'dart:convert';

import 'package:api/models/tickets/event.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:provider/provider.dart';
import 'package:repository/repository.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/theme/theme_export.dart';
import 'package:twogeda/widgets/custom_toast.dart';

import '../../../../APIServices/event_api_service.dart';
import '../../../auth/token_manager.dart';
import '../../buyTicket/presentation/comps/reciever_details.dart';
import 'addition_info.dart';
import 'create_ticket.dart';
import 'event_info.dart';
import 'success_page.dart';

// Ticket Type Model
class TicketType {
  TextEditingController nameController;
  TextEditingController quantityController;
  TextEditingController priceController;

  TicketType({
    String? name,
    String? quantity,
    String? price,
  })  : nameController = TextEditingController(text: name ?? ''),
        quantityController = TextEditingController(text: quantity ?? ''),
        priceController = TextEditingController(text: price ?? '');

  void dispose() {
    nameController.dispose();
    quantityController.dispose();
    priceController.dispose();
  }

  Map<String, dynamic> toJson() {
    return {
      "name": nameController.text,
      "price": num.parse(priceController.text.isNotEmpty ? priceController.text : '0'),
      "quantity": int.parse(quantityController.text.isNotEmpty ? quantityController.text : '0'),
    };
  }
}

class CreateTicketPage extends StatefulWidget {
  const CreateTicketPage({super.key, this.isEdit = false, this.event});
  final bool isEdit;
  final Event? event;
  @override
  _CreateTicketPageState createState() => _CreateTicketPageState();
}

class _CreateTicketPageState extends State<CreateTicketPage> {
  int currentStep = 0;
  final TokenManager tokenManager = TokenManager();
  String? authToken;
  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  final GlobalKey<FormState> createTicketFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> eventInfoFormKey = GlobalKey<FormState>();
  final GlobalKey<FormState> addInfoFormKey = GlobalKey<FormState>();

  TextEditingController titleController = TextEditingController();
  TextEditingController startDateController = TextEditingController();
  TextEditingController endDateController = TextEditingController();
  TextEditingController startTimeController = TextEditingController();
  TextEditingController endTimeController = TextEditingController();
  TextEditingController descriptionController = TextEditingController();
  TextEditingController platformController = TextEditingController();
  TextEditingController websiteUrlController = TextEditingController();
  final TicketApiService apiService = TicketApiService();
  TextEditingController imageController = TextEditingController();
  TextEditingController locationController = TextEditingController();

  TextEditingController categoryController = TextEditingController(text: 'Festival');
  TextEditingController feeSettingCategoryController = TextEditingController(text: 'ACCOUNT');
  TextEditingController showRemainingTicketController = TextEditingController();
  TextEditingController isPrivateController = TextEditingController();
  TextEditingController isPublicController = TextEditingController();

  late LatLng selectedLocation = const LatLng(0.0, 0.0);
  List<String> dropdownItems = ['Festival', 'Concerts', 'Fashion', 'Others'];

  XFile? _selectedImage = XFile('');
  String selected = 'free';
  bool isLoading = false;

  // Dynamic ticket types list
  List<TicketType> ticketTypes = [];

  @override
  void initState() {
    super.initState();
    _loadAuthToken();

    // Initialize with one ticket type
    _addTicketType();

    if (widget.isEdit) {
      titleController.text = widget.event!.title;
      descriptionController.text = widget.event!.description;
      platformController.text = widget.event!.venueName;
      websiteUrlController.text = widget.event!.venueAddress;
      categoryController.text = widget.event!.eventCategory.toSentenceCase();
      startDateController.text = widget.event!.startDate;
      startTimeController.text = widget.event!.startTime;
      endDateController.text = widget.event!.endDate;
      endTimeController.text = widget.event!.endTime;
      showRemainingTicketController.text = widget.event!.showTicketsRemaining.toString();
      isPublicController.text = widget.event!.isPublic.toString();
      isPrivateController.text = widget.event!.isPrivate.toString();
      feeSettingCategoryController.text = widget.event!.transactionFeeOption;

      // Clear default ticket and populate from event data if available
      ticketTypes.clear();
      // You can parse existing ticket types from widget.event if the structure supports it
      _addTicketType(); // Add at least one for editing
    }
  }

  void _addTicketType() {
    setState(() {
      ticketTypes.add(TicketType());
    });
  }

  void _removeTicketType(int index) {
    if (ticketTypes.length > 1) {
      setState(() {
        ticketTypes[index].dispose();
        ticketTypes.removeAt(index);
      });
    } else {
      showToast(context, 'At least one ticket type is required', true);
    }
  }

  _loadAuthToken() async {
    authToken = await tokenManager.getToken();
  }

  bool _validateTicketTypes() {
    for (var ticket in ticketTypes) {
      if (ticket.nameController.text.isEmpty) {
        showToast(context, 'Please enter ticket name for all ticket types', true);
        return false;
      }
      if (ticket.quantityController.text.isEmpty) {
        showToast(context, 'Please enter quantity for all ticket types', true);
        return false;
      }
      if (selected == 'paid' && ticket.priceController.text.isEmpty) {
        showToast(context, 'Please enter price for all ticket types', true);
        return false;
      }
    }
    return true;
  }

  void _submitForm() async {
    bool eventInfoValid = eventInfoFormKey.currentState?.validate() ?? false;
    bool addInfoValid = addInfoFormKey.currentState?.validate() ?? false;
    bool ticketsValid = _validateTicketTypes();

    if (eventInfoValid && addInfoValid && ticketsValid) {
      setState(() {
        currentStep = 0;
      });

      if (!widget.isEdit && (_selectedImage == null || _selectedImage!.path.isEmpty)) {
        showToast(context, 'Please add a cover image', true);
        return;
      }

      // Build ticket types array
      List<Map<String, dynamic>> ticketTypesData = ticketTypes.map((ticket) => ticket.toJson()).toList();

      Map<String, dynamic> data = {
        "title": titleController.text,
        "description": descriptionController.text,
        "venue_name": platformController.text,
        "venue_address": websiteUrlController.text,
        "event_category": categoryController.text.toLowerCase(),
        "start_date": startDateController.text,
        "start_time": startTimeController.text,
        "end_date": endDateController.text,
        "end_time": endTimeController.text,
        "ticket_types": jsonEncode(ticketTypesData),
        "show_tickets_remaining": showRemainingTicketController.text == 'true',
        "is_public": isPublicController.text == 'true',
        "is_private": isPrivateController.text == 'true',
        "transaction_fee_option": feeSettingCategoryController.text,
      };

      setState(() {
        isLoading = true;
      });

      try {
        final ticketBloc = BlocProvider.of<TicketBloc>(context);

        XFile? imageFile = (_selectedImage != null && _selectedImage!.path.isNotEmpty)
            ? _selectedImage
            : null;

        if (widget.isEdit) {
          ticketBloc.add(
            UpdateEvent(
              token: authToken!,
              ticketId: widget.event!.id,
              data: data,
              image: imageFile,
            ),
          );
        } else {
          ticketBloc.add(
            CreateEvent(
              token: authToken!,
              data: data,
              image: imageFile,
            ),
          );
        }

        // Add a timeout safety net
        Future.delayed(const Duration(seconds: 30), () {
          if (mounted && isLoading) {
            setState(() {
              isLoading = false;
            });
            showToast(context, 'Request timeout. Please try again.', true);
          }
        });
      } catch (e) {
        setState(() {
          isLoading = false;
        });
        showToast(context, 'An error occurred: ${e.toString()}', true);
      }
    } else {
      // Show validation errors
      if (!eventInfoValid) {
        setState(() {
          currentStep = 0;
        });
        showToast(context, 'Please complete event information', true);
      } else if (!addInfoValid) {
        setState(() {
          currentStep = 2;
        });
        showToast(context, 'Please complete additional information', true);
      }
    }
  }

  @override
  void dispose() {
    titleController.dispose();
    startDateController.dispose();
    endDateController.dispose();
    startTimeController.dispose();
    endTimeController.dispose();
    descriptionController.dispose();
    platformController.dispose();
    websiteUrlController.dispose();
    imageController.dispose();
    locationController.dispose();
    categoryController.dispose();
    feeSettingCategoryController.dispose();
    showRemainingTicketController.dispose();
    isPrivateController.dispose();
    isPublicController.dispose();

    for (var ticket in ticketTypes) {
      ticket.dispose();
    }

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ModalProgressHUD(
      inAsyncCall: isLoading,
      child: Scaffold(
        appBar: AppBar(
          centerTitle: true,
          elevation: 0,
          iconTheme: const IconThemeData(color: Colors.black),
          backgroundColor: Colors.white,
          title: const Text(
            'Create Event',
            style: TextStyle(color: Colors.black),
          ),
          actions: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: Image.asset('assets/2geda-purple.png'),
            )
          ],
        ),
        body: BlocListener<TicketBloc, TicketState>(
          listener: (context, state) {
            // Handle loading state
            if (state is TicketLoadingState) {
              setState(() {
                isLoading = true;
              });
            }

            // Handle success state
            else if (state is EventRequestDoneState) {
              setState(() {
                isLoading = false;
              });
              if (widget.isEdit) {
                showToast(context, 'Event updated successfully', false);
                Navigator.pop(context);
              } else {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (_) => SuccessPage(
                      ticketId: state.event.data.id,
                    ),
                  ),
                );
              }
            }

            // Handle failure state
            else if (state is TicketFailureState) {
              setState(() {
                isLoading = false;
              });
              showToast(context, state.message, true);
            }

            // Handle any other state (safety net)
            else {
              // If we're in loading state and get an unexpected state, stop loading
              if (isLoading) {
                setState(() {
                  isLoading = false;
                });
              }
            }
          },
          child: Column(
            children: [
              Expanded(
                child: Stepper(
                  type: StepperType.horizontal,
                  elevation: 0,
                  currentStep: currentStep,
                  onStepTapped: (step) {
                    setState(() {
                      currentStep = step;
                    });
                  },
                  controlsBuilder: (context, control) {
                    return CustomElevatedButton(
                      margin: const EdgeInsets.all(20),
                      onPressed: () {
                        if (currentStep < 2) {
                          setState(() {
                            currentStep += 1;
                          });
                        } else {
                          _submitForm();
                        }
                      },
                      text: currentStep < 2
                          ? 'Continue'
                          : widget.isEdit
                          ? 'Update event'
                          : 'Create event',
                      height: 50,
                      width: 200,
                      buttonStyle: CustomButtonStyles.fillPurpleTL10,
                      buttonTextStyle: theme.textTheme.titleMedium?.copyWith(
                        color: appTheme.whiteA700,
                      ),
                    );
                  },
                  steps: [
                    Step(
                      title: const Text(
                        "Event info",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      content: EventInfoStep(
                        formKey: eventInfoFormKey,
                        startDateController: startDateController,
                        endDateController: endDateController,
                        startTimeController: startTimeController,
                        endTimeController: endTimeController,
                        titleController: titleController,
                        descriptionController: descriptionController,
                        platformController: platformController,
                        websiteUrlController: websiteUrlController,
                        imageController: imageController,
                        currentStep: currentStep,
                        onImageSelected: (XFile? selectedImage) {
                          setState(() {
                            _selectedImage = selectedImage!;
                          });
                        },
                        selectedLocation: selectedLocation,
                        locationController: locationController,
                      ),
                      isActive: currentStep == 0,
                    ),
                    Step(
                      title: const Text(
                        "Create ticket",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      content: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            "Create ticket",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const Text(
                            "Create ticket type(s) you want for this event",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 15),

                          // Ticket Type Selector
                          Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            decoration: BoxDecoration(
                              border: Border.all(
                                width: 1,
                                color: appTheme.blueGray10001,
                              ),
                              borderRadius: BorderRadius.circular(30),
                            ),
                            child: Row(
                              children: [
                                TicketTypeButton(
                                  isSelected: selected == 'free',
                                  selected: selected,
                                  onTap: () {
                                    setState(() {
                                      selected = 'free';
                                    });
                                  },
                                  title: 'Free Ticket',
                                ),
                                TicketTypeButton(
                                  isSelected: selected == 'paid',
                                  selected: selected,
                                  onTap: () {
                                    setState(() {
                                      selected = 'paid';
                                    });
                                  },
                                  title: 'Paid Ticket',
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 15),

                          // Dynamic Ticket Types List
                          ...ticketTypes.asMap().entries.map((entry) {
                            int index = entry.key;
                            TicketType ticket = entry.value;

                            return Container(
                              margin: const EdgeInsets.only(bottom: 15),
                              padding: const EdgeInsets.all(15),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  width: 1,
                                  color: appTheme.blueGray10001,
                                ),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Ticket Type ${index + 1}',
                                        style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w600,
                                        ),
                                      ),
                                      if (ticketTypes.length > 1)
                                        IconButton(
                                          onPressed: () => _removeTicketType(index),
                                          icon: const Icon(Icons.delete, color: Colors.red),
                                          iconSize: 20,
                                        ),
                                    ],
                                  ),
                                  const SizedBox(height: 10),
                                  MyTextField(
                                    labelText: "Ticket name",
                                    controller: ticket.nameController,
                                    hintText: 'e.g Regular, VIP, VVIP, Early Bird',
                                  ),
                                  const SizedBox(height: 10),
                                  Row(
                                    children: [
                                      Expanded(
                                        child: MyTextField(
                                          keyboardType: TextInputType.number,
                                          labelText: 'Quantity',
                                          controller: ticket.quantityController,
                                          hintText: 'e.g 100',
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: MyTextField(
                                          keyboardType: TextInputType.number,
                                          labelText: 'Price',
                                          controller: ticket.priceController,
                                          hintText: selected == 'paid' ? 'e.g 5000' : '0',
                                          readOnly: selected == 'free',
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            );
                          }).toList(),

                          // Add Another Ticket Button
                          CustomElevatedButton(
                            margin: const EdgeInsets.symmetric(vertical: 10),
                            onPressed: _addTicketType,
                            text: '+ Add Another Ticket Type',
                            height: 45,
                            buttonStyle: CustomButtonStyles.fillPurpleTL10,
                            buttonTextStyle: theme.textTheme.titleMedium?.copyWith(
                              color: appTheme.whiteA700,
                            ),
                          ),

                          const SizedBox(height: 20),

                          // Event Category
                          const Text(
                            "Event category",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                          const SizedBox(height: 5),
                          InputDecorator(
                            decoration: InputDecoration(
                              hintText: 'Select a category',
                              contentPadding: const EdgeInsets.symmetric(horizontal: 10),
                              border: OutlineInputBorder(
                                borderSide: BorderSide(color: appTheme.blueGray10001),
                                borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                              ),
                              enabledBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: appTheme.blueGray10001),
                                borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                              ),
                              focusedBorder: OutlineInputBorder(
                                borderSide: BorderSide(color: appTheme.blueGray10001),
                                borderRadius: const BorderRadius.all(Radius.circular(5.0)),
                              ),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                value: categoryController.text,
                                icon: const Icon(Icons.arrow_drop_down),
                                iconSize: 24,
                                elevation: 16,
                                style: theme.textTheme.titleMedium,
                                onChanged: (String? newValue) {
                                  setState(() {
                                    categoryController.text = newValue!;
                                  });
                                },
                                items: dropdownItems.map<DropdownMenuItem<String>>((String value) {
                                  return DropdownMenuItem<String>(
                                    value: value,
                                    child: Text(value),
                                  );
                                }).toList(),
                              ),
                            ),
                          ),
                        ],
                      ),
                      isActive: currentStep == 1,
                    ),
                    Step(
                      title: const Text(
                        "Additional info",
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      content: AdditionalInfoStep(
                        isEdit: widget.isEdit,
                        formKey: addInfoFormKey,
                        feeSettingCategoryController: feeSettingCategoryController,
                        showRemainingTicketController: showRemainingTicketController,
                        isPublicController: isPublicController,
                        isPrivateController: isPrivateController,
                      ),
                      isActive: currentStep == 2,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class TicketTypeButton extends StatelessWidget {
  const TicketTypeButton({
    super.key,
    required this.selected,
    required this.onTap,
    required this.title,
    required this.isSelected,
  });

  final String title;
  final VoidCallback onTap;
  final String selected;
  final bool isSelected;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            color: isSelected ? appTheme.whitePurple : appTheme.whiteA700,
            borderRadius: selected == 'free'
                ? const BorderRadius.only(
              topLeft: Radius.circular(30),
              bottomLeft: Radius.circular(30),
            )
                : const BorderRadius.only(
              topRight: Radius.circular(30),
              bottomRight: Radius.circular(30),
            ),
          ),
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              children: [
                const Icon(Icons.add),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

extension StringExtension on String {
  String toSentenceCase() {
    if (isEmpty) {
      return this;
    }
    return this[0].toUpperCase() + substring(1).toLowerCase();
  }
}