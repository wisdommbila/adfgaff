import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'provider/commerce_provider.dart';

class SortByLocation extends StatefulWidget {
  const SortByLocation({super.key});

  @override
  _SortByLocationState createState() => _SortByLocationState();
}

class _SortByLocationState extends State<SortByLocation> {
  Map<String, bool> states = {
    "Show all": false,
    "Abia": false,
    "Adamawa": false,
    "Akwa Ibom": false,
    "Anambra": false,
    "Bauchi": false,
    "Bayelsa": false,
    "Benue": false,
    "Borno": false,
    "Cross River": false,
    "Delta": false,
    "Ebonyi": false,
    "Edo": false,
  };

  void _onChanged(String key, bool value) {
    setState(() {
      // Set all states to false
      states.updateAll((key, value) => false);

      // If "Show all" is selected, set all states to true
      if (key == "Show all") {
        // states.updateAll((key, value) => true);
      } else {
        states[key] = value;
      }
    });
  }

  String selectedState = '';
  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Sort by Location",
          style: TextStyle(
              color: Colors.purple), // Replace 'mypurple' with Colors.purple
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 1.0,
      ),
      bottomNavigationBar: Padding(
        padding:
            const EdgeInsets.only(bottom: 16.0, left: 16, right: 16, top: 4),
        child: ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
          },
          style: ElevatedButton.styleFrom(
              fixedSize: Size(size.width * .8, size.width * .09),
              textStyle: const TextStyle(color: Colors.white)),
          child: const Text('Save', style: TextStyle(color: Colors.white)),
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Consumer<CommerceProvider>(
            builder: (context, commerceProvider, child) {
          return ListView.builder(
            itemCount: commerceProvider.states.keys.length,
            itemBuilder: (context, index) {
              String key = commerceProvider.states.keys.elementAt(index);
              return CheckboxListTile(
                title: Text(key),
                value: commerceProvider.states[key],
                onChanged: (bool? value) {
                  if (value != null) {
                    commerceProvider.onStateChanged(key, value);
                  }
                },
              );
            },
          );
        }),
      ),
    );
  }
}
