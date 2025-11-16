import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

abstract class SongState extends Equatable {}

class SongInitial extends SongState {
  @override
  List<Object?> get props => [];
}

class SongLoading extends SongState {
  @override
  List<Object?> get props => [];
}

class DownloadedSongsLoadedState extends SongState {
  final SongListResponse songs;

  DownloadedSongsLoadedState(this.songs);

  @override
  List<Object?> get props => [songs];
}

class RecentlyPlayedSongsLoadedState extends SongState {
  final SongListResponse songs;

  RecentlyPlayedSongsLoadedState(this.songs);

  @override
  List<Object?> get props => [songs];
}

class SongFailure extends SongState {
  final String message;
  final bool status;

  SongFailure({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}
