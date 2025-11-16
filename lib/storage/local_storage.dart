import 'dart:developer';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class LocalStorage {
  final FlutterSecureStorage _flutterSecureStorage =
      const FlutterSecureStorage();

  // STORE TOKEN
  storePin(String token) async {
    try {
      await _flutterSecureStorage.write(key: "token", value: token);
      log("Saved token");
    } catch (e) {
      log(e.toString());
      log("Could not save token");
    }
  }

  // FETCH TOKEN
  Future<String> fetchToken() async {
    String token = await _flutterSecureStorage.read(key: "token") ?? "";
    log("Fetched token successful");

    return token;
  }
}
