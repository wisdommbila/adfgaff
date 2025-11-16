import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

class CategoryComponent extends StatelessWidget {
  const CategoryComponent({
    super.key,
    required this.imgUrl,
    required this.cartName,
    required this.isonline,
    required this.radius,
    this.onTap,
  });
  final String imgUrl;
  final String cartName;
// TODO: Remove only for test
  final bool isonline;
  final double radius;
  final void Function()? onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          isonline
              ? CachedNetworkImage(
                  imageUrl: imgUrl,
                  imageBuilder: (context, imageProvider) => CircleAvatar(
                    radius: radius,
                    backgroundImage: imageProvider,
                  ),
                  placeholder: (context, url) => CircleAvatar(
                    radius: radius,
                    backgroundColor: Colors.grey[200],
                    child: const CircularProgressIndicator(),
                  ),
                  errorWidget: (context, url, error) => CircleAvatar(
                    radius: radius,
                    backgroundColor: Colors.grey[200],
                    child: Icon(
                      Icons.person,
                      size: radius / 3,
                      color: Colors.grey,
                    ),
                  ),
                )
              : CircleAvatar(
                  radius: radius,
                  backgroundColor: Colors.white,
                  child: CircleAvatar(
                    radius: radius * .9,
                    backgroundColor: Colors.white,
                    // backgroundImage: AssetImage(imgUrl),
                    child: Image.asset(
                      imgUrl,
                      fit: BoxFit.contain,
                    ),
                  ),
                ),
          Text(cartName, style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }
}
