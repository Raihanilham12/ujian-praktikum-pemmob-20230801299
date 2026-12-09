import 'package:geolocator/geolocator.dart';
import '../constants.dart';

class LocationService {
  Future getCurrentCoordinates() async {
    try {
      bool serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return _fallbackLocation();
      }

      LocationPermission permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return _fallbackLocation();
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return _fallbackLocation();
      }

      final position = await Geolocator.getCurrentPosition(
        desiredAccuracy: LocationAccuracy.medium,
        timeLimit: const Duration(seconds: 5),
      );

      return {
        'latitude': position.latitude,
        'longitude': position.longitude,
      };
    } catch (_) {
      // Fallback jika emulator tidak memiliki GPS aktif atau timeout
      return _fallbackLocation();
    }
  }

  Map<String, double> _fallbackLocation() {
    return {
      'latitude': AppConstants.fallbackLatitude,
      'longitude': AppConstants.fallbackLongitude,
    };
  }
}
