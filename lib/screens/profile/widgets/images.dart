import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:repository/profile/media/media.dart';
import 'package:shimmer/shimmer.dart';

import '../../../theme/theme_helper.dart';

class MediaImages extends StatefulWidget {
  const MediaImages({super.key});

  @override
  State<MediaImages> createState() => _MediaImagesState();
}

class _MediaImagesState extends State<MediaImages> {
  @override
  Widget build(BuildContext context) {
    return BlocBuilder<MediaBloc, MediaState>(
      builder: (context, state) {
        if (state is UserImagesLoadedState) {
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4),
            itemBuilder: (context, i) {
              return null;
            },
          );
        } else if (state is MediaFailure) {
          return Center(
            child: Text(state.message),
          );
        } else {
          return GridView.builder(
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4),
            itemBuilder: (context, i) {
              return Shimmer.fromColors(
                baseColor: appTheme.gray300,
                highlightColor: appTheme.whiteA700,
                child: Container(
                  decoration: BoxDecoration(
                    color: appTheme.whiteA700,
                  ),
                ),
              );
            },
          );
        }
      },
    );
  }
}
