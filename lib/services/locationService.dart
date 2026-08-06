import 'package:flutter/services.dart';
import 'package:location/location.dart';
import 'package:cloudify/models/geo_position.dart';
import 'package:geocoding/geocoding.dart' as geocoding;
import 'package:permission_handler/permission_handler.dart';

/// Exception levée quand la permission est refusée définitivement
class LocationPermissionPermanentlyDeniedException implements Exception {
  const LocationPermissionPermanentlyDeniedException();
  @override
  String toString() => 'Location permission permanently denied';
}

class Locationservice {
  //Get position
  Future<LocationData?> getPosition() async {
    try {
      Location location = Location();

      // 1. Vérifier et demander la permission avec permission_handler
      var status = await Permission.location.status;
      if (status.isPermanentlyDenied) {
        throw const LocationPermissionPermanentlyDeniedException();
      }

      if (status.isDenied) {
        status = await Permission.location.request();
        if (status.isPermanentlyDenied) {
          throw const LocationPermissionPermanentlyDeniedException();
        }
        if (!status.isGranted) return null;
      }

      // 2. Vérifier si le service GPS est activé
      bool serviceEnabled = await location.serviceEnabled();
      if (!serviceEnabled) {
        serviceEnabled = await location.requestService();
        if (!serviceEnabled) return null;
      }

      return await location.getLocation();
    } on LocationPermissionPermanentlyDeniedException {
      rethrow;
    } catch (err) {
      print("Erreur lors de la récupération de la position : $err");
      return null;
    }
  }


  //convert postion to city
  Future<GeoPosition?> getCity() async {
    try {
      final position = await getPosition();
      if (position == null) return null;
      final lat = position.latitude ?? 0.0;
      final lon = position.longitude ?? 0.0;

      List<geocoding.Placemark> placemarks =
          await geocoding.placemarkFromCoordinates(lat, lon);

      if (placemarks.isEmpty) return null;

      final firstPlace = placemarks.first;
      return GeoPosition(
        city: firstPlace.locality ?? firstPlace.subAdministrativeArea ?? "",
        lon: lon,
        lat: lat,
      );
    } on LocationPermissionPermanentlyDeniedException {
      rethrow; // propager pour que home_page puisse l'attraper
    } catch (err) {
      print("Erreur lors de la conversion position → ville : $err");
      return null;
    }
  }

  /// Get the coordinates from a city name
  Future<GeoPosition?> getCoordFromCity(String city) async {
    try {
      final placemarks = await geocoding.locationFromAddress(city);
      if (placemarks.isEmpty) return null;

      final bestchoice = placemarks.first;

      return GeoPosition(
        city: city,
        lon: bestchoice.longitude,
        lat: bestchoice.latitude,
      );
    } catch (err) {
      print("Erreur getCoordFromCity : $err");
      return null;
    }
  }
}
