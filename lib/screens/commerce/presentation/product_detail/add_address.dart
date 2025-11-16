import 'package:flutter/material.dart';

class AddAddress extends StatefulWidget {
  const AddAddress({super.key});

  @override
  State<AddAddress> createState() => _AddAddressState();
}

class _AddAddressState extends State<AddAddress> {
  final _formKey = GlobalKey<FormState>();
  void _submit() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState?.save();
      // Perform the login action here, e.g., send the email and password to your server
      // ScaffoldMessenger.of(context)
      //     .showSnackBar(const SnackBar(content: Text('Logging in...')));
    }
  }

  // var tfirstname = TextEditingController();
  // final _lastname = TextEditingController();
  // final _deliveryAddress = TextEditingController();
  // final _city = TextEditingController();

  final religionController = TextEditingController();
  final stateController = TextEditingController();
  String? _firstname = '';
  final String _lastname = '';
  final String _deliveryAddress = '';
  String? _religion = '';
  final String _city = '';
  bool _isDefaultAddress = false;
  final bool _isRadioSelected = false;
  int selectedradio = 0;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final gap = SizedBox(
      height: size.height * .02,
    );
    return Scaffold(
      appBar: AppBar(
        title: const Text("Add Address"),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16),
        child: Form(
          key: _formKey,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'First name',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter the First name';
                    }

                    return null;
                  },
                  onSaved: (value) => _firstname = value!,
                ),
                gap,
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Last name',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter the Last name';
                    }

                    return null;
                  },
                  onSaved: (value) => _firstname = value!,
                ),
                gap,
                TextFormField(
                  decoration: const InputDecoration(
                    labelText: 'Delivery address',
                    border: OutlineInputBorder(),
                  ),
                  keyboardType: TextInputType.text,
                  validator: (value) {
                    if (value!.isEmpty) {
                      return 'Please enter the delivery address';
                    }

                    return null;
                  },
                  onSaved: (value) => _firstname = value!,
                ),
                gap,
                DropdownMenu(
                  width: 450,
                  hintText: "Religion",
                  controller: religionController,
                  requestFocusOnTap: true,
                  enableFilter: true,
                  enableSearch: true,
                  inputDecorationTheme: const InputDecorationTheme(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        style: BorderStyle.solid,
                      ),
                    ),
                  ),

                  // label: const Text('Color'),
                  onSelected: (String? state) {
                    setState(() {
                      _religion = state;
                    });
                  },
                  dropdownMenuEntries: ["Christain", "Muslim", "others"]
                      .map<DropdownMenuEntry<String>>((String state) {
                    return DropdownMenuEntry(
                      value: state,
                      label: state,
                      enabled: true,
                      style: MenuItemButton.styleFrom(),
                    );
                  }).toList(),
                ),
                gap,
                DropdownMenu(
                  width: 450,
                  hintText: "City",
                  controller: stateController,
                  requestFocusOnTap: true,
                  enableFilter: true,
                  enableSearch: true,
                  inputDecorationTheme: const InputDecorationTheme(
                    border: OutlineInputBorder(
                      borderSide: BorderSide(
                        width: 1,
                        style: BorderStyle.solid,
                      ),
                    ),
                  ),

                  // label: const Text('Color'),
                  onSelected: (String? state) {
                    setState(() {
                      _religion = state;
                    });
                  },
                  dropdownMenuEntries: ["Lagos", "Abuja", "Portacort"]
                      .map<DropdownMenuEntry<String>>((String state) {
                    return DropdownMenuEntry(
                      value: state,
                      label: state,
                      enabled: true,
                      style: MenuItemButton.styleFrom(),
                    );
                  }).toList(),
                ),
                SizedBox(
                  height: size.height * .2,
                ),
                RadioListTile(
                    title: const Text("Set as default address"),
                    value: false,
                    groupValue: _isDefaultAddress,
                    toggleable: true,
                    onChanged: (bool? value) {
                      setState(() {
                        selectedradio = (selectedradio + 1) % 2;
                        print(value);
                        if (selectedradio == 0) {
                          _isDefaultAddress = false;
                        } else {
                          _isDefaultAddress = true;
                        }
                      });
                    }),
                Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Center(
                      child: ElevatedButton(
                        onPressed: () {},
                        // onPressed: _submit,
                        style: ElevatedButton.styleFrom(
                            fixedSize: Size(size.width * .8, size.width * .09),
                            textStyle: const TextStyle(color: Colors.white)),
                        child: const Text('Save',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                            )),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LabeledRadio extends StatelessWidget {
  const LabeledRadio({
    super.key,
    required this.label,
    required this.padding,
    required this.groupValue,
    required this.value,
    required this.onChanged,
  });

  final String label;
  final EdgeInsets padding;
  final bool groupValue;
  final bool value;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {
        if (value != groupValue) {
          onChanged(value);
        }
      },
      child: Padding(
        padding: padding,
        child: Row(
          children: <Widget>[
            Radio<bool>(
              groupValue: groupValue,
              value: value,
              onChanged: (bool? newValue) {
                onChanged(newValue!);
              },
            ),
            Text(label),
          ],
        ),
      ),
    );
  }
}
