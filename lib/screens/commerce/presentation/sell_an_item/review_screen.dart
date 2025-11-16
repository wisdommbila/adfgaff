import 'package:flutter/material.dart';
import 'package:flutter_rating/flutter_rating.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/screens/home/widget/review_card.dart';

import '../../provider/commerce_provider.dart';

class ReviewsScreen extends StatefulWidget {
  const ReviewsScreen({super.key});

  @override
  State<ReviewsScreen> createState() => _ReviewsScreenState();
}

class _ReviewsScreenState extends State<ReviewsScreen> {
  final List<Map<String, dynamic>> reviews = [
    {
      'reviewerName': 'Faith Awokunle',
      'reviewDate': '2w',
      'rating': 4.0,
      'reviewText':
          'Exceptional product! Impressive quality, versatile features, and user-friendly design. A must-have for anyone seeking top-notch performance. Highly recommend this outstanding product.',
      'avatarUrl': 'https://via.placeholder.com/150',
    },
    {
      'reviewerName': 'Faith Awokunle',
      'reviewDate': '3d',
      'rating': 4.0,
      'reviewText':
          'Exceptional product! Impressive quality, versatile features, and user-friendly design. A must-have for anyone seeking top-notch performance. Highly recommend this outstanding product.',
      'avatarUrl': 'https://via.placeholder.com/150',
    },
    {
      'reviewerName': 'Faith Awokunle',
      'reviewDate': '1h',
      'rating': 4.0,
      'reviewText':
          'Exceptional product! Impressive quality, versatile features, and user-friendly design. A must-have for anyone seeking top-notch performance. Highly recommend this outstanding product.',
      'avatarUrl': 'https://via.placeholder.com/150',
    },
    {
      'reviewerName': 'Faith Awokunle',
      'reviewDate': 'Just now',
      'rating': 4.0,
      'reviewText':
          'Exceptional product! Impressive quality, versatile features, and user-friendly design. A must-have for anyone seeking top-notch performance. Highly recommend this outstanding product.',
      'avatarUrl': 'https://via.placeholder.com/150',
    },
  ];
  final double _rating = 0.0;
  void addReviewTapped() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (context) {
        return Padding(
          padding: MediaQuery.of(context).viewInsets,
          child: Container(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                const Text(
                  'Rate this Product',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                const Text(
                  "Your opinion matters! Help the community by rating the \nproducts you've tried. ֫Share your experience to guide fellow \nshoppers.",
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 16),
                Consumer<CommerceProvider>(
                    builder: (context, commerceProvider, child) {
                  return StarRating(
                    color: Colors.yellow.shade900,
                    rating: commerceProvider.rating,
                    allowHalfRating: false,
                    onRatingChanged: (rating) =>
                        commerceProvider.setrating(rating),
                  );
                }),
                const SizedBox(height: 16),
                const Text(
                  'Any Comments?',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Card(
                  color: mypurple.withOpacity(.3),
                  elevation: 0,
                  child: const Padding(
                    padding: EdgeInsets.all(8.0),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Share your experience",
                        fillColor: mypurple,
                        disabledBorder: InputBorder.none,
                        border: InputBorder.none,
                      ),
                      maxLines: 4,
                      maxLength: 5000,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.all(Radius.circular(8.0)),
                          ),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 24,
                            vertical: 12,
                          ),
                          textStyle: const TextStyle(fontSize: 18),
                        ),
                        child: const Padding(
                          padding: EdgeInsets.all(8.0),
                          child: Text(
                            'Review product',
                            style: TextStyle(color: Colors.white),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Reviews",
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        surfaceTintColor: Colors.white,
        shadowColor: Colors.grey,
        elevation: 1.0,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: reviews.length,
                itemBuilder: (context, index) {
                  final review = reviews[index];
                  return ReviewCard(
                    reviewerName: review['reviewerName'],
                    reviewDate: review['reviewDate'],
                    rating: review['rating'],
                    reviewText: review['reviewText'],
                    avatarUrl: review['avatarUrl'],
                  );
                },
              ),
            ),
            Row(
              children: [
                Expanded(
                  child: ElevatedButton(
                    onPressed: addReviewTapped,
                    style: ElevatedButton.styleFrom(
                      shape: const RoundedRectangleBorder(
                        borderRadius: BorderRadius.all(Radius.circular(8.0)),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 12,
                      ),
                      textStyle: const TextStyle(fontSize: 18),
                    ),
                    child: const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Text(
                        'Review product',
                        style: TextStyle(color: Colors.white),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
