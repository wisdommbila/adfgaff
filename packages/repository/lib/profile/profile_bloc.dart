import 'dart:developer';

import 'package:api/api.dart';
import 'package:api/models/user/referral_model.dart';
import 'package:api/models/user/users.dart';
import 'package:bloc/bloc.dart';
import 'package:repository/profile/profile.dart';

class ProfileBloc extends Bloc<ProfileEvent, ProfileState> {
  final ProfileCalls profileCalls;

  ProfileBloc({required this.profileCalls}) : super(LoadingProfileState()) {
    on<GetUserProfile>((event, emit) async {
      emit(LoadingProfileState());
      try {
        final UserProfile user = await profileCalls.getUserProfile(event.token);

        // Fetch referral here
        Referral? referral;
        try {
          referral = await profileCalls.getReferral(event.token);
          // This should return a Referral model, not just code
        } catch (e) {
          referral = null; // no referral yet
        }

        emit(ProfileRetrievedState(user: user, referral: referral));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ProfileErrorState(message: e.message));
        }
      }
    });

    on<GetProfileForUser>((event, emit) async {
      emit(LoadingProfileState());
      try {
        final UserProfile user =
            await profileCalls.getProfileForUser(event.token, event.profileId);
        emit(ProfileRetrievedState(user: user));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ProfileErrorState(message: e.message));
        }
      }
    });
    on<VerifyProfile>((event, emit) async {
      emit(LoadingProfileState());
      try {
        final VerificationResponse response =
            await profileCalls.verifyProfile(event.token, event.data);
        emit(ProfileVerifiedState(response: response));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ProfileErrorState(message: e.message));
        }
      }
    });

    on<CreateUserProfile>((event, emit) async {
      emit(LoadingProfileState());
      try {
        final UserProfile user =
        await profileCalls.createUserProfile(event.token, event.info);
        emit(ProfileUpdatedState(user: user));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ProfileErrorState(message: e.message));
        } else {
          rethrow;
        }
      }
    });

    on<UpdateUserProfile>((event, emit) async {
      emit(LoadingProfileState());
      try {
        final UserProfile user =
            await profileCalls.updateUserProfile(event.token, event.info);
        emit(ProfileUpdatedState(user: user));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ProfileErrorState(message: e.message));
        } else {
          rethrow;
        }
      }
    });
    on<SearchUser>(
      (event, emit) async {
        emit(LoadingProfileState());
        try {
          final Users users =
              await profileCalls.searchUsers(event.token, event.info);
          emit(ProfilesRetrievedState(users: users));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(ProfileErrorState(message: e.message));
          }
        }
      },
    );
    on<GetSticking>(
      (event, emit) async {
        emit(LoadingProfileState());
        try {
          final Users users =
              await profileCalls.getSticking(event.token, event.userId);
          emit(ProfilesRetrievedState(users: users));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(ProfileErrorState(message: e.message));
          }
        }
      },
    );
    on<GetStickers>(
      (event, emit) async {
        emit(LoadingProfileState());
        try {
          final Users users =
              await profileCalls.getStickers(event.token, event.userId);
          emit(ProfilesRetrievedState(users: users));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(ProfileErrorState(message: e.message));
          }
        }
      },
    );
    on<StickUserProfile>(
      (event, emit) async {
        emit(LoadingProfileState());
        try {
          await profileCalls.stickProfile(event.token, event.profileId);
          emit(const ProfileRequestCompletedState(
              status: true, message: 'User stuck'));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(ProfileErrorState(message: e.message));
          }
        }
      },
    );
    on<AddToFavoritesProfile>(
      (event, emit) async {
        emit(LoadingProfileState());
        try {
          await profileCalls.addToFavorites(event.token, event.profileId);
          emit(const ProfileRequestCompletedState(
              status: true, message: 'Profile added to favorites'));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(ProfileErrorState(message: e.message));
          }
        }
      },
    );
    on<RemoveFromFavoritesProfile>(
      (event, emit) async {
        emit(LoadingProfileState());
        try {
          await profileCalls.removeFromFavorites(event.token, event.profileId);
          emit(const ProfileRequestCompletedState(
              status: true, message: 'Profile removed from favorites'));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            emit(ProfileErrorState(message: e.message));
          }
        }
      },
    );
    on<GenerateReferralCode>((event, emit) async {
      try {
        await profileCalls.generateReferralCode(event.token);

        // Re-fetch full profile with referral
        final UserProfile user = await profileCalls.getUserProfile(event.token);
        final Referral? referral = await profileCalls.getReferral(event.token);

        emit(ProfileRetrievedState(user: user, referral: referral));
      } catch (e) {
        addError(e);
        if (e is CustomException) {
          emit(ProfileErrorState(message: e.message));
        }
      }
    });

    on<GetReferralCode>(
      (event, emit) async {
        emit(LoadingProfileState());
        try {
          final Referral? referral =
              await profileCalls.getReferral(event.token);
          emit(ReferralCodeGeneratedState(referralCode: referral!));
        } catch (e) {
          addError(e);
          if (e is CustomException) {
            log("GetReferralCode Error: ${e.message}");
            emit(ProfileErrorState(message: e.message));
          }
        }
      },
    );
  }
}
