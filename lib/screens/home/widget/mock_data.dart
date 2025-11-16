import 'dart:async';
import 'dart:math';

import 'package:flutter/material.dart';
import 'package:twogeda/core/app_export.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:cached_network_image/cached_network_image.dart';

import '../../../constants/app_constants.dart';

// Mock Data Models
class AudioTrack {
  final String id;
  final String title;
  final String artist;
  final String coverUrl;
  final String audioUrl;
  final Duration duration;
  final int plays;

  AudioTrack({
    required this.id,
    required this.title,
    required this.artist,
    required this.coverUrl,
    required this.audioUrl,
    required this.duration,
    required this.plays,
  });
}

class VideoContent {
  final String id;
  final String title;
  final String thumbnailUrl;
  final String videoUrl;
  final Duration duration;
  final int views;
  final String category;

  VideoContent({
    required this.id,
    required this.title,
    required this.thumbnailUrl,
    required this.videoUrl,
    required this.duration,
    required this.views,
    required this.category,
  });
}

class UserRecommendation {
  final String id;
  final String firstName;
  final String lastName;
  final String username;
  final String profilePicture;
  final String location;
  final bool isVerified;
  final int mutualFriends;

  UserRecommendation({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.username,
    required this.profilePicture,
    required this.location,
    required this.isVerified,
    required this.mutualFriends,
  });
}

class LiveEvent {
  final String id;
  final String title;
  final String description;
  final String bannerUrl;
  final DateTime eventDate;
  final String location;
  final String ticketUrl;

  LiveEvent({
    required this.id,
    required this.title,
    required this.description,
    required this.bannerUrl,
    required this.eventDate,
    required this.location,
    required this.ticketUrl,
  });
}

class TrendingMovie {
  final String id;
  final String title;
  final String genre;
  final String year;
  final String posterUrl;
  final double rating;

  TrendingMovie({
    required this.id,
    required this.title,
    required this.genre,
    required this.year,
    required this.posterUrl,
    required this.rating,
  });
}

class PollData {
  final String id;
  final String question;
  final List<PollOption> options;
  final int totalVotes;
  final String timeRemaining;
  final String createdBy;

  PollData({
    required this.id,
    required this.question,
    required this.options,
    required this.totalVotes,
    required this.timeRemaining,
    required this.createdBy,
  });
}

class PollOption {
  final String id;
  final String text;
  final int votes;
  final double percentage;

  PollOption({
    required this.id,
    required this.text,
    required this.votes,
    required this.percentage,
  });
}

class Business {
  final String id;
  final String name;
  final String logo;
  final String category;

  Business({
    required this.id,
    required this.name,
    required this.logo,
    required this.category,
  });
}

// Mock Data
class MockFeedData {
  static List<AudioTrack> getAudioTracks() {
    return [
      AudioTrack(
        id: '1',
        title: 'When we fall asleep',
        artist: 'Billie Eilish',
        coverUrl: ImageConstant.lifestyleAvatar,
        audioUrl: '',
        duration: const Duration(minutes: 3, seconds: 45),
        plays: 1240000,
      ),
      AudioTrack(
        id: '2',
        title: 'Time to party',
        artist: 'Kristiani',
        coverUrl: ImageConstant.lifestyleAvatar,
        audioUrl: '',
        duration: const Duration(minutes: 4, seconds: 12),
        plays: 890000,
      ),
      AudioTrack(
        id: '3',
        title: 'I told myself',
        artist: 'Burna Boy',
        coverUrl: ImageConstant.lifestyleAvatar,
        audioUrl: '',
        duration: const Duration(minutes: 3, seconds: 28),
        plays: 2100000,
      ),
    ];
  }

  static List<VideoContent> getVideoContent() {
    return [
      VideoContent(
        id: '1',
        title: 'Top Flight maverick (2023)',
        thumbnailUrl: ImageConstant.lifestyleAvatar,
        videoUrl: '',
        duration: const Duration(hours: 2, minutes: 15),
        views: 1500000,
        category: 'Action',
      ),
      VideoContent(
        id: '2',
        title: 'Drive in Theatre',
        thumbnailUrl: ImageConstant.lifestyleAvatar,
        videoUrl: '',
        duration: const Duration(hours: 1, minutes: 45),
        views: 850000,
        category: 'Drama',
      ),
    ];
  }

  static List<UserRecommendation> getPeopleYouMayKnow() {
    return [
      UserRecommendation(
        id: '1',
        firstName: 'Salem',
        lastName: 'Lawal',
        username: 'salem_lawal',
        profilePicture: ImageConstant.lifestyleAvatar,
        location: 'Lagos, Nigeria',
        isVerified: false,
        mutualFriends: 12,
      ),
      UserRecommendation(
        id: '2',
        firstName: 'Makinde',
        lastName: 'Isaiah',
        username: 'makinde_isaiah',
        profilePicture: ImageConstant.lifestyleAvatar,
        location: 'Abuja, Nigeria',
        isVerified: true,
        mutualFriends: 8,
      ),
      UserRecommendation(
        id: '3',
        firstName: 'Kayode',
        lastName: 'Wills',
        username: 'kayode_wills',
        profilePicture: ImageConstant.lifestyleAvatar,
        location: 'Ibadan, Nigeria',
        isVerified: false,
        mutualFriends: 5,
      ),
    ];
  }

  static List<LiveEvent> getLiveEvents() {
    return [
      LiveEvent(
        id: '1',
        title: 'Meta app unveil',
        description: 'Join us for the biggest tech event of the year',
        bannerUrl: ImageConstant.lifestyleAvatar,
        eventDate: DateTime.now().add(const Duration(days: 15)),
        location: 'Eko Hotel, Lagos',
        ticketUrl: '',
      ),
    ];
  }

  static List<TrendingMovie> getTrendingMovies() {
    return [
      TrendingMovie(
        id: '1',
        title: 'Drive in Theatre',
        genre: 'Action',
        year: '2022',
        posterUrl: ImageConstant.lifestyleAvatar,
        rating: 8.5,
      ),
      TrendingMovie(
        id: '2',
        title: 'Top Flight',
        genre: 'Action',
        year: '2023',
        posterUrl: ImageConstant.lifestyleAvatar,
        rating: 9.1,
      ),
    ];
  }

  static PollData getSamplePoll() {
    return PollData(
      id: '1',
      question: 'What is your preferred programming language',
      options: [
        PollOption(id: '1', text: 'Python', votes: 375, percentage: 75.0),
        PollOption(id: '2', text: 'JavaScript', votes: 125, percentage: 25.0),
      ],
      totalVotes: 500,
      timeRemaining: '2 days remaining',
      createdBy: 'Kayode Wills',
    );
  }

  static List<Business> getBusinesses() {
    return [
      Business(
          id: '1', name: 'Happy Burger', logo: 'H', category: 'Restaurant'),
      Business(id: '2', name: 'Happy Foods', logo: 'H', category: 'Grocery'),
      Business(id: '3', name: 'Happy Store', logo: 'H', category: 'Shopping'),
      Business(id: '4', name: 'Happy Cafe', logo: 'H', category: 'Coffee'),
      Business(id: '5', name: 'Happy Mart', logo: 'H', category: 'Retail'),
    ];
  }
}

// Audio Stream Widget - Responsive Version
class AudioStreamCard extends StatelessWidget {
  final List<AudioTrack> tracks;

  const AudioStreamCard({super.key, required this.tracks});

  @override
  Widget build(BuildContext context) {
    // Get screen width for responsive sizing
    final screenWidth = MediaQuery.of(context).size.width;
    final cardWidth = (screenWidth - 48) / 2.2; // Responsive card width

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 16.0),
      // Increased horizontal margin
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Icon(Icons.music_note, color: theme.primaryColor, size: 24),
                const SizedBox(width: 8),
                Expanded(
                  // Prevent overflow
                  child: Text(
                    'Trending Music',
                    style: theme.textTheme.titleLarge!.copyWith(
                      fontWeight: FontWeight.bold,
                      color: appTheme.black900,
                    ),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            height: 200,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.only(left: 16, right: 8),
              // Adjusted padding
              itemCount: tracks.length,
              itemBuilder: (context, index) {
                final track = tracks[index];
                final isLast = index == tracks.length - 1;

                return Container(
                  width: cardWidth, // Responsive width
                  margin: EdgeInsets.only(
                    right: isLast
                        ? 16
                        : 12, // Less margin between items, proper end margin
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(12),
                        child: CustomImageView(
                          imagePath: track.coverUrl,
                          height: 120,
                          width: cardWidth, // Match container width
                          fit: BoxFit.cover,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        track.title,
                        style: theme.textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          color: appTheme.black900,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      Text(
                        track.artist,
                        style: theme.textTheme.bodyMedium!.copyWith(
                          color: appTheme.blueGray500,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}

class MovieCardsWidget extends StatelessWidget {
  const MovieCardsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 265,
      margin: EdgeInsets.symmetric(vertical: 20),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5, // Sample data
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: MovieCard(
              title: "Top Gun: Maverick",
              year: "(2022)",
              imageUrl:
                  "https://m.media-amazon.com/images/M/MV5BZWYzOGEwNTgtNWU3NS00ZTQ0LWJkODUtMmVhMjIwMjA1ZmQwXkEyXkFqcGdeQXVyMjkwOTAyMDU@._V1_SX300.jpg",
              // Top Gun Maverick poster
              isLiked: index % 2 == 0, // Alternate liked status
            ),
          );
        },
      ),
    );
  }
}

class MovieCard extends StatefulWidget {
  final String title;
  final String year;
  final String imageUrl;
  final bool isLiked;

  const MovieCard({
    super.key,
    required this.title,
    required this.year,
    required this.imageUrl,
    this.isLiked = false,
  });

  @override
  State<MovieCard> createState() => _MovieCardState();
}

class _MovieCardState extends State<MovieCard> {
  late bool isLiked;

  @override
  void initState() {
    super.initState();
    isLiked = widget.isLiked;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 191,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 181,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(16),
              image: DecorationImage(
                image: NetworkImage(widget.imageUrl),
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.3),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Stack(
              children: [
                // Play button overlay in center
                Center(
                  child: GestureDetector(
                    onTap: () {
                      // Handle play action
                      print('Playing ${widget.title}');
                    },
                    child: Container(
                      width: 65,
                      height: 65,
                      decoration: BoxDecoration(
                        color: const Color(0xFF4F0DA3).withAlpha(80),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.play_arrow,
                        color: Colors.white,
                        size: 35,
                      ),
                    ),
                  ),
                ),

                // Heart/Like button in bottom left
                Positioned(
                  bottom: 16,
                  left: 16,
                  child: GestureDetector(
                    onTap: () {
                      setState(() {
                        isLiked = !isLiked;
                      });
                    },
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B46C1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        isLiked ? Icons.favorite : Icons.favorite_border,
                        color: Colors.white,
                        size: 20,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Movie details section
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  widget.year,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// List of sample movies with real movie poster images
class MovieListWidget extends StatelessWidget {
  const MovieListWidget({super.key});

  final List<Map<String, dynamic>> movies = const [
    {
      'title': 'Top Gun: Maverick',
      'year': '(2022)',
      'imageUrl':
          'https://m.media-amazon.com/images/M/MV5BZWYzOGEwNTgtNWU3NS00ZTQ0LWJkODUtMmVhMjIwMjA1ZmQwXkEyXkFqcGdeQXVyMjkwOTAyMDU@._V1_SX300.jpg',
      'isLiked': true,
    },
    {
      'title': 'Spider-Man: No Way Home',
      'year': '(2021)',
      'imageUrl':
          'https://m.media-amazon.com/images/M/MV5BZWMyYzFjYTYtNTRjYi00OGExLWE2YzgtOGRmYjAxZTU3NzBiXkEyXkFqcGdeQXVyMzQ0MzA0NTM@._V1_SX300.jpg',
      'isLiked': false,
    },
    {
      'title': 'The Batman',
      'year': '(2022)',
      'imageUrl':
          'https://m.media-amazon.com/images/M/MV5BMDdmMTBiNTYtMDIzNi00NGVlLWIzMDYtZTk3MTQ3NGQxZGEwXkEyXkFqcGdeQXVyMzMwOTU5MDk@._V1_SX300.jpg',
      'isLiked': true,
    },
    {
      'title': 'Avatar: The Way of Water',
      'year': '(2022)',
      'imageUrl':
          'https://m.media-amazon.com/images/M/MV5BYjhiNjBlODctY2ZiOC00YjVlLWFlNzAtNTVhNzM1YjI1NzMxXkEyXkFqcGdeQXVyMjQxNTE1MDA@._V1_SX300.jpg',
      'isLiked': false,
    },
    {
      'title': 'Black Panther',
      'year': '(2018)',
      'imageUrl':
          'https://m.media-amazon.com/images/M/MV5BMTg1MTY2MjYzNV5BMl5BanBnXkFtZTgwMTc4NTMwNDI@._V1_SX300.jpg',
      'isLiked': true,
    },
    {
      'title': 'Dune',
      'year': '(2021)',
      'imageUrl':
          'https://m.media-amazon.com/images/M/MV5BN2FjNmEyNWMtYzM0ZS00NjIyLTg5YzYtYThlMGVjNzE1OGViXkEyXkFqcGdeQXVyMTkxNjUyNQ@@._V1_SX300.jpg',
      'isLiked': false,
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 350,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: movies.length,
        itemBuilder: (context, index) {
          final movie = movies[index];
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: MovieCard(
              title: movie['title'],
              year: movie['year'],
              imageUrl: movie['imageUrl'],
              isLiked: movie['isLiked'],
            ),
          );
        },
      ),
    );
  }
}

// Example usage in a screen
class MoviesScreen extends StatelessWidget {
  const MoviesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Movies'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: const SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Trending Now',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            MovieListWidget(),
            SizedBox(height: 24),
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                'Action Movies',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            MovieCardsWidget(),
            SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// People You May Know Widget
class PeopleYouMayKnowCard extends StatelessWidget {
  final List<UserRecommendation> users;

  const PeopleYouMayKnowCard({super.key, required this.users});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'People you may know',
                  style: theme.textTheme.titleLarge!.copyWith(
                    fontWeight: FontWeight.bold,
                    color: appTheme.black900,
                  ),
                ),
                GestureDetector(
                  onTap: () {},
                  child: Text(
                    'View more',
                    style: theme.textTheme.bodyMedium!.copyWith(
                      color: theme.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Column(
              children: users.map((user) {
                return Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Row(
                    children: [
                      Stack(
                        children: [
                          CustomImageView(
                            imagePath: user.profilePicture,
                            height: 50,
                            width: 50,
                            radius: BorderRadius.circular(25),
                            fit: BoxFit.cover,
                          ),
                          if (user.isVerified)
                            Positioned(
                              right: 0,
                              bottom: 0,
                              child: Container(
                                padding: const EdgeInsets.all(2),
                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.verified,
                                  color: theme.primaryColor,
                                  size: 16,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              '${user.firstName} ${user.lastName}',
                              style: theme.textTheme.titleMedium!.copyWith(
                                fontWeight: FontWeight.w600,
                                color: appTheme.black900,
                              ),
                            ),
                            Text(
                              user.location,
                              style: theme.textTheme.bodySmall!.copyWith(
                                color: appTheme.blueGray500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 5),
                        decoration: BoxDecoration(
                          color: theme.primaryColor,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(
                          'Stick',
                          style: theme.textTheme.bodyMedium!.copyWith(
                            color: Colors.white,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}

class EventCardsWidget extends StatelessWidget {
  const EventCardsWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 260,
      margin: EdgeInsets.symmetric(vertical: 10),
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: 5, // Sample data
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.only(right: 16),
            child: EventCard(
              title: "Meta app unveil",
              date: "Thur, 17 Aug, 2023",
              location: "Eko Hotel ....",
              isLive: index == 0, // First card shows as live
            ),
          );
        },
      ),
    );
  }
}

class EventCard extends StatelessWidget {
  final String title;
  final String date;
  final String location;
  final bool isLive;

  const EventCard({
    super.key,
    required this.title,
    required this.date,
    required this.location,
    this.isLive = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 220,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Image section with overlay elements
          Container(
            height: 113,
            decoration: BoxDecoration(
              borderRadius:
                  const BorderRadius.vertical(top: Radius.circular(16)),
              image: DecorationImage(
                image: NetworkImage(
                    'https://images.unsplash.com/photo-1540575467063-178a50c2df87?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D&auto=format&fit=crop&w=2070&q=80'),
                // Conference presentation image
                fit: BoxFit.cover,
                colorFilter: ColorFilter.mode(
                  Colors.black.withOpacity(0.2),
                  BlendMode.darken,
                ),
              ),
            ),
            child: Stack(
              children: [
                // Live event badge
                if (isLive)
                  Positioned(
                    top: 16,
                    left: 16,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B46C1),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: const Text(
                        'Live event',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ),

                // Arrow up indicator
                if (isLive)
                  Positioned(
                    top: 60,
                    left: 16,
                    child: Container(
                      width: 40,
                      height: 40,
                      decoration: BoxDecoration(
                        color: const Color(0xFF6B46C1),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Icon(
                        Icons.keyboard_arrow_up,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                  ),

                // 2GEDA logo (top right)
                Positioned(
                  top: 16,
                  right: 16,
                  child: SizedBox(
                      height: 28, width: 28, child: Image.asset(whiteIcon)),
                ),

                // The main image already shows the conference scene with presentation screen and audience
                // No need for additional mockups since we're using a real conference photo
              ],
            ),
          ),

          // Content section
          Padding(
            padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$date - $location',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey.shade600,
                  ),
                ),
                const SizedBox(height: 10),
                // Get ticket button
                Container(
                  width: double.infinity,
                  height: 40,
                  decoration: BoxDecoration(
                    color: const Color(0xFF6B46C1),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: const Center(
                    child: Text(
                      'Get ticket',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// Example usage in a screen
class EventsScreen extends StatelessWidget {
  const EventsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey.shade50,
      appBar: AppBar(
        title: const Text('Events'),
        backgroundColor: Colors.white,
        elevation: 0,
        foregroundColor: Colors.black,
      ),
      body: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'Upcoming Events',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          EventCardsWidget(),
        ],
      ),
    );
  }
}

// Poll Widget
class PollCard extends StatefulWidget {
  final PollData poll;

  const PollCard({super.key, required this.poll});

  @override
  State<PollCard> createState() => _PollCardState();
}

class _PollCardState extends State<PollCard> {
  String? selectedOptionId;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CustomImageView(
                  imagePath: ImageConstant.lifestyleAvatar,
                  height: 40,
                  width: 40,
                  radius: BorderRadius.circular(20),
                  fit: BoxFit.cover,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.poll.createdBy,
                        style: theme.textTheme.titleMedium!.copyWith(
                          fontWeight: FontWeight.w600,
                          color: appTheme.black900,
                        ),
                      ),
                      Text(
                        'Today at 12:09PM',
                        style: theme.textTheme.bodySmall!.copyWith(
                          color: appTheme.blueGray500,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Text(
              widget.poll.question,
              style: theme.textTheme.titleMedium!.copyWith(
                fontWeight: FontWeight.w600,
                color: appTheme.black900,
              ),
            ),
            const SizedBox(height: 16),
            Column(
              children: widget.poll.options.map((option) {
                final isSelected = selectedOptionId == option.id;
                return GestureDetector(
                  onTap: () {
                    setState(() {
                      selectedOptionId = option.id;
                    });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(bottom: 8),
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: isSelected
                          ? theme.primaryColor.withOpacity(0.1)
                          : appTheme.gray100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? theme.primaryColor
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Row(
                      children: [
                        Container(
                          width: 20,
                          height: 20,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: isSelected
                                ? theme.primaryColor
                                : Colors.transparent,
                            border: Border.all(
                              color: isSelected
                                  ? theme.primaryColor
                                  : appTheme.gray100,
                              width: 2,
                            ),
                          ),
                          child: isSelected
                              ? const Icon(Icons.check,
                                  color: Colors.white, size: 12)
                              : null,
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            option.text,
                            style: theme.textTheme.bodyMedium!.copyWith(
                              color: appTheme.black900,
                              fontWeight: isSelected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ),
                        Text(
                          '${option.percentage.toInt()}%',
                          style: theme.textTheme.bodyMedium!.copyWith(
                            color: theme.primaryColor,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              }).toList(),
            ),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(Icons.timer_outlined,
                        size: 16, color: appTheme.blueGray500),
                    const SizedBox(width: 4),
                    Text(
                      widget.poll.timeRemaining,
                      style: theme.textTheme.bodySmall!.copyWith(
                        color: appTheme.blueGray500,
                      ),
                    ),
                  ],
                ),
                Text(
                  '${widget.poll.totalVotes} votes',
                  style: theme.textTheme.bodySmall!.copyWith(
                    color: appTheme.blueGray500,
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

// Business Recommendations Widget
class BusinessRecommendationsCard extends StatelessWidget {
  final List<Business> businesses;

  const BusinessRecommendationsCard({super.key, required this.businesses});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8.0, horizontal: 4.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Businesses around you',
              style: theme.textTheme.titleLarge!.copyWith(
                fontWeight: FontWeight.bold,
                color: appTheme.black900,
              ),
            ),
            const SizedBox(height: 16),
            SizedBox(
              height: 80,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: businesses.length,
                itemBuilder: (context, index) {
                  final business = businesses[index];
                  return Container(
                    width: 70,
                    margin: const EdgeInsets.only(right: 12),
                    child: Column(
                      children: [
                        Container(
                          width: 50,
                          height: 50,
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Center(
                            child: Text(
                              business.logo,
                              style: theme.textTheme.titleLarge!.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          business.name,
                          style: theme.textTheme.bodySmall!.copyWith(
                            color: appTheme.black900,
                            fontWeight: FontWeight.w500,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class MusicCardsWidget extends StatefulWidget {
  const MusicCardsWidget({Key? key}) : super(key: key);

  @override
  State<MusicCardsWidget> createState() => _MusicCardsWidgetState();
}

class _MusicCardsWidgetState extends State<MusicCardsWidget> {
  int currentlyPlayingIndex = -1;

  // Remove AudioPlayer for now - will be added when dependencies are installed
  late AudioPlayer audioPlayer;

  @override
  void initState() {
    super.initState();
    audioPlayer = AudioPlayer();
  }

  @override
  void dispose() {
    audioPlayer.dispose();
    super.dispose();
  }

  final List<MusicTrack> tracks = [
    MusicTrack(
      title: "Blinding Lights",
      artist: "The Weeknd",
      coverImage:
          "https://i1.sndcdn.com/artworks-YdKoR1GRM6VF-0-t1080x1080.jpg",
      audioUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-1.mp3",
      coverColor: Color(0xFF8B0000),
    ),
    MusicTrack(
      title: "Watermelon Sugar",
      artist: "Harry Styles",
      coverImage:
          "https://www.billboard.com/wp-content/uploads/2020/05/harry-styles-Watermelon-Sugar-2020-billboard-1548-1589813569.jpg?w=1024",
      audioUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-2.mp3",
      coverColor: Color(0xFFFF6B9D),
    ),
    MusicTrack(
      title: "Levitating",
      artist: "Dua Lipa",
      coverImage:
          "https://p16-va-tiktok.ibyteimg.com/obj/musically-maliva-obj/09eaeefeabdef3a44be7ffde6e4b1292",
      audioUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-3.mp3",
      coverColor: Color(0xFF9B59B6),
    ),
    MusicTrack(
      title: "Good 4 U",
      artist: "Olivia Rodrigo",
      coverImage:
          "https://i.scdn.co/image/ab67616d0000b273a91c10fe9472d9bd89802e5a",
      audioUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-4.mp3",
      coverColor: Color(0xFFE74C3C),
    ),
    MusicTrack(
      title: "As It Was",
      artist: "Harry Styles",
      coverImage:
          "https://i.scdn.co/image/ab67616d0000b273aa9c0d1ba59e6f0a91eba82d",
      audioUrl: "https://www.soundhelix.com/examples/mp3/SoundHelix-Song-5.mp3",
      coverColor: Color(0xFF3498DB),
    ),
  ];

  void _togglePlayback(int index) async {
    setState(() {
      if (currentlyPlayingIndex == index) {
        currentlyPlayingIndex = -1; // Stop playing
        audioPlayer.stop();
        print("Stopped playing: ${tracks[index].title}");
      } else {
        currentlyPlayingIndex = index; // Start playing
        audioPlayer.stop(); // Stop any currently playing track
        audioPlayer.play(UrlSource(tracks[index].audioUrl));
        print("Now playing: ${tracks[index].title} by ${tracks[index].artist}");
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 220,
      padding: EdgeInsets.only(top: 20),
      alignment: Alignment.center,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: 16),
        itemCount: tracks.length,
        itemBuilder: (context, index) {
          return Padding(
            padding: EdgeInsets.only(right: 16),
            child: MusicCard(
              track: tracks[index],
              isPlaying: currentlyPlayingIndex == index,
              onTap: () => _togglePlayback(index),
            ),
          );
        },
      ),
    );
  }
}

class MusicTrack {
  final String title;
  final String artist;
  final String coverImage;
  final String audioUrl;
  final Color coverColor;

  MusicTrack({
    required this.title,
    required this.artist,
    required this.coverImage,
    required this.audioUrl,
    required this.coverColor,
  });
}

class MusicCard extends StatelessWidget {
  final MusicTrack track;
  final bool isPlaying;
  final VoidCallback onTap;

  const MusicCard({
    Key? key,
    required this.track,
    required this.isPlaying,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Album cover with spectrum analyzer
            Container(
              width: 160,
              height: 130,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: track.coverColor,
              ),
              child: Stack(
                children: [
                  // Album cover image
                  ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Image.network(
                      track.coverImage,
                      width: 200,
                      height: 200,
                      fit: BoxFit.cover,
                      loadingBuilder: (context, child, loadingProgress) {
                        if (loadingProgress == null) return child;
                        return Container(
                          color: track.coverColor,
                          child: Center(
                            child: CircularProgressIndicator(
                              color: Colors.white.withOpacity(0.5),
                            ),
                          ),
                        );
                      },
                      errorBuilder: (context, error, stackTrace) => Container(
                        color: track.coverColor,
                        child: Icon(
                          Icons.music_note,
                          color: Colors.white.withOpacity(0.5),
                          size: 20,
                        ),
                      ),
                    ),
                  ),

                  // Dark overlay for better spectrum visibility
                  // Container(
                  //   decoration: BoxDecoration(
                  //     borderRadius: BorderRadius.circular(12),
                  //     gradient: LinearGradient(
                  //       begin: Alignment.topCenter,
                  //       end: Alignment.bottomCenter,
                  //       colors: [
                  //         Colors.black.withOpacity(0.2),
                  //         Colors.transparent,
                  //         Colors.black.withOpacity(0.4),
                  //       ],
                  //     ),
                  //   ),
                  // ),

                  // Spectrum analyzer overlay
                  Positioned(
                    top: 50,
                    left: 40,
                    right: 40,
                    bottom: 50,
                    child: SpectrumAnalyzer(
                      isPlaying: isPlaying,
                      color: Colors.white.withOpacity(0.9),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 12),
            // Track title
            Text(
              track.title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w400,
                color: Colors.black,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            SizedBox(height: 4),
            // Artist name
            Text(
              track.artist,
              style: TextStyle(
                fontSize: 14,
                color: Color(0xff403F3F),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSpectrumBackground() {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Colors.transparent,
            Colors.black.withOpacity(0.3),
          ],
        ),
      ),
    );
  }
}

class SpectrumAnalyzer extends StatefulWidget {
  final bool isPlaying;
  final Color color;

  const SpectrumAnalyzer({
    Key? key,
    required this.isPlaying,
    required this.color,
  }) : super(key: key);

  @override
  State<SpectrumAnalyzer> createState() => _SpectrumAnalyzerState();
}

class _SpectrumAnalyzerState extends State<SpectrumAnalyzer>
    with TickerProviderStateMixin {
  late AnimationController _controller;
  Timer? _timer;
  List<double> barHeights = [];
  final int numberOfBars = 30;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );

    // Initialize bar heights
    barHeights = List.generate(12, (index) => 0.2);

    _startAnimation();
  }

  void _startAnimation() {
    if (widget.isPlaying) {
      _timer = Timer.periodic(Duration(milliseconds: 150), (timer) {
        if (mounted && widget.isPlaying) {
          setState(() {
            for (int i = 0; i < 12; i++) {
              barHeights[i] = 0.2 + Random().nextDouble() * 0.8;
            }
          });
        }
      });
    } else {
      _timer?.cancel();
      setState(() {
        barHeights = List.generate(12, (index) => 0.2);
      });
    }
  }

  @override
  void didUpdateWidget(SpectrumAnalyzer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.isPlaying != widget.isPlaying) {
      _timer?.cancel();
      _startAnimation();
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 50,
      width: 100,
      padding: EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: widget.isPlaying
            ? Colors.transparent
            : Colors.black.withOpacity(0.4),
        borderRadius: BorderRadius.circular(4),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: List.generate(12, (index) {
          return AnimatedContainer(
            duration: Duration(milliseconds: 150),
            width: 2,
            height: 50 * barHeights[index],
            decoration: BoxDecoration(
              color: widget.color,
              borderRadius: BorderRadius.circular(1.5),
            ),
          );
        }),
      ),
    );
  }
}

// Usage example in your main widget
class MusicPlayerScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(height: 40),
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16),
          child: Text(
            "Your Music",
            style: TextStyle(
              color: Colors.white,
              fontSize: 28,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        SizedBox(height: 20),
        MusicCardsWidget(),
      ],
    );
  }
}
