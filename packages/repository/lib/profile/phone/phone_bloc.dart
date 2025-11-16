import 'package:api/api.dart';
import 'package:bloc/bloc.dart';

import 'phone_events.dart';
import 'phone_states.dart';

class PhoneBloc extends Bloc<PhoneEvent, PhoneState> {
  final ProfileCalls profileCalls;

  PhoneBloc({required this.profileCalls}) : super(PhoneInitial()) {
    on<GetUserPhonesEvent>((event, emit) async {
      emit(PhoneLoading());
      try {
        final phones = await profileCalls.getUserPhones(event.token);
        emit(UserPhonesLoadedState(phones));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PhoneFailure(message: e.message, status: e.status));
        } else {
          emit(PhoneFailure(message: e.toString(), status: false));
        }
      }
    });

    on<AddUserPhoneEvent>((event, emit) async {
      emit(PhoneLoading());
      try {
        final phone =
        await profileCalls.addUserPhone(event.token, event.data);
        emit(UserPhoneAddedState(phone));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PhoneFailure(message: e.message, status: e.status));
        } else {
          emit(PhoneFailure(message: e.toString(), status: false));
        }
      }
    });

    on<ReadUserPhoneEvent>((event, emit) async {
      emit(PhoneLoading());
      try {
        final phone =
        await profileCalls.readUserPhone(event.token, event.phoneId);
        emit(UserPhoneLoadedState(phone));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PhoneFailure(message: e.message, status: e.status));
        } else {
          emit(PhoneFailure(message: e.toString(), status: false));
        }
      }
    });

    on<UpdateUserPhoneEvent>((event, emit) async {
      emit(PhoneLoading());
      try {
        final phone = await profileCalls.updateUserPhone(
            event.token, event.phoneId, event.data);
        emit(UserPhoneUpdatedState(phone));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PhoneFailure(message: e.message, status: e.status));
        } else {
          emit(PhoneFailure(message: e.toString(), status: false));
        }
      }
    });

    on<DeleteUserPhoneEvent>((event, emit) async {
      emit(PhoneLoading());
      try {
        await profileCalls.deleteUserPhone(event.token, event.phoneId);
        emit(UserPhoneDeletedState());
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(PhoneFailure(message: e.message, status: e.status));
        } else {
          emit(PhoneFailure(message: e.toString(), status: false));
        }
      }
    });
  }
}
