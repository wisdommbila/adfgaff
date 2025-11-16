import 'package:flutter/material.dart';

class ImgaeMessageBody extends StatelessWidget {
  final bool isSent;
  const ImgaeMessageBody({
    super.key,
    required this.isSent,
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
              padding: const EdgeInsets.all(12),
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
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Wrap(
                    runSpacing: 4.0,
                    spacing: 4.0,
                    children: List.generate(
                      4,
                      (index) => SizedBox(
                        height: 100,
                        width: 100,
                        child: Image.asset("assets/images/image11.png"),
                      ),
                    ),
                  ),
                  Text(
                    "You should have sent the details together with the file.",
                    style: TextStyle(
                      color: isSent ? Colors.black : Colors.white,
                    ),
                  ),
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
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
