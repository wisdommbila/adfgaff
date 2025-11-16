import 'package:flutter/material.dart';

class VoiceMessageBody extends StatelessWidget {
  final bool isSent;
  const VoiceMessageBody({
    this.isSent = true,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Row(
        mainAxisAlignment:
            isSent ? MainAxisAlignment.start : MainAxisAlignment.end,
        children: [
          ConstrainedBox(
            constraints: const BoxConstraints(
              maxWidth: 230,
            ),
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSent ? Colors.white : Colors.deepPurple,
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    offset: const Offset(1, 1),
                    blurRadius: 12.0,
                  ),
                ],
                borderRadius: BorderRadius.circular(14.0),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      const Icon(Icons.play_arrow),
                      Flexible(child: Slider(value: 0, onChanged: (v) {})),
                      Text(
                        "0:00/3:21",
                        style: TextStyle(
                          fontSize: 11.0,
                        ),
                      ),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      const Text(
                        "10:30pm",
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 9.0,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
