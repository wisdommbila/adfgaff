import 'package:api/api.dart';
//import 'package:api/models/home/post/user_model.dart';
import 'package:flutter/foundation.dart';
import 'package:twogeda/screens/auth/token_manager.dart';

class UserProvider extends ChangeNotifier {
  User? user;
  String? referralCode;
  List<int> stickers = [];
  List<int> sticking = [];
  final TokenManager tokenManager = TokenManager();

  void updateUser(User user, String referralCode) {
    this.user = user;
    this.referralCode = referralCode;
    notifyListeners();
  }

  void stickAndUnstickUser(int id) {
    if (stickers.contains(id)) {
      stickers.remove(id);
    } else {
      stickers.add(id);
    }
    notifyListeners();
  }

  void stickingAndUnstickingUser(int id) {
    if (stickers.contains(id)) {
      sticking.remove(id);
    } else {
      sticking.add(id);
    }
    notifyListeners();
  }

  void addAllStickers(List<ProfileInfo> stickers) {
    this.stickers = stickers.map((e) => e.id).toList();
    notifyListeners();
  }
}
