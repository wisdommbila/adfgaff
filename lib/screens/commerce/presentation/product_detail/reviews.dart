import 'package:flutter/material.dart';

import '../../widgets/product_review.dart';

class ReviewScreen extends StatelessWidget {
  const ReviewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Reviews"),
        centerTitle: true,
      ),
      body: ListView(
        children: const [
          ProductReview(
            reviewText: 'This is Excptional',
          ),
        ],
      ),
    );
  }
}
