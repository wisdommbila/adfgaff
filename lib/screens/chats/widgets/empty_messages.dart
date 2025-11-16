import 'package:flutter/material.dart';

class EmptyMessageScreen extends StatelessWidget {
  const EmptyMessageScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(14.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Spacer(),
          const Text(
            "Ice breaker? We got you!",
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          Wrap(
            children: [
              'hi, how are you?',
              'Do you like football?',
              'Do you have an office?',
              'I like your posts.',
            ]
                .map(
                  (txt) => Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: Colors.grey.withOpacity(0.1),
                        border: Border.all(
                          color: Colors.grey.withOpacity(0.2),
                        ),
                      ),
                      child: Text(txt),
                    ),
                  ),
                )
                .toList(),
          ),
          const SizedBox(
            height: 100,
          ),
        ],
      ),
    );
  }
}
