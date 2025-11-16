import 'package:api/api.dart';
import 'package:bloc/bloc.dart';

import 'song_events.dart';
import 'song_states.dart';

class SongsBloc extends Bloc<SongEvent, SongState> {
  final ProfileCalls profileCalls;

  SongsBloc({required this.profileCalls}) : super(SongInitial()) {
    on<GetDownloadedSongsEvent>((event, emit) async {
      emit(SongLoading());
      try {
        final songs = await profileCalls.getDownloadedSongs(event.token);
        emit(DownloadedSongsLoadedState(songs));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(SongFailure(message: e.message, status: e.status));
        } else {
          emit(SongFailure(message: e.toString(), status: false));
        }
      }
    });

    on<GetRecentlyPlayedSongsEvent>((event, emit) async {
      emit(SongLoading());
      try {
        final songs = await profileCalls.getRecentlyPlayedSongs(event.token);
        emit(RecentlyPlayedSongsLoadedState(songs));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(SongFailure(message: e.message, status: e.status));
        } else {
          emit(SongFailure(message: e.toString(), status: false));
        }
      }
    });
  }
}
