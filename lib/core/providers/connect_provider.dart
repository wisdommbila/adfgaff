import 'package:api/models/connect/connect_user.dart';
import 'package:flutter/material.dart';

class ConnectProvider extends ChangeNotifier {
  Map<String, Map<String, bool>> connectUsers = {};
  List<ConnectUser> users = [];
  List<ConnectUser> usersBackup = [];

  void storeAllUsers(List<ConnectUser> users) {
    this.users.clear();
    usersBackup.clear();
    for (var user in users) {
      connectUsers[user.user.email] = {
        'sticking': user.user.profile.alreadyStick,
        'coverImageFailed': false,
      };
      this.users.add(user);
      usersBackup.add(user);
    }
    notifyListeners();
  }

  void searchUser(String term) {
    final searchedUsers = usersBackup.where((user) {
      return user.user.email.contains(term.toLowerCase()) ||
          user.user.firstName!.toLowerCase().contains(term.toLowerCase()) ||
          user.user.lastName!.toLowerCase().contains(term.toLowerCase()) ||
          user.user.username.toLowerCase().contains(term.toLowerCase()) ||
          user.addresses[0].country
              .toLowerCase()
              .contains(term.toLowerCase()) ||
          user.addresses[0].city.toLowerCase().contains(term.toLowerCase()) ||
          user.addresses[0].state.toLowerCase().contains(term.toLowerCase()) ||
          user.addresses[0].streetAddress
              .toLowerCase()
              .contains(term.toLowerCase());
    }).toList();
    users = searchedUsers.toList();
    notifyListeners();
  }

  void filterUsers(String gender, RangeValues ageRange, String location,
      bool verifiedAccount) {
    final filteredUsers = users.where((user) {
      // bool agePassed = false;
      // bool genderPassed = false;
      // String? dOB = user.dateOfBirth;
      // String? gender = user.gender;
      // if (dOB != null) {
      //   int age = DateTime.now().year - DateTime.parse(dOB).year;
      //   agePassed = ageRange.start >= age && age <= ageRange.end;
      // }
      // if (gender != null) {
      //   genderPassed = user.gender == gender;
      // }
      if (verifiedAccount) {
        return
            // agePassed &&
            // genderPassed &&
            // user.user.isVerified &&
            (user.addresses[0].country
                    .toLowerCase()
                    .contains(location.toLowerCase()) ||
                user.addresses[0].city
                    .toLowerCase()
                    .contains(location.toLowerCase()) ||
                user.addresses[0].state
                    .toLowerCase()
                    .contains(location.toLowerCase()) ||
                user.addresses[0].streetAddress
                    .toLowerCase()
                    .contains(location.toLowerCase()));
      } else {
        // agePassed &&
        // genderPassed &&
        return (user.addresses[0].country.contains(location) ||
            user.addresses[0].city.contains(location) ||
            user.addresses[0].state.contains(location) ||
            user.addresses[0].streetAddress.contains(location));
      }
    }).toList();
    users = filteredUsers.toList();
    notifyListeners();
  }

  void updateUserStick(String email) {
    connectUsers[email]?['sticking'] = true;
    notifyListeners();
  }

  void updateFailedCoverImage(String email) {
    connectUsers[email]?['coverImageFailed'] = true;
    notifyListeners();
  }

  void toggleFavorite(String email) {}
}
