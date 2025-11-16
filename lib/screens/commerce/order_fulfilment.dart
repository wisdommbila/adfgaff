import 'package:flutter/material.dart';

class OrderFulfillment extends StatelessWidget {
  const OrderFulfillment({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Fulfillment'),
        centerTitle: true,
      ),
      body: const Padding(
        padding: EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Congratulations on making a sale! Now, let\'s talk about how you\'ll get your product to your customer.',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 16),
              Text(
                '1. Prepare Your Product: First things first, make sure your product is packaged securely and ready to be shipped. This includes proper packaging to protect the item during transit.',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 16),
              Text(
                '2. Collect Customer Information: When you receive an order, you\'ll need to gather the customer\'s shipping details. This typically includes their name, address, and contact number. Ensure all information is accurate to avoid delivery issues.',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 16),
              Text(
                '3. Coordinate with our Delivery Company: If you opt for direct delivery to the customer\'s address, provide the delivery company with the necessary information, including the customer\'s phone number. This allows them to contact the customer if needed during delivery.',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
              SizedBox(height: 16),
              Text(
                '4. Confirm Shipment: Once the product reaches the delivery agent, it\'s essential to confirm delivery. This helps ensure that the transaction is complete.',
                style: TextStyle(
                  fontSize: 14,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BuildStep extends StatelessWidget {
  const BuildStep(
      {super.key,
      required this.stepNumber,
      required this.title,
      required this.description});
  final int stepNumber;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return const Placeholder();
  }
}
