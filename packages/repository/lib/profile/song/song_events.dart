import 'package:equatable/equatable.dart';

abstract class SongEvent extends Equatable {}

class GetDownloadedSongsEvent extends SongEvent {
  final String token;

  GetDownloadedSongsEvent(this.token);

  @override
  List<Object?> get props => [token];
}

class GetRecentlyPlayedSongsEvent extends SongEvent {
  final String token;

  GetRecentlyPlayedSongsEvent(this.token);

  @override
  List<Object?> get props => [token];
}
