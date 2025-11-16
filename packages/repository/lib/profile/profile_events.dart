import 'package:dio/dio.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';

abstract class ProfileEvent extends Equatable {
  const ProfileEvent();

  @override
  List<Object?> get props => [];
}

class GetUserProfile extends ProfileEvent {
  final String token;
  const GetUserProfile({required this.token});

  @override
  List<Object?> get props => [token];
}

class GetProfileForUser extends ProfileEvent {
  final String token;
  final String profileId;
  const GetProfileForUser({required this.token, required this.profileId});

  @override
  List<Object?> get props => [token, profileId];
}

class GetSticking extends ProfileEvent {
  final String token;
  final String userId;
  const GetSticking({required this.token, required this.userId});

  @override
  List<Object?> get props => [token, userId];
}

class GetStickers extends ProfileEvent {
  final String token;
  final String userId;
  const GetStickers({required this.token, required this.userId});

  @override
  List<Object?> get props => [token, userId];
}

class CreateUserProfile extends ProfileEvent {
  final String token;
  final dynamic info;
  const CreateUserProfile({required this.token, required this.info});

  @override
  List<Object?> get props => [info, token];
}

class UpdateUserProfile extends ProfileEvent {
  final String token;
  final dynamic info;
  const UpdateUserProfile({required this.token, required this.info});

  @override
  List<Object?> get props => [info, token];
}

class SearchUser extends ProfileEvent {
  final String token;
  final Map<String, dynamic> info;
  const SearchUser({
    required this.token,
    required this.info,
  });

  @override
  List<Object?> get props => [info, token];
}

class VerifyProfile extends ProfileEvent {
  final String token;
  final FormData data;
  const VerifyProfile({
    required this.token,
    required this.data,
  });

  @override
  List<Object?> get props => [data, token];
}

class StickUserProfile extends ProfileEvent {
  final String token;
  final int profileId;
  const StickUserProfile({required this.token, required this.profileId});

  @override
  List<Object?> get props => [token, profileId];
}

class UnstickUserProfile extends ProfileEvent {
  final String token;
  final int profileId;
  const UnstickUserProfile({required this.token, required this.profileId});

  @override
  List<Object?> get props => [token, profileId];
}

class AddToFavoritesProfile extends ProfileEvent {
  final String token;
  final int profileId;
  const AddToFavoritesProfile({required this.token, required this.profileId});

  @override
  List<Object?> get props => [token, profileId];
}

class RemoveFromFavoritesProfile extends ProfileEvent {
  final String token;
  final int profileId;
  const RemoveFromFavoritesProfile(
      {required this.token, required this.profileId});

  @override
  List<Object?> get props => [token, profileId];
}

class GenerateReferralCode extends ProfileEvent {
  final String token;
  const GenerateReferralCode({required this.token});

  @override
  List<Object?> get props => [token];
}

class GetReferralCode extends ProfileEvent {
  final String token;
  const GetReferralCode({required this.token});

  @override
  List<Object?> get props => [token];
}
