import 'package:bloc/bloc.dart';
import 'package:api/api.dart';
import 'package:repository/home/notifications/notification_events.dart';

import './notification_states.dart';

class NotificationBloc extends Bloc<NotificationEvents, NotificationStates> {
  final NotificationCalls notificationCalls;
  NotificationBloc({required this.notificationCalls})
      : super(NotificationInitialState()) {
    on<GetNotifications>((event, emit) async {
      try {
        final notifications = await notificationCalls.getAllPolls(event.token);
        emit(NotificationLoadedState(notifications: notifications));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(NotificationFailure(message: e.message, status: e.status));
        }
      }
    });
  }
}
