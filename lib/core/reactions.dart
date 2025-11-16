import 'package:flutter/material.dart';
import 'package:flutter_reaction_button/flutter_reaction_button.dart';
import 'package:twogeda/core/app_export.dart';

List<Reaction<int>> getPostReactions(String totalReactions) {
  List<Reaction<int>> postReactions = [
    Reaction<int>(
      value: 1,
      title: _buildEmojiTitle(
        'Like',
      ),
      previewIcon: _buildEmojiPreviewIcon(
        ImageConstant.like,
      ),
      icon: _buildReactionsIcon(
        ImageConstant.like,
        Text(
          totalReactions,
          style: theme.textTheme.titleMedium,
        ),
      ),
    ),
    Reaction<int>(
      value: 2,
      title: _buildEmojiTitle(
        'Dislike',
      ),
      previewIcon: _buildEmojiPreviewIcon(
        ImageConstant.dislike,
      ),
      icon: _buildReactionsIcon(
        ImageConstant.dislike,
        Text(
          totalReactions,
          style: theme.textTheme.titleMedium,
        ),
      ),
    ),
    Reaction<int>(
      value: 3,
      title: _buildEmojiTitle(
        'Love',
      ),
      previewIcon: _buildEmojiPreviewIcon(
        ImageConstant.love,
      ),
      icon: _buildReactionsIcon(
        ImageConstant.love,
        Text(
          totalReactions,
          style: theme.textTheme.titleMedium,
        ),
      ),
    ),
    Reaction<int>(
      value: 4,
      title: _buildEmojiTitle(
        'Sad',
      ),
      previewIcon: _buildEmojiPreviewIcon(
        ImageConstant.sad,
      ),
      icon: _buildReactionsIcon(
        ImageConstant.sad,
        Text(
          totalReactions,
          style: theme.textTheme.titleMedium,
        ),
      ),
    ),
    Reaction<int>(
      value: 5,
      title: _buildEmojiTitle(
        'Angry',
      ),
      previewIcon: _buildEmojiPreviewIcon(
        ImageConstant.angry,
      ),
      icon: _buildReactionsIcon(
        ImageConstant.angry,
        Text(
          totalReactions,
          style: theme.textTheme.titleMedium,
        ),
      ),
    ),
  ];
  return postReactions;
}

Widget _buildEmojiTitle(String title) {
  return Container(
    margin: const EdgeInsets.only(bottom: 8),
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    decoration: BoxDecoration(
      color: Colors.black.withOpacity(.75),
      borderRadius: BorderRadius.circular(15),
    ),
    child: Text(
      title,
      style: const TextStyle(
        color: Colors.white,
        fontSize: 8,
        fontWeight: FontWeight.bold,
      ),
    ),
  );
}

Widget _buildEmojiPreviewIcon(String path) {
  return CustomImageView(
    imagePath: path,
  );
}

Widget _buildReactionsIcon(String path, Text text) {
  return Container(
    color: Colors.transparent,
    child: Row(
      children: <Widget>[
        CustomImageView(
          imagePath: path,
          height: 25,
        ),
        const SizedBox(width: 5),
        text,
      ],
    ),
  );
}
