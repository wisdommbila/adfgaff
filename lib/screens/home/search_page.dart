import 'package:api/models/home/post/post_model.dart';
import 'package:api/models/home/post/user_model.dart';
import 'package:api/models/search/job_model.dart';
import 'package:api/models/search/business_model.dart';
import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:repository/search/bloc/search_bloc.dart';
import 'package:repository/search/bloc/search_event.dart';
import 'package:repository/search/bloc/search_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:twogeda/constants/app_constants.dart';
import 'package:twogeda/screens/auth/token_manager.dart';
import 'package:twogeda/utils/mytext.dart';

import 'widget/post_card.dart';

class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final TextEditingController _searchController = TextEditingController();
  late SearchBloc _searchBloc;
  String? authToken;

  final List<String> _filters = ['all', 'users', 'posts', 'jobs', 'businesses'];
  String _activeFilter = 'all';

  @override
  void initState() {
    super.initState();
    getUserToken();
    _searchBloc = context.read<SearchBloc>();
  }

  void _onSearchChanged(String query) {
    if (!mounted || query.isEmpty) return;
    if (authToken == null) {
      getUserToken();
      return;
    }
    final type = _activeFilter == 'all' ? null : _activeFilter;
    _searchBloc.add(SearchQueryChanged(authToken!, query, type: type));
  }

  void getUserToken() async {
    final token = await TokenManager().getToken();
    SchedulerBinding.instance.addPostFrameCallback((timeStamp) {
      if (!mounted) return;
      setState(() {
        authToken = token!;
      });
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Widget _buildSearchResults(
    List<PostModel> posts,
    List<UserModel> users,
    // List<Job> jobs,
    // List<Business> businesses,
  ) {
    return ListView(
      padding: const EdgeInsets.all(12),
      children: [
        if (users.isNotEmpty) ...[
          const Text('Users',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ...users.map((u) => userContainer(context, u)),
        ],
        if (posts.isNotEmpty) ...[
          const SizedBox(height: 16),
          const Text('Posts',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          ...posts.map((p) => PostCard(
                post: p,
                time: p.createdAt,
              )),
        ],
        // if (jobs.isNotEmpty) ...[
        //   const SizedBox(height: 16),
        //   const Text('Jobs',
        //       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        //   ...jobs.map((j) => ListTile(title: Text(j.company))),
        // ],
        // if (businesses.isNotEmpty) ...[
        //   const SizedBox(height: 16),
        //   const Text('Businesses',
        //       style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        //   ...businesses.map((b) => ListTile(title: Text(b.name))),
        // ],
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    var list = [
      SizedBox(height: 8),
      _buildFilterChips(),
      SizedBox(height: 8),
      _buildSearchTextField(),
      SizedBox(height: 8),
      Expanded(child: _buildResults()),
    ];
    var children = list;
    return Scaffold(
      appBar: AppBar(title: const Text('Search')),
      body: Column(
        children: children,
      ),
    );
  }

  Widget _buildFilterChips() {
    return SizedBox(
      height: 40,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isSelected = _activeFilter == filter;

          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 6),
            child: ChoiceChip(
              label: Text(
                filter.toUpperCase(),
                style: TextStyle(
                  color: isSelected ? Colors.white : Colors.black,
                ),
              ),
              selected: isSelected,
              selectedColor: mypurple,
              backgroundColor: Colors.grey[200],
              checkmarkColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(23),
              ),
              onSelected: (selected) {
                setState(() => _activeFilter = filter);
                _onSearchChanged(_searchController.text);
              },
            ),
          );
        },
      ),
    );
  }

  Widget _buildSearchTextField() {
    return Padding(
      padding: const EdgeInsets.all(12),
      child: TextField(
        controller: _searchController,
        onChanged: _onSearchChanged,
        decoration: InputDecoration(
          hintText: 'Search for users, posts, jobs...',
          prefixIcon: const Icon(Icons.search),
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
    );
  }

  Widget _buildResults() {
    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        if (state is SearchInitial) {
          return const Center(child: Text('Start typing to search...'));
        } else if (state is SearchLoading) {
          return const Center(child: CircularProgressIndicator());
        } else if (state is SearchLoaded) {
          return _buildSearchResults(
            state.result.posts,
            state.result.users,
            // state.result.jobs,
            // state.result.businesses,
          );
        } else if (state is SearchError) {
          return Center(child: Text(state.message));
        } else {
          return const Center(child: Text('Unknown state'));
        }
      },
    );
  }

  Widget userContainer(BuildContext context, UserModel user) {
    final size = MediaQuery.of(context).size;
    return SizedBox(
      width: size.width,
      height: 90,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              CircleAvatar(
                backgroundImage: user.avatar.isNotEmpty
                    ? NetworkImage(user.avatar)
                    : AssetImage(banner3) as ImageProvider,
                maxRadius: 30,
              ),
              Padding(
                padding: const EdgeInsets.all(10.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    myText("${user.firstName} ${user.lastName}", Colors.black,
                        15, FontWeight.w600, TextAlign.start),
                    myText(user.username, Colors.black, 14, FontWeight.w300,
                        TextAlign.start),
                    myText('Lagos, Nigeria', Colors.black, 15, FontWeight.w200,
                        TextAlign.start),
                  ],
                ),
              )
            ],
          ),
          Container(
            width: 90,
            height: 35,
            padding:
                const EdgeInsets.only(top: 3, left: 5, right: 5, bottom: 3),
            decoration: BoxDecoration(
                color: mypurple, borderRadius: BorderRadius.circular(23)),
            child: Center(
              child: myText(
                  'Stick', Colors.white, 15, FontWeight.w600, TextAlign.start),
            ),
          ),
        ],
      ),
    );
  }
}
