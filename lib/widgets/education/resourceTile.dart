import 'package:flutter/material.dart';

class ResourceTile extends StatelessWidget {
  const ResourceTile({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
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
                color: Colors.blue,
              ),
            ),
            const Flexible(
              child: Text(
                "Joint Admission and Matriculations Board",
              ),
            )
          ],
        ),
      ),
    );
  }
}
