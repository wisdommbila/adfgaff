import 'package:api/api.dart';
import 'package:bloc/bloc.dart';

import 'connect_events.dart';
import 'connect_state.dart';

class ConnectBloc extends Bloc<ConnectEvent, ConnectState> {
  final ConnectApi connectApi;

  ConnectBloc(this.connectApi) : super(ConnectInitial()) {
    on<FetchNearbyBusinesses>((event, emit) async {
      emit(FetchingNearbyBusinesses());
      try {
        final businesses = await connectApi.getNearbyBusinesses(event.token);
        emit(NearbyBusinessesFetched(businesses));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ConnectError(e.message));
        }
      }
    });

    on<FetchNearbyBusinessRead>((event, emit) async {
      try {
        final business = await connectApi.getNearbyBusinessRead(
            event.businessId, event.token);
        emit(NearbyBusinessReadFetched(business));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ConnectError(e.message));
        }
      }
    });

    on<FetchNearbyUsers>((event, emit) async {
      emit(FetchingNearbyUsers());
      try {
        final users = await connectApi.getNearbyUsers(event.token);
        emit(NearbyUsersFetched(users));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          print("FetchNearbyUsers Bloc error: ${e.message}");
          emit(ConnectError(e.message));
        }
      }
    });

    on<FetchNearbyUserRead>((event, emit) async {
      try {
        final user =
            await connectApi.getNearbyUserRead(event.userId, event.token);
        emit(NearbyUserReadFetched(user));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ConnectError(e.message));
        }
      }
    });
  }
}
