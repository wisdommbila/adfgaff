import 'package:equatable/equatable.dart';

abstract class MediaEvent extends Equatable {}

class GetUserFilesEvent extends MediaEvent {
  final String token;

  GetUserFilesEvent(this.token);

  @override
  List<Object?> get props => [token];
}

class ReadUserFileEvent extends MediaEvent {
  final String token;
  final int fileId;

  ReadUserFileEvent(this.token, this.fileId);

  @override
  List<Object?> get props => [token, fileId];
}

class DeleteUserFileEvent extends MediaEvent {
  final String token;
  final int fileId;

  DeleteUserFileEvent(this.token, this.fileId);

  @override
  List<Object?> get props => [token, fileId];
}

class GetUserImagesEvent extends MediaEvent {
  final String token;

  GetUserImagesEvent(this.token);

  @override
  List<Object?> get props => [token];
}

class ReadUserImageEvent extends MediaEvent {
  final String token;
  final int imageId;

  ReadUserImageEvent(this.token, this.imageId);

  @override
  List<Object?> get props => [token, imageId];
}

class DeleteUserImageEvent extends MediaEvent {
  final String token;
  final int imageId;

  DeleteUserImageEvent(this.token, this.imageId);

  @override
  List<Object?> get props => [token, imageId];
}

class GetUserVideosEvent extends MediaEvent {
  final String token;

  GetUserVideosEvent(this.token);

  @override
  List<Object?> get props => [token];
}

class ReadUserVideoEvent extends MediaEvent {
  final String token;
  final int videoId;

  ReadUserVideoEvent(this.token, this.videoId);

  @override
  List<Object?> get props => [token, videoId];
}

class DeleteUserVideoEvent extends MediaEvent {
  final String token;
  final int videoId;

  DeleteUserVideoEvent(this.token, this.videoId);

  @override
  List<Object?> get props => [token, videoId];
}

class GetUserVoiceNotesEvent extends MediaEvent {
  final String token;

  GetUserVoiceNotesEvent(this.token);

  @override
  List<Object?> get props => [token];
}

class ReadUserVoiceNoteEvent extends MediaEvent {
  final String token;
  final int voiceNoteId;

  ReadUserVoiceNoteEvent(this.token, this.voiceNoteId);

  @override
  List<Object?> get props => [token, voiceNoteId];
}

class DeleteUserVoiceNoteEvent extends MediaEvent {
  final String token;
  final int voiceNoteId;

  DeleteUserVoiceNoteEvent(this.token, this.voiceNoteId);

  @override
  List<Object?> get props => [token, voiceNoteId];
}

class CreateUserMediaEvent extends MediaEvent {
  final String token;
  final Map<String, dynamic> data;

  CreateUserMediaEvent(this.token, this.data);

  @override
  List<Object?> get props => [token, data];
}

class DeleteUserMediaEvent extends MediaEvent {
  final String token;
  final int mediaId;

  DeleteUserMediaEvent(this.token, this.mediaId);

  @override
  List<Object?> get props => [token, mediaId];
}
