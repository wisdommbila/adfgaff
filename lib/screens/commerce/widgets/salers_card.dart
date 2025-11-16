import 'package:flutter/material.dart';

class SalersCard extends StatelessWidget {
  const SalersCard({super.key});
  

  @override
  Widget build(BuildContext context) {
    return const Row(children: [
      CircleAvatar(
        backgroundImage:
            AssetImage("assets/images/img_unsplash_sq5p00l7lxc.png"),
      ),
      SizedBox(
        width: 10,
      ),
      Column(
        children: [
          Text("Faith Awokunle"),
          Text(
            "send message",
            style: TextStyle(color: Colors.purple),
          ),
        ],
      ),
      SizedBox(
        width: 10,
      ),
      // TODO: as image
      Icon(Icons.multitrack_audio_rounded),
    ]);
  }
}
