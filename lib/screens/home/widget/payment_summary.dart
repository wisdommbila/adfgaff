import 'package:flutter/material.dart';

class PaymentSummary extends StatelessWidget {
  final double amount;
  final String description;

  const PaymentSummary({
    super.key,
    required this.amount,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.purple),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('You are paying', style: TextStyle(fontSize: 16)),
          Text('\$$amount',
              style:
                  const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          Text(description, style: const TextStyle(color: Colors.grey)),
        ],
      ),
    );
  }
}
