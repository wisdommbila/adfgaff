import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/ticketPages/buyTicket/presentation/comps/reciever_details.dart';

import '../create_ticket.dart';

class TicketForm extends StatelessWidget {
  final TicketFormData ticketFormData;
  final VoidCallback onDelete;
  final VoidCallback onAdd;
  final TextEditingController Function() getSelectedController;
  final bool isSelected;
  final Function(bool, bool) onSelectionChanged; // Add this callback

  const TicketForm({
    super.key,
    required this.ticketFormData,
    required this.onDelete,
    required this.onAdd,
    required this.getSelectedController,
    required this.isSelected,
    required this.onSelectionChanged, // Pass the callback through the constructor
  });
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            border: Border.all(
              width: 1,
              color: appTheme.blueGray10001,
            ),
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              Expanded(
                child: GestureDetector(
                  // onTap: () {
                  //   onSelectionChanged(
                  //       true, false); // Notify the parent about the change
                  // },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? Colors.white
                          : const Color.fromRGBO(230, 210, 255, 1.0),
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        bottomLeft: Radius.circular(30),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Icon(Icons.add),
                          Text(
                            "Free ticket",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: GestureDetector(
                  onTap: () {
                    onSelectionChanged(
                        false, true); // Notify the parent about the change
                  },
                  child: Container(
                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color.fromRGBO(230, 210, 255, 1.0)
                          : Colors.white,
                      borderRadius: const BorderRadius.only(
                        topRight: Radius.circular(30),
                        bottomRight: Radius.circular(30),
                      ),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Column(
                        children: [
                          Icon(Icons.add),
                          Text(
                            "Paid ticket",
                            style: TextStyle(
                              fontSize: 14,
                              fontWeight: FontWeight.w400,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(
          height: 10,
        ),
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              border: Border.all(width: 1, color: Colors.grey),
              borderRadius: BorderRadius.circular(10)),
          child: Column(
            children: [
              MyTextField(
                labelText: "Ticket name",
                controller: ticketFormData.nameController,
                hintText: 'e.g early bird, regular, etc',
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(
                    child: MyTextField(
                      labelText: 'Quantity',
                      controller: ticketFormData.nameController,
                      hintText: 'e.g 1, 2, 3, etc',
                    ),
                  ),
                  const Spacer(),
                  Expanded(
                    child: TextFormField(
                      controller: TextEditingController(
                          text: getSelectedController().text),
                      readOnly: isSelected ? true : false,
                      decoration: InputDecoration(
                        labelStyle: const TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                        ),
                        labelText: 'Price', // Label text for the input field
                        hintText: isSelected ? 'FREE TICKET' : 'PAID TICKET',
                        hintStyle: const TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.w400,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                      ),
                      keyboardType: TextInputType.number,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Please enter the price';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              const SizedBox(
                height: 10,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [

                  CustomElevatedButton(
                    width: 82,
                    height: 35,
                    onPressed: onDelete,
                    text: 'Delete',
                    buttonStyle: CustomButtonStyles.fillRedTL10,
                    buttonTextStyle: theme.textTheme.titleMedium!.copyWith(
                      color: appTheme.whiteA700,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
