import 'package:flutter/material.dart';

class PropertySelector extends StatefulWidget {
  const PropertySelector(
      {super.key, required this.property, required this.title});

  final List property;
  final String title;

  @override
  State<PropertySelector> createState() => _PropertySelectorState();
}

class _PropertySelectorState extends State<PropertySelector> {
  int? selectedindex = 0;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Wrap(
          spacing: 8.0,
          children: [
            ...List.generate(
                widget.property.length,
                (int index) => Builder(
                      builder: (context) {
                        final properties = widget.property;
                        return SizedBox(
                          width: 50,
                          child: RadioListTile(
                            toggleable: true,
                            title: Text(properties[index]),
                            selected: selectedindex == index,
                            value: index,
                            groupValue: selectedindex,
                            onChanged: (value) => setState(() {
                              // selectedindex = value ? index : null;
                            }),
                          ),
                        );
                      },
                    ))
          ],
        )
      ],
    );
  }
}
