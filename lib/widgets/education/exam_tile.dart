import 'package:flutter/material.dart';
import 'package:twogeda/models/education/exam_model.dart';
import 'package:url_launcher/url_launcher.dart';

class ExaminationTile extends StatelessWidget {
  final Exam examinaation;
  const ExaminationTile({
    required this.examinaation,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: GestureDetector(
        onTap: () async {
          await launchUrl(
            Uri.parse(examinaation.url),
          );
        },
        child: Container(
          width: double.maxFinite,
          height: 80,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            borderRadius: BorderRadius.circular(8.0),
          ),
          child: Row(
            children: [
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: Container(
                  padding: const EdgeInsets.all(12),
                  height: 70,
                  width: 70,
                  child: Image.network(
                    examinaation.image,
                    fit: BoxFit.contain,
                    height: 70,
                    width: 70,
                  ),
                ),
              ),
              Flexible(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Text(
                      examinaation.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      examinaation.description,
                      style: const TextStyle(
                        fontSize: 13.0,
                      ),
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
