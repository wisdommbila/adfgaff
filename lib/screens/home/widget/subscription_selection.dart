import 'package:flutter/material.dart';

class SubscriptionSelection extends StatelessWidget {
  final String duration;
  final double price;

  const SubscriptionSelection({
    super.key,
    required this.duration,
    required this.price,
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
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text('You have selected', style: TextStyle(fontSize: 16)),
              Text(duration,
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Card(
                  color: Colors.yellow,
                  elevation: 0,
                  child: Padding(
                    padding: EdgeInsets.all(4.0),
                    child: Text("Season Server"),
                  )),
              Text('\$$price',
                  style: const TextStyle(
                      fontSize: 18, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}
