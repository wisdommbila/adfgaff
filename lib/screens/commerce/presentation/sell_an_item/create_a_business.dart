import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/screens/commerce/presentation/product_detail/add_address.dart';
import 'package:twogeda/screens/commerce/presentation/sell_an_item/set_availibility.dart';

import '../../provider/commerce_provider.dart';

class CreateABusiness extends StatefulWidget {
  const CreateABusiness({super.key});

  @override
  State<CreateABusiness> createState() => _CreateABusinessState();
}

class _CreateABusinessState extends State<CreateABusiness> {
  final _formKey = GlobalKey<FormState>();

  final religionController = TextEditingController();
  final stateController = TextEditingController();

  bool? _sameshipingAddress;
  bool _directpayment = false;
  bool _usephonenumber = false;
  bool _isContinueButtonEnabled = false;

  void togglephoneoremail() {
    setState(() {
      _usephonenumber = !_usephonenumber;
    });
  }

  int selectedradio = 0;
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController confirmPasswordController =
      TextEditingController();
  final TextEditingController businessnameController = TextEditingController();
  final TextEditingController businessAddress = TextEditingController();
  final TextEditingController businessdescription = TextEditingController();

  bool _isObscured = true;

  @override
  void initState() {
    super.initState();
    businessnameController.addListener(_checkIfContinueButtonShouldBeEnabled);
    businessdescription.addListener(_checkIfContinueButtonShouldBeEnabled);
  }

  @override
  void dispose() {
    businessnameController
        .removeListener(_checkIfContinueButtonShouldBeEnabled);
    businessdescription.removeListener(_checkIfContinueButtonShouldBeEnabled);
    businessnameController.dispose();
    businessdescription.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  void _checkIfContinueButtonShouldBeEnabled() {
    setState(() {
      _isContinueButtonEnabled = businessnameController.text.isNotEmpty &&
          businessdescription.text.isNotEmpty;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final gap = SizedBox(
      height: size.height * .02,
    );

    return Scaffold(
      appBar: AppBar(
        title: const Text("Create Business"),
        centerTitle: true,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 8.0,
        actions: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Image.asset("assets/2geda-purple.png"),
          )
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const Text("Unlock Your Commerce Experience"),
            const Text("Please fill this form to continue"),
            SizedBox(
              height: size.width * .9 * .5,
              width: size.width * .9,
              child: Stack(
                children: [
                  Container(
                    height: size.width * .9 * .5 * .5,
                    width: size.width * .9,
                    color: mypurple,
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.center,
                          child: IconButton(
                              splashRadius: 1,
                              padding: const EdgeInsets.only(top: 20),
                              onPressed: () {},
                              icon: const Column(
                                children: [
                                  Icon(
                                    Icons.wallpaper,
                                    color: Colors.white,
                                  ),
                                  Text(
                                    "Add Cover Photo",
                                    style: TextStyle(color: Colors.white),
                                  ),
                                ],
                              )),
                        ),
                        Positioned(
                            bottom: 4,
                            right: 4,
                            child: CircleAvatar(
                              radius: 10,
                              child: IconButton(
                                  padding: const EdgeInsets.all(0),
                                  onPressed: () {},
                                  icon: const Icon(
                                    Icons.edit,
                                    color: Colors.white,
                                    size: 10,
                                  )),
                            )),
                      ],
                    ),
                  ),
                  Align(
                      alignment: Alignment.center,
                      child: Stack(
                        children: [
                          CircleAvatar(
                            backgroundColor: Colors.white,
                            radius: size.width * .9 * .5 * .5 * .3,
                            child: const Icon(Icons.person),
                          )
                        ],
                      )),
                ],
              ),
            ),
            Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 32.0, vertical: 16),
              child: Form(
                key: _formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      TextFormField(
                        controller: businessnameController,
                        decoration: const InputDecoration(
                          labelText: 'Business name',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter the Business name';
                          }
                          return null;
                        },
                      ),
                      gap,
                      TextFormField(
                        controller: businessAddress,
                        decoration: const InputDecoration(
                          labelText: 'Business address',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.text,
                      ),
                      gap,
                      TextFormField(
                        controller: businessdescription,
                        decoration: const InputDecoration(
                          labelText: 'Business description',
                          border: OutlineInputBorder(),
                        ),
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value!.isEmpty) {
                            return 'Please enter the Business description';
                          }
                          return null;
                        },
                      ),
                      gap,
                      _usephonenumber
                          ? TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Business phone number',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.phone,
                            )
                          : TextFormField(
                              decoration: const InputDecoration(
                                labelText: 'Business Email Address',
                                border: OutlineInputBorder(),
                              ),
                              keyboardType: TextInputType.emailAddress,
                            ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          TextButton(
                            onPressed: () {
                              togglephoneoremail();
                            },
                            child: _usephonenumber
                                ? const Text("Use email instead")
                                : const Text("Use phone number instead"),
                          )
                        ],
                      ),
                      gap,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: LabeledRadio(
                              label: 'Direct Payments',
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              value: true,
                              groupValue: _directpayment,
                              onChanged: (bool newValue) {
                                setState(() {
                                  _directpayment = newValue;
                                });
                              },
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              color: Colors.grey.shade100,
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: LabeledRadio(
                              label: 'Pay To 2geda',
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 8.0),
                              value: false,
                              groupValue: _directpayment,
                              onChanged: (bool newValue) {
                                setState(() {
                                  _directpayment = newValue;
                                });
                              },
                            ),
                          ),
                        ],
                      ),
                      gap,
                      Row(
                        children: [
                          const Text("Shipping info"),
                          SizedBox(
                            width: size.width * .6,
                            child: RadioListTile(
                                contentPadding: EdgeInsets.zero,
                                title: const Text(
                                  "Same as business address",
                                  style: TextStyle(color: Colors.grey),
                                ),
                                value: false,
                                groupValue: _sameshipingAddress,
                                toggleable: true,
                                onChanged: (bool? value) {
                                  setState(() {
                                    _sameshipingAddress = value;
                                    print(_sameshipingAddress);
                                  });
                                }),
                          ),
                        ],
                      ),
                      _sameshipingAddress == false
                          ? Container()
                          : Column(
                              children: [
                                gap,
                                TextFormField(
                                  decoration: const InputDecoration(
                                    labelText: 'Shipping address',
                                    border: OutlineInputBorder(),
                                  ),
                                  keyboardType: TextInputType.text,
                                ),
                              ],
                            ),
                      gap,
                      TextFormField(
                        controller: passwordController,
                        decoration: InputDecoration(
                          labelText: 'Create Password',
                          hintText: 'Create Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _isObscured = !_isObscured;
                              });
                            },
                            icon: Icon(
                              _isObscured
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        obscureText: _isObscured,
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please enter business password';
                          }
                          return null;
                        },
                      ),
                      gap,
                      TextFormField(
                        controller: confirmPasswordController,
                        decoration: InputDecoration(
                          labelText: 'Confirm Password',
                          hintText: 'Confirm Password',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8.0),
                          ),
                          suffixIcon: IconButton(
                            onPressed: () {
                              setState(() {
                                _isObscured = !_isObscured;
                              });
                            },
                            icon: Icon(
                              _isObscured
                                  ? Icons.visibility
                                  : Icons.visibility_off,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                        obscureText: _isObscured,
                        keyboardType: TextInputType.text,
                        validator: (value) {
                          if (value == null || value.isEmpty) {
                            return 'Please confirm business password';
                          }
                          if (value != passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
                      ),
                      gap,
                      SizedBox(
                        width: double.infinity,
                        child: ElevatedButton(
                          onPressed: _isContinueButtonEnabled
                              ? () {
                                  Provider.of<CommerceProvider>(context,
                                          listen: false)
                                      .createaStore(
                                    businessnameController.text,
                                    businessdescription.text,
                                  );
                                  Navigator.push<void>(
                                    context,
                                    MaterialPageRoute<void>(
                                      builder: (BuildContext context) =>
                                          const SetAvailibility(),
                                    ),
                                  );
                                }
                              : null,
                          style: ButtonStyle(
                            backgroundColor: WidgetStateProperty.all<Color>(
                                _isContinueButtonEnabled
                                    ? mypurple
                                    : Colors.grey),
                          ),
                          child: const Text(
                            'Continue',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
