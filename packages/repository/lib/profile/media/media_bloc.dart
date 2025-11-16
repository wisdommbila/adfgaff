import 'package:api/api.dart';
import 'package:bloc/bloc.dart';

import 'media_events.dart';
import 'media_states.dart';

class MediaBloc extends Bloc<MediaEvent, MediaState> {
  final ProfileCalls profileCalls;

  MediaBloc({required this.profileCalls}) : super(MediaInitial()) {
    on<GetUserFilesEvent>((event, emit) async {
      emit(MediaLoadingFiles());
      try {
        final files = await profileCalls.getUserFiles(event.token);
        emit(UserFilesLoadedState(files));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<ReadUserFileEvent>((event, emit) async {
      emit(MediaLoading());
      try {
        final file = await profileCalls.readUserFile(event.token, event.fileId);
        emit(UserFileLoadedState(file));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<DeleteUserFileEvent>((event, emit) async {
      emit(MediaLoadingFiles());
      try {
        await profileCalls.deleteUserFile(event.token, event.fileId);
        emit(UserFileDeletedState());
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<GetUserImagesEvent>((event, emit) async {
      emit(MediaLoadingImages());
      try {
        final images = await profileCalls.getUserImages(event.token);
        emit(UserImagesLoadedState(images));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<ReadUserImageEvent>((event, emit) async {
      emit(MediaLoadingImages());
      try {
        final image = await profileCalls.readUserImage(event.token, event.imageId);
        emit(UserImageLoadedState(image));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<DeleteUserImageEvent>((event, emit) async {
      emit(MediaLoadingImages());
      try {
        await profileCalls.deleteUserImage(event.token, event.imageId);
        emit(UserImageDeletedState());
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<GetUserVideosEvent>((event, emit) async {
      emit(MediaLoadingVideos());
      try {
        final videos = await profileCalls.getUserVideos(event.token);
        emit(UserVideosLoadedState(videos));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<ReadUserVideoEvent>((event, emit) async {
      emit(MediaLoadingVideos());
      try {
        final video = await profileCalls.readUserVideo(event.token, event.videoId);
        emit(UserVideoLoadedState(video));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<DeleteUserVideoEvent>((event, emit) async {
      emit(MediaLoadingVideos());
      try {
        await profileCalls.deleteUserVideo(event.token, event.videoId);
        emit(UserVideoDeletedState());
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<GetUserVoiceNotesEvent>((event, emit) async {
      emit(MediaLoadingVoiceNotes());
      try {
        final voiceNotes = await profileCalls.getUserVoiceNotes(event.token);
        emit(UserVoiceNotesLoadedState(voiceNotes));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<ReadUserVoiceNoteEvent>((event, emit) async {
      emit(MediaLoadingVoiceNotes());
      try {
        final voiceNote = await profileCalls.readUserVoiceNote(event.token, event.voiceNoteId);
        emit(UserVoiceNoteLoadedState(voiceNote));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<DeleteUserVoiceNoteEvent>((event, emit) async {
      emit(MediaLoadingVoiceNotes());
      try {
        await profileCalls.deleteUserVoiceNote(event.token, event.voiceNoteId);
        emit(UserVoiceNoteDeletedState());
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<CreateUserMediaEvent>((event, emit) async {
      emit(MediaLoading());
      try {
        final media =
        await profileCalls.createUserMedia(event.token, event.data);
        emit(UserMediaCreatedState(media));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });

    on<DeleteUserMediaEvent>((event, emit) async {
      emit(MediaLoading());
      try {
        await profileCalls.deleteUserMedia(event.token, event.mediaId);
        emit(UserMediaDeletedState());
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(MediaFailure(message: e.message, status: e.status));
        } else {
          emit(MediaFailure(message: e.toString(), status: false));
        }
      }
    });
  }
}
