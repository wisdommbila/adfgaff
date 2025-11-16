import 'package:api/api.dart';
import 'package:equatable/equatable.dart';

abstract class MediaState extends Equatable {}

class MediaInitial extends MediaState {
  @override
  List<Object?> get props => [];
}

class MediaLoading extends MediaState {
  @override
  List<Object?> get props => [];
}

class MediaLoadingImages extends MediaState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class MediaLoadingFiles extends MediaState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class MediaLoadingVideos extends MediaState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class MediaLoadingVoiceNotes extends MediaState {
  @override
  // TODO: implement props
  List<Object?> get props => throw UnimplementedError();
}

class UserFilesLoadedState extends MediaState {
  final UserProfileMediaListResponse files;

  UserFilesLoadedState(this.files);

  @override
  List<Object?> get props => [files];
}

class UserFileLoadedState extends MediaState {
  final UserProfileMediaResponse file;

  UserFileLoadedState(this.file);

  @override
  List<Object?> get props => [file];
}

class UserFileDeletedState extends MediaState {
  @override
  List<Object?> get props => [];
}

class UserImagesLoadedState extends MediaState {
  final UserProfileMediaListResponse images;

  UserImagesLoadedState(this.images);

  @override
  List<Object?> get props => [images];
}

class UserImageLoadedState extends MediaState {
  final UserProfileMediaResponse image;

  UserImageLoadedState(this.image);

  @override
  List<Object?> get props => [image];
}

class UserImageDeletedState extends MediaState {
  @override
  List<Object?> get props => [];
}

class UserVideosLoadedState extends MediaState {
  final UserProfileMediaListResponse videos;

  UserVideosLoadedState(this.videos);

  @override
  List<Object?> get props => [videos];
}

class UserVideoLoadedState extends MediaState {
  final UserProfileMediaResponse video;

  UserVideoLoadedState(this.video);

  @override
  List<Object?> get props => [video];
}

class UserVideoDeletedState extends MediaState {
  @override
  List<Object?> get props => [];
}

class UserVoiceNotesLoadedState extends MediaState {
  final UserProfileMediaListResponse voiceNotes;

  UserVoiceNotesLoadedState(this.voiceNotes);

  @override
  List<Object?> get props => [voiceNotes];
}

class UserVoiceNoteLoadedState extends MediaState {
  final UserProfileMediaResponse voiceNote;

  UserVoiceNoteLoadedState(this.voiceNote);

  @override
  List<Object?> get props => [voiceNote];
}

class UserVoiceNoteDeletedState extends MediaState {
  @override
  List<Object?> get props => [];
}

class UserMediaCreatedState extends MediaState {
  final UserProfileMediaResponse media;

  UserMediaCreatedState(this.media);

  @override
  List<Object?> get props => [media];
}

class UserMediaDeletedState extends MediaState {
  @override
  List<Object?> get props => [];
}

class MediaFailure extends MediaState {
  final String message;
  final bool status;
  MediaFailure({required this.message, required this.status});

  @override
  List<Object?> get props => [message, status];
}
