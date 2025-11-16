import 'package:flutter/material.dart';
import 'package:twogeda/screens/home/models/reaction_type.dart';

class ReactionPicker extends StatelessWidget {
  final Offset position; // Position to anchor the picker
  final List<ReactionType> reactions; // List of available reactions
  final Function(int reactionId) onReactionSelected;

  const ReactionPicker({
    super.key,
    required this.position,
    required this.reactions,
    required this.onReactionSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Positioned(
      left: position.dx,
      top: position.dy,
      child: Material(
        color: Colors.transparent,
        child: Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            boxShadow: const [
              BoxShadow(
                color: Colors.black26,
                blurRadius: 8,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: reactions.map((reaction) {
              return GestureDetector(
                onTap: () {
                  onReactionSelected(reaction.id!);
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        reaction.emoji,
                        style: const TextStyle(fontSize: 24),
                      ),
                      Text(
                        reaction.label,
                        style: const TextStyle(fontSize: 12),
                      ),
                    ],
                  ),
                ),
              );
            }).toList(),
          ),
        ),
      ),
    );
  }
}

void showReactionPickerOverlay({
  required BuildContext context,
  required Offset position,
  required List<ReactionType> reactions,
  required Function(int reactionId) onReactionSelected,
}) {
  final overlay = Overlay.of(context);
  OverlayEntry? overlayEntry;
  overlayEntry = OverlayEntry(
    builder: (context) => Stack(
      children: [
        GestureDetector(
          onTap: () {
            overlayEntry?.remove();
          },
          child: Container(
            color: Colors.transparent,
          ),
        ),
        ReactionPicker(
          position: position,
          reactions: reactions,
          onReactionSelected: (reactionId) {
            onReactionSelected(reactionId);
            overlayEntry?.remove();
          },
        ),
      ],
    ),
  );

  overlay.insert(overlayEntry);
}
