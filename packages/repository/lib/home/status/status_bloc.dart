import 'dart:developer';

import 'package:api/api.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/home/status/status_events.dart';
import 'package:repository/home/status/status_states.dart';

class StatusBloc extends Bloc<StatusEvents, StatusStates> {
  final StatusApi statusApi;
  StatusBloc({required this.statusApi}) : super(StatusInitial()) {
    // on<GetUsersStatus>((event, emit) async {
    //   emit(StatusLoading());
    //   try {
    //     final status = await statusApi.getUsersStatus(event.token);
    //     print("Block status: $status");
    //     emit(StatusFetched(status: status));
    //   } catch (e) {
    //     addError(e);
    //     log("GetUsersStatus Error: $e");
    //     if (e is CustomException) {
    //       emit(StatusFailure(message: e.message, status: e.status));
    //     } else {
    //       emit(StatusFailure(
    //           message: 'An unexpected error occurred', status: false));
    //     }
    //   }
    // });

    on<FetchStatuses>((event, emit) async {
      emit(StatusLoading());
      try {
        final response = await statusApi.fetchStatuses(event.token);

        // response.data is already List<Status>
        final statuses = response.data
            .map((s) => s.copyWith(fileType: detectFileType(s.file)))
            .toList();

        final userStories = statusApi.groupStatusesByUser(statuses);

        emit(StatusFetched(userStories: userStories, response: response));
      } catch (e, st) {
        log('FetchStatuses Bloc Error: $e', stackTrace: st);
        emit(StatusFailure(message: e.toString(), status: false));
      }
    });

    on<CreateStatus>((event, emit) async {
      emit(StatusLoading());
      try {
        final status = await statusApi.createStatus(event.token, event.data);
        emit(StatusRequestCompleted(status: status));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(StatusFailure(message: e.message, status: e.status));
        } else {
          emit(StatusFailure(
              message: 'An unexpected error occurred', status: false));
        }
      }
    });
    on<DeleteStatus>((event, emit) async {
      emit(StatusLoading());
      try {
        final status =
            await statusApi.deleteStatus(event.token, event.statusId);
        emit(StatusRequestCompleted(status: status));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(StatusFailure(message: e.message, status: e.status));
        } else {
          emit(StatusFailure(
              message: 'An unexpected error occurred', status: false));
        }
      }
    });
  }

  FileTypeX detectFileType(String? url) {
    if (url == null) return FileTypeX.unknown;
    final lower = url.toLowerCase();

    if (lower.endsWith('.jpg') ||
        lower.endsWith('.jpeg') ||
        lower.endsWith('.png') ||
        lower.endsWith('.gif')) {
      return FileTypeX.image;
    }
    if (lower.endsWith('.mp4') ||
        lower.endsWith('.mov') ||
        lower.endsWith('.avi') ||
        lower.endsWith('.mkv')) {
      return FileTypeX.video;
    }
    return FileTypeX.unknown;
  }
}
