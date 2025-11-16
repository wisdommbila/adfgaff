import 'package:flutter/material.dart';

import '../../../../models/ticket.dart';

class EditDialog extends StatelessWidget {
  final Event eventData;
  const EditDialog({super.key, required this.eventData});

  @override
  Widget build(BuildContext context) {
    // Implement your edit dialog content here
    return AlertDialog(
      title: const Text('Edit Event'),
      content: const SizedBox(), // Your form fields for editing event details,
      actions: [
        TextButton(
          onPressed: () {
            // Handle Save button press
            // Update the event data and close the dialog
            Navigator.of(context).pop();
          },
          child: const Text('Save'),
        ),
        TextButton(
          onPressed: () {
            // Close the dialog without saving changes
            Navigator.of(context).pop();
          },
          child: const Text('Cancel'),
        ),
      ],
    );
  }
}
