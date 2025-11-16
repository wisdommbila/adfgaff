import 'package:flutter/material.dart';

class ChatCategoryCard extends StatelessWidget {
  final String label;
  final String value;
  final String bgImage;
  final IconData? iconData;
  final bool showAddIcon;
  final VoidCallback onSelect;

  const ChatCategoryCard({
    required this.label,
    required this.value,
    required this.onSelect,
    required this.bgImage,
    this.iconData,
    this.showAddIcon = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onSelect,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Container(
          // Remove a fixed width; let the parent (Expanded) define it.
          height: 120,
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage(bgImage),
              fit: BoxFit.cover,
            ),
          ),
          // Gradient overlay to help with text readability
          child: Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.transparent,
                ],
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
              ),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Top row with left icon and right add button (or placeholder)
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    iconData != null
                        ? Icon(iconData, color: Colors.white)
                        : const SizedBox(width: 24),
                    showAddIcon
                        ? Container(
                            height: 24,
                            width: 24,
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.8),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(
                              Icons.add,
                              size: 16,
                              color: Colors.black,
                            ),
                          )
                        : const SizedBox(width: 24),
                  ],
                ),
                // Bottom texts: value and label
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      value,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 22,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      label,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
