import 'dart:math';

import 'dart:math';

class GpsUtils {
  static double calculateDistance(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    const double earthRadius = 6371; // Earth's radius in kilometers

    final double dLat = _degreesToRadians(lat2 - lat1);
    final double dLon = _degreesToRadians(lon2 - lon1);

    final double a = sin(dLat / 2) * sin(dLat / 2) +
        cos(_degreesToRadians(lat1)) *
            cos(_degreesToRadians(lat2)) *
            sin(dLon / 2) *
            sin(dLon / 2);

    final double c = 2 * atan2(sqrt(a), sqrt(1 - a));
    final double distance = earthRadius * c;

    return distance * 1000; // Convert to meters
  }

  static double _degreesToRadians(double degrees) {
    return degrees * (pi / 180);
  }

  static String formatCoordinates(double latitude, double longitude) {
    return '${latitude.toStringAsFixed(6)}, ${longitude.toStringAsFixed(6)}';
  }

  static bool isValidLatitude(double latitude) {
    return latitude >= -90.0 && latitude <= 90.0;
  }

  static bool isValidLongitude(double longitude) {
    return longitude >= -180.0 && longitude <= 180.0;
  }

  static bool areCoordinatesValid(double latitude, double longitude) {
    return isValidLatitude(latitude) && isValidLongitude(longitude);
  }

  static String getCardinalDirection(double bearing) {
    const List<String> directions = [
      'N', 'NNE', 'NE', 'ENE', 'E', 'ESE', 'SE', 'SSE',
      'S', 'SSW', 'SW', 'WSW', 'W', 'WNW', 'NW', 'NNW'
    ];

    final int index = ((bearing + 11.25) / 22.5).floor() % 16;
    return directions[index];
  }

  static double calculateBearing(
    double lat1,
    double lon1,
    double lat2,
    double lon2,
  ) {
    final double dLon = _degreesToRadians(lon2 - lon1);
    final double lat1Rad = _degreesToRadians(lat1);
    final double lat2Rad = _degreesToRadians(lat2);

    final double y = sin(dLon) * cos(lat2Rad);
    final double x = cos(lat1Rad) * sin(lat2Rad) -
        sin(lat1Rad) * cos(lat2Rad) * cos(dLon);

    final double bearing = atan2(y, x);
    return (bearing * 180 / pi + 360) % 360;
  }

  static bool isWithinRadius(
    double centerLat,
    double centerLon,
    double pointLat,
    double pointLon,
    double radiusInMeters,
  ) {
    final double distance = calculateDistance(
      centerLat,
      centerLon,
      pointLat,
      pointLon,
    );
    return distance <= radiusInMeters;
  }

  static String formatDistance(double distanceInMeters) {
    if (distanceInMeters < 1000) {
      return '${distanceInMeters.toStringAsFixed(0)} m';
    } else {
      final double distanceInKm = distanceInMeters / 1000;
      return '${distanceInKm.toStringAsFixed(2)} km';
    }
  }

  static Map<String, double> parseCoordinates(String coordinatesString) {
    final parts = coordinatesString.split(',');
    if (parts.length != 2) {
      throw FormatException('Invalid coordinates format');
    }

    final double latitude = double.parse(parts[0].trim());
    final double longitude = double.parse(parts[1].trim());

    if (!areCoordinatesValid(latitude, longitude)) {
      throw FormatException('Invalid coordinate values');
    }

    return {
      'latitude': latitude,
      'longitude': longitude,
    };
  }
}