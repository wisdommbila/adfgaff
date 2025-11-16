import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:twogeda/core/providers/user_profile_provider.dart';
import '../../widgets/active_friends/active_friends_list_tile.dart';

class ActiveFriendsList extends StatefulWidget {
  const ActiveFriendsList({super.key});

  @override
  State<ActiveFriendsList> createState() => _ActiveFriendsListState();
}

class _ActiveFriendsListState extends State<ActiveFriendsList> {
  @override
  Widget build(BuildContext context) {
    return Consumer<UserProvider>(
      builder: (context, userProvider, child) {
        if (userProvider.user == null) {
          return const Center(child: CircularProgressIndicator());
        }
        final stickings = userProvider.user!.stickings;
        return Container(
          width: double.maxFinite,
          decoration: BoxDecoration(
            color: Colors.white,
            border: Border.all(color: const Color.fromARGB(255, 219, 219, 219)),
            borderRadius: BorderRadius.circular(25),
          ),
          padding: const EdgeInsets.all(10),
          child: stickings!.isEmpty
              ? const Center(child: Text("No active friends"))
              : SingleChildScrollView(
                  child: Column(
                    children: stickings.map((sticking) {
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: ActiveFriendsListTile(profileInfo: sticking),
                      );
                    }).toList(),
                  ),
                ),
        );
      },
    );
  }
}
