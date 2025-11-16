import 'package:api/api.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';

class MusicCarouselWidget extends StatelessWidget {
  const MusicCarouselWidget({super.key, required this.musics});
  final List<Music> musics;
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 210.v,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: musics.length,
        itemBuilder: (context, i) {
          return MusicWidget(
            music: musics[i],
          );
        },
      ),
    );
  }
}

class MusicWidget extends StatefulWidget {
  const MusicWidget({super.key, required this.music});
  final Music music;

  @override
  State<MusicWidget> createState() => _MusicWidgetState();
}

class _MusicWidgetState extends State<MusicWidget> {
  String coverImage = '';

  @override
  void initState() {
    // TODO: implement initState
    coverImage = widget.music.coverImage ?? '';
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          height: 125.v,
          width: 140.h,
          margin: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(5),
            image: DecorationImage(
              image: CachedNetworkImageProvider(coverImage,
                  errorListener: (context) {
                setState(() {
                  coverImage =
                      'https://www.designformusic.com/wp-content/uploads/2018/11/trailer-tension-album-cover-3d-design.jpg';
                });
              }),
              fit: BoxFit.cover,
            ),
          ),
        ),
        SizedBox(
          height: 5.v,
        ),
        Text(
          widget.music.title,
          style: theme.textTheme.titleMedium,
        ),
        Text(
          widget.music.artist.artistName,
          style: theme.textTheme.bodySmall,
        ),
      ],
    );
  }
}
