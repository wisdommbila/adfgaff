// location_service.dart
import 'dart:async';
import 'dart:developer';
import 'package:geolocator/geolocator.dart';
import 'package:dio/dio.dart';

class LocationService {
  Timer? _locationTimer;
  static const String baseUrl = 'https://i.2geda.net/api';
  final Dio _dio = Dio();

  Future<bool> checkLocationPermissions() async {
    bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
    if (!serviceEnabled) {
      log('Location services are disabled');
      return false;
    }

    LocationPermission permission = await Geolocator.checkPermission();
    if (permission == LocationPermission.denied) {
      permission = await Geolocator.requestPermission();
      if (permission == LocationPermission.denied) {
        log('Location permissions are denied');
        return false;
      }
    }

    if (permission == LocationPermission.deniedForever) {
      log('Location permissions are permanently denied');
      return false;
    }

    return true;
  }

  Future<Position?> getCurrentLocation() async {
    try {
      final hasPermission = await checkLocationPermissions();
      if (!hasPermission) return null;

      Position position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 10),
      );

      log('Location obtained: ${position.latitude}, ${position.longitude}');
      return position;
    } catch (e) {
      log('Error getting location: $e');
      return null;
    }
  }

  Future<bool> updateLocationOnServer(String token, double latitude, double longitude) async {
    try {
      final formData = FormData.fromMap({
        'latitude': latitude.toString(),
        'longitude': longitude.toString(),
      });

      final response = await _dio.patch(
        '$baseUrl/account/profiles/location/',
        data: formData,
        options: Options(
          headers: {
            'Authorization': 'Bearer $token',
            'accept': 'application/json',
            'Content-Type': 'multipart/form-data',
          },
        ),
      );

      if (response.statusCode == 200) {
        log('Location updated successfully: ${response.data}');
        return true;
      } else {
        log('Failed to update location: ${response.statusCode}');
        return false;
      }
    } catch (e) {
      log('Error updating location on server: $e');
      return false;
    }
  }

  void startLocationTracking({
    required String token,
    Duration interval = const Duration(minutes: 5),
    Function(Position)? onLocationUpdate,
    Function(String)? onError,
  }) {
    stopLocationTracking();

    _locationTimer = Timer.periodic(interval, (timer) async {
      try {
        final position = await getCurrentLocation();
        if (position != null) {
          onLocationUpdate?.call(position);
          await updateLocationOnServer(token, position.latitude, position.longitude);
        } else {
          onError?.call('Failed to get location');
        }
      } catch (e) {
        onError?.call('Location tracking error: $e');
      }
    });

    log('Location tracking started with interval: ${interval.inMinutes} minutes');
  }

  void stopLocationTracking() {
    _locationTimer?.cancel();
    _locationTimer = null;
    log('Location tracking stopped');
  }

  bool get isTracking => _locationTimer != null && _locationTimer!.isActive;

  void dispose() {
    stopLocationTracking();
  }
}