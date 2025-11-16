import 'dart:io';
import 'package:api/api.dart';
import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http_parser/http_parser.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/widgets/custom_toast.dart';
import 'package:repository/polls/polls.dart';

import '../../APIServices/polls_api_service.dart';
import '../../utils/custom_snackbar.dart';
import '../auth/token_manager.dart';

class CreatePollScreen extends StatefulWidget {
  const CreatePollScreen({super.key, this.polls, this.isEdit = false});
  final Polls? polls;
  final bool isEdit;
  @override
  State<CreatePollScreen> createState() => _CreatePollScreenState();
}

class _CreatePollScreenState extends State<CreatePollScreen> {
  final PollApiService pollApiService = PollApiService();
  final TokenManager tokenManager = TokenManager();
  String? authToken;
  List<TextEditingController> optionControllers = [TextEditingController()];
  TextEditingController questionController = TextEditingController();
  TextEditingController amountController = TextEditingController();
  String selectedDuration = ''; // Initialize with a default value
  String selectedType = ''; // Initialize with a default value
  String selectedPrivacy = ''; // Initialize with a default value

  // String selectedValue = ''; // Initialize with a default value
  List<String> dropdownduration = ['24 hours', '7 days', '1 month', '6 months'];
  FilePickerResult? mediaFile;

  List<String> dropdownPostType = [
    'Free',
    'Paid',
  ];

  List<String> dropdownPostPrivacy = [
    'Public',
    'Private',
  ];

  bool isLoading = false;
  bool isPaid = false;

  @override
  void initState() {
    _loadAuthToken();
    if (widget.polls != null && widget.isEdit) {
      selectedType = widget.polls!.pollType;
      selectedPrivacy = widget.polls!.pollAccess;
      questionController.text = widget.polls!.question;
      isPaid = widget.polls!.isPaid;
      if (isPaid) amountController.text = widget.polls!.amount;
      optionControllers = List.generate(widget.polls!.options.length, (index) {
        return TextEditingController(
          text: widget.polls!.options[index].content,
        );
      });
    }
    super.initState();
  }

  _loadAuthToken() async {
    authToken = await tokenManager.getToken();
    if (kDebugMode) {
      print('Auth Token: $authToken');
      print('Token $authToken');
    }
  }

  void _createPoll() async {
    setState(() {
      isLoading = true;
    });
    final List<Map<String, dynamic>> options = optionControllers
        .map((controller) => {
              'content': controller.text,
            })
        .toList();
// Convert the selected duration to a DateTime object
    DateTime now = DateTime.now();
    DateTime endTime;

    switch (selectedDuration) {
      case '24 hours':
        endTime = now.add(const Duration(hours: 24));
        break;
      case '7 days':
        endTime = now.add(const Duration(days: 7));
        break;
      case '1 month':
        endTime = now.add(const Duration(days: 30));
        break;
      case '6 months':
        endTime = now.add(const Duration(days: 180));
        break;
      default:
        // Handle the case where an unknown duration is selected
        setState(() {
          isLoading = false;
        });
        if (kDebugMode) {
          print('Unknown duration selected');
        }
        return;
    }
    // Check if any option is empty
    if (options.any((option) => option.isEmpty)) {
      // Display an error message or handle accordingly
      setState(() {
        isLoading = false;
      });
      if (kDebugMode) {
        print('All options must be filled');
      }
      return;
    }
    final pollsBloc = BlocProvider.of<PollsBloc>(context);
    pollsBloc.add(
      CreatePoll(
        token: authToken!,
        info: {
          'pollData': {
            "options": options,
            "question": questionController.text,
            "is_paid": isPaid,
            "is_promoted": false,
            if (isPaid) "amount": amountController.text,
            "poll_type": selectedType,
            "poll_access": selectedPrivacy,
            "close_time": endTime.toIso8601String(),
          },
          if (mediaFile != null)
            'files': await MultipartFile.fromFile(
              mediaFile!.files.first.path!,
              filename: mediaFile!.files.first.name,
              contentType:
                  MediaType.parse('image/${mediaFile!.files.first.extension}'),
            ),
        },
      ),
    );
    // // Use your API service to create the poll
    // final Poll createdPoll = await pollApiService.createPoll(
    //   question: questionController.text,
    //   options: options,
    //   duration: selectedDuration,
    //   type: selectedType,
    //   privacy: selectedPrivacy,
    //   mediaFiles: mediaFiles,
    //   authToken: authToken!,
    //   endTime: endTime, // Pass the calculated endTime to the API service
    // );
  }

  _updatePoll() {
    setState(() {
      isLoading = true;
    });
    final List<Map<String, dynamic>> options = optionControllers
        .map((controller) => {
              'content': controller.text,
            })
        .toList();
// Convert the selected duration to a DateTime object
    DateTime now = DateTime.now();
    DateTime? endTime;

    switch (selectedDuration) {
      case '24 hours':
        endTime = now.add(const Duration(hours: 24));
        break;
      case '7 days':
        endTime = now.add(const Duration(days: 7));
        break;
      case '1 month':
        endTime = now.add(const Duration(days: 30));
        break;
      case '6 months':
        endTime = now.add(const Duration(days: 180));
        break;
      default:
        // Handle the case where an unknown duration is selected
        setState(() {
          isLoading = false;
        });
        if (kDebugMode) {
          print('Unknown duration selected');
        }
    }
    final pollsBloc = BlocProvider.of<PollsBloc>(context);
    pollsBloc.add(
      UpdatePoll(
        token: authToken!,
        pollId: widget.polls!.id.toString(),
        updatedData: {
          if (options.isNotEmpty) 'options': options,
          if (questionController.text.isNotEmpty)
            'question': questionController.text,
          if (amountController.text.isNotEmpty && isPaid)
            "amount": amountController.text,
          'poll_type': selectedType,
          'poll_access': selectedPrivacy,
          if (endTime != null) 'close_time': endTime.toIso8601String(),
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        title: Text(
          widget.isEdit ? 'Edit Poll' : 'Create Poll',
          style: const TextStyle(color: Colors.black),
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset(
              'assets/2geda-purple.png',
            ),
          ),
        ],
      ),
      body: BlocListener<PollsBloc, PollsState>(
        listener: (context, state) {
          if (state is PollsCreatedState) {
            setState(() {
              isLoading = false;
            });
            showToast(context, state.poll.message);
            Navigator.pop(context);
          } else if (state is PollUpdatedState) {
            setState(() {
              isLoading = false;
            });
            showToast(context, 'Poll updated successfully');
          } else if (state is PollsErrorState) {
            setState(() {
              isLoading = false;
            });
            showToast(context, state.message, true);
          }
        },
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(8.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Text("Poll question",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(
                  height: 10,
                ),
                TextFormField(
                  controller: questionController,
                  keyboardType: TextInputType.text,
                  decoration: InputDecoration(
                    labelText: 'Enter your question',
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(10.0),
                      borderSide: const BorderSide(),
                    ),
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                for (int i = 0; i < optionControllers.length; i++)
                  buildOptionTextField(i),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const SizedBox(
                      width: 10,
                    ),
                    TextButton(
                      onPressed: () {
                        setState(() {
                          optionControllers.add(TextEditingController());
                        });
                      },
                      child: const Row(
                        children: [
                          Icon(Icons.add_circle),
                          SizedBox(
                            width: 5,
                          ),
                          Text("Add option"),
                        ],
                      ),
                    ),
                  ],
                ),
                const Text("Poll duration",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(
                  height: 10,
                ),
                DropdownButtonFormField<String>(
                  value: null,
                  items: dropdownduration.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: SizedBox(
                        height: 20, // Adjust the height of the DropdownMenuItem
                        child: Center(
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedDuration = newValue!;
                    });
                  },
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Select one',
                    labelStyle: TextStyle(fontSize: 12),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black,
                        width: 1.0,
                      ),
                    ),
                  ),
                  icon: const Icon(
                    Icons.arrow_drop_down_rounded,
                    size: 30, // Adjust the icon size
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                const Text("Poll type",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(
                  height: 10,
                ),
                DropdownButtonFormField<String>(
                  value: null,
                  items: dropdownPostType.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: SizedBox(
                        height: 20, // Adjust the height of the DropdownMenuItem
                        child: Center(
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedType = newValue!;
                      isPaid = selectedType == 'Paid';
                    });
                  },
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Select one',
                    labelStyle: TextStyle(fontSize: 12),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black,
                        width: 1.0,
                      ),
                    ),
                  ),
                  icon: const Icon(
                    Icons.arrow_drop_down_rounded,
                    size: 30, // Adjust the icon size
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                if (isPaid)
                  const Text(
                    "Amount per vote",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                const SizedBox(
                  height: 10,
                ),
                if (isPaid)
                  TextFormField(
                    controller: amountController,
                    keyboardType: TextInputType.text,
                    decoration: InputDecoration(
                      labelText: 'price',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10.0),
                        borderSide: const BorderSide(),
                      ),
                    ),
                  ),
                const SizedBox(
                  height: 10,
                ),
                const Text("Poll privacy",
                    style: TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                    )),
                const SizedBox(
                  height: 10,
                ),
                DropdownButtonFormField<String>(
                  value: null,
                  items: dropdownPostPrivacy.map((String item) {
                    return DropdownMenuItem<String>(
                      value: item,
                      child: SizedBox(
                        height: 20, // Adjust the height of the DropdownMenuItem
                        child: Center(
                          child: Text(
                            item,
                            style: const TextStyle(
                              fontSize: 12,
                              fontWeight: FontWeight.w400,
                              color: Colors.black,
                            ),
                          ),
                        ),
                      ),
                    );
                  }).toList(),
                  onChanged: (String? newValue) {
                    setState(() {
                      selectedPrivacy = newValue!;
                    });
                  },
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                  decoration: const InputDecoration(
                    labelText: 'Select one',
                    labelStyle: TextStyle(fontSize: 12),
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        color: Colors.black,
                        width: 1.0,
                      ),
                    ),
                  ),
                  icon: const Icon(
                    Icons.arrow_drop_down_rounded,
                    size: 30, // Adjust the icon size
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                TextButton(
                  onPressed: () {
                    _pickMedia();
                  },
                  child: const Row(
                    children: [
                      Icon(Icons.image),
                      SizedBox(
                        width: 10,
                      ),
                      Text('Add Image or Video'),
                    ],
                  ),
                ),

                // Display selected images or videos
                if (mediaFile != null)
                  SizedBox(
                    height: 100, // Set the desired height
                    child: Image.file(
                      File(mediaFile!.files.first.path!),
                    ),
                  ),
                const SizedBox(
                  height: 10,
                ),
                isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : SizedBox(
                        height: 50.v,
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: widget.isEdit ? _updatePoll : _createPoll,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xff4e0ca2),
                            minimumSize: const Size(250, 40),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          child: Text(
                            "${widget.isEdit ? 'Update' : 'Create'} Poll",
                            style: TextStyle(
                              fontSize: 17.fSize,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget buildOptionTextField(int index) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text("Option ${index + 1}",
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
            )),
        const SizedBox(
          height: 10,
        ),
        TextFormField(
          controller: optionControllers[index],
          keyboardType: TextInputType.text,
          decoration: InputDecoration(
            labelText: 'Type Option',
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10.0),
              borderSide: const BorderSide(),
            ),
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            TextButton(
              onPressed: () {
                setState(() {
                  optionControllers.removeAt(index);
                });
              },
              child: const Row(
                children: [
                  Icon(Icons.remove_circle),
                  SizedBox(
                    width: 5,
                  ),
                  Text("Remove option"),
                ],
              ),
            ),
          ],
        )
      ],
    );
  }

// Function to handle image or video selection
  Future<void> _pickMedia() async {
    FilePickerResult? pickedFile = await FilePicker.platform.pickFiles();
    if (pickedFile != null) {
      // Handle the selected image file
      setState(() {
        mediaFile = pickedFile;
      });
    }
  }
}
