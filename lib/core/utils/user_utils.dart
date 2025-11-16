import 'dart:convert';

import 'package:api/models/user/authenticated_user.dart';
import 'package:api/models/user/profile_info.dart';

import '../../screens/auth/token_manager.dart';

Future<ProfileInfo> getLoggedInUserInfo() async {
  final encodedUser = await TokenManager().getUserInfo();
  final decodedUser = jsonDecode(encodedUser ?? '');
  final AuthenticatedUser user = AuthenticatedUser.fromJson(decodedUser);
  return ProfileInfo(
    email: user.user.email,
    id: user.user.id,
    firstName: '',
    isVerified: user.user.isVerified,
    lastName: '',
    phoneNumber: user.user.phoneNumber,
    username: user.user.username,
  );
}
