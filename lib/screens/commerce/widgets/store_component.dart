import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../provider/commerce_provider.dart';

class StoreComponent extends StatefulWidget {
  const StoreComponent(
      {super.key,
      required this.name,
      required this.description,
      required this.imgurl,
      required this.id});
  final String description;
  final String name;
  final int id;
  final String imgurl;

  @override
  State<StoreComponent> createState() => _StoreComponentState();
}

class _StoreComponentState extends State<StoreComponent> {
  void _showAlertDialog(BuildContext context, String title, String content) {
    showDialog(
      context: context,
      builder: (BuildContext context) {
        return AlertDialog(
          title: Text(title),
          content: Text(content),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: <Widget>[
            TextButton(
              child: Text(
                'Cancel',
                style: TextStyle(
                    color: Colors.red.shade300, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                Navigator.of(context).pop();
              },
            ),
            TextButton(
              child: Text(
                title,
                style: TextStyle(
                    color: Colors.grey.shade700, fontWeight: FontWeight.bold),
              ),
              onPressed: () {
                // Add your delete or edit logic here
                Navigator.of(context).pop();
                Provider.of<CommerceProvider>(context, listen: false)
                    .deleteStores(widget.id);
              },
            ),
          ],
        );
      },
    );
  }

  void _onSelectedMenuOption(BuildContext context, String option) {
    print(option);
    switch (option) {
      case 'delete':
        _showAlertDialog(context, 'Delete Store',
            'Are you sure you want to delete this store?');
// Perform delete action
        break;
      case 'edit':
// Perform edit action
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.grey,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                CircleAvatar(
                  radius: 40,
                  backgroundColor: Colors.grey,
                  child: CircleAvatar(
                    radius: 35,
                    backgroundColor: Colors.white,
                    backgroundImage: CachedNetworkImageProvider(widget.imgurl),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(left: 8.0),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [Text(widget.name), Text(widget.description)],
                  ),
                )
              ],
            ),
            Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // IconButton(
                //     onPressed: () {}, icon: const Icon(Icons.more_horiz)),
                PopupMenuButton<String>(
                  icon: const Icon(Icons.more_horiz),
                  onSelected: (String result) {
                    _onSelectedMenuOption(context, result);
                  },
                  itemBuilder: (BuildContext context) =>
                      <PopupMenuEntry<String>>[
                    PopupMenuItem<String>(
                      value: 'delete',
                      child: TextButton.icon(
                        onPressed: null,
                        label: Text(
                          'Delete Store',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                        icon: Icon(Icons.delete, color: Colors.grey.shade700),
                      ),
                    ),
                    PopupMenuItem<String>(
                      value: 'edit',
                      child: TextButton.icon(
                        onPressed: null,
                        label: Text(
                          'Edit Store',
                          style: TextStyle(color: Colors.grey.shade700),
                        ),
                        icon: Icon(
                          Icons.edit,
                          color: Colors.grey.shade700,
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(
                  height: 10,
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
