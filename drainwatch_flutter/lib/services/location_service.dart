import 'package:geolocator/geolocator.dart';

/// Structured result for GPS capture with graceful denial messaging.
class LocationResult {
  const LocationResult({
    this.latitude,
    this.longitude,
    this.accuracyMeters,
    this.errorMessage,
    this.permissionDeniedForever = false,
  });

  final double? latitude;
  final double? longitude;
  final double? accuracyMeters;
  final String? errorMessage;
  final bool permissionDeniedForever;

  bool get isSuccess => latitude != null && longitude != null;
}

class LocationService {
  /// Attempts to retrieve the device's current GPS position.
  /// Never fabricates coordinates when services or permissions are unavailable.
  static Future<LocationResult> getCurrentLocation() async {
    try {
      final serviceEnabled = await Geolocator.isLocationServiceEnabled();
      if (!serviceEnabled) {
        return const LocationResult(
          errorMessage:
              'Location services are turned off on this device. Enable GPS or enter coordinates manually.',
        );
      }

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
        if (permission == LocationPermission.denied) {
          return const LocationResult(
            errorMessage:
                'Location permission was denied. You can retry permission or confirm coordinates manually.',
          );
        }
      }

      if (permission == LocationPermission.deniedForever) {
        return const LocationResult(
          errorMessage:
              'Location permission is permanently denied. Open app settings to allow GPS, or enter coordinates manually.',
          permissionDeniedForever: true,
        );
      }

      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 12),
        ),
      );

      return LocationResult(
        latitude: position.latitude,
        longitude: position.longitude,
        accuracyMeters: position.accuracy,
      );
    } catch (e) {
      return LocationResult(
        errorMessage:
            'Could not obtain GPS position ($e). You can enter coordinates manually below.',
      );
    }
  }
}
