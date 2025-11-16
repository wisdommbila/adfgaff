import 'package:api/api.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/screens/home/widget/error_widget.dart';
import 'package:repository/profile/profile.dart';
import 'package:shimmer/shimmer.dart';

class TagFriendsPage extends StatefulWidget {
  final List<ProfileInfo> initialSelectedFriends;

  const TagFriendsPage({super.key, required this.initialSelectedFriends});

  @override
  _TagFriendsPageState createState() => _TagFriendsPageState();
}

class _TagFriendsPageState extends State<TagFriendsPage> {
  late List<ProfileInfo> selectedFriends;
  // List<User> allFriends = [];
  late TextEditingController searchController;
  List<ProfileInfo> filteredFriends = [];
  bool isLoading = false;
  bool onError = false;
  String message = '';
  @override
  void initState() {
    super.initState();
    selectedFriends = List.from(widget.initialSelectedFriends);
    searchController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Tag Friends",
          style: TextStyle(color: Colors.black),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(
          color: Colors.black,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            TextField(
              controller: searchController,
              onSubmitted: (query) async {
                setState(() {
                  isLoading = true;
                });
                final profileBloc = BlocProvider.of<ProfileBloc>(context);
                final token = await TokenManager().getToken();
                profileBloc.add(
                  SearchUser(
                    token: token!,
                    info: {
                      'search': query,
                    },
                  ),
                );
              },
              decoration: InputDecoration(
                hintText: "Type a name",
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(100.0),
                ),
              ),
            ),

            // Display selected friends as chips
            Wrap(
              spacing: 8.0,
              runSpacing: 4.0,
              children: selectedFriends.map((friend) {
                return InputChip(
                  label: Text(
                    friend.username ?? '',
                    style: theme.textTheme.bodyMedium,
                  ),
                  onDeleted: () {
                    setState(() {
                      selectedFriends.remove(friend);
                    });
                  },
                );
              }).toList(),
            ),
            Expanded(
              child: BlocListener<ProfileBloc, ProfileState>(
                listener: (context, state) {
                  if (state is ProfilesRetrievedState) {
                    //print(state.users.data);
                    setState(() {
                      isLoading = false;
                      filteredFriends = state.users.data;
                    });
                  } else if (state is ProfileErrorState) {
                    setState(() {
                      isLoading = false;
                      onError = true;
                      message = state.message;
                    });
                  }
                },
                child: isLoading
                    ? const UsersLoading()
                    : onError
                        ? CustomErrorWidget(title: message)
                        : ListView.builder(
                            itemCount: filteredFriends.length,
                            itemBuilder: (context, index) {
                              final friend = filteredFriends[index];
                              return CheckboxListTile(
                                title: Text(
                                  friend.username ?? '',
                                  style: theme.textTheme.bodyMedium,
                                ),
                                value: selectedFriends.contains(friend),
                                onChanged: (bool? value) {
                                  setState(() {
                                    if (value != null) {
                                      if (value) {
                                        selectedFriends.add(friend);
                                      } else {
                                        selectedFriends.remove(friend);
                                      }
                                    }
                                  });
                                },
                              );
                            },
                          ),
              ),
            ),
            SizedBox(
              height: 50.v,
              width: MediaQuery.of(context).size.width,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.pop(context, selectedFriends);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xff4e0ca2),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text(
                  'Save',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 20,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class UsersLoading extends StatelessWidget {
  const UsersLoading({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      children: [
        SizedBox(
          height: 10,
        ),
        UsersShimmer(),
        SizedBox(
          height: 10,
        ),
        UsersShimmer(),
      ],
    );
  }
}

class UsersShimmer extends StatelessWidget {
  const UsersShimmer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: appTheme.gray300,
      highlightColor: appTheme.whiteA700,
      child: Container(
        height: 50.v,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: appTheme.whiteA700,
        ),
      ),
    );
  }
}
