// lib/services/location_service.dart
import 'package:location/location.dart';

class LocationService {
  final Location _location = Location();

  Future<LocationData?> getLocation() async {
    bool serviceEnabled;
    PermissionStatus permissionGranted;

    serviceEnabled = await _location.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _location.requestService();
      if (!serviceEnabled) {
        return null;
      }
    }

    permissionGranted = await _location.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _location.requestPermission();
      if (permissionGranted != PermissionStatus.granted && permissionGranted != PermissionStatus.grantedLimited) {
        return null;
      }
    }

    final loc = await _location.getLocation();
    return loc;
  }
}