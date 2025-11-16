import 'package:flutter/material.dart';
import 'package:twogeda/models/education/exam_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ExaminationGridCard extends StatelessWidget {
  final Exam examinaation;

  const ExaminationGridCard({
    required this.examinaation,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () async {
        await launchUrl(
          Uri.parse(examinaation.url),
        );
      },
      child: Container(
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.grey.withOpacity(0.5),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.all(8.0),
              child: SizedBox(
                height: 50,
                width: 50,
                child: Image.network(
                  examinaation.image,
                  fit: BoxFit.contain,
                  height: 50,
                  width: 50,
                ),
              ),
            ),
            Text(
              examinaation.name,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            Text(
              examinaation.description,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
