import 'package:flutter/services.dart';
import 'package:location/location.dart';
import 'package:test_app/models/geo_position.dart';
import 'package:geocoding/geocoding.dart' as geocoding;

class Locationservice {

  //Get position 
  Future<LocationData?> getPosition() async{
    try{
      Location location = Location();

      return location.getLocation();
    }on PlatformException catch(err){
      print("Nous avons rencontré une erreur lors de la recuperation de votre position \n $err");
      return null;
    }
  }

  //convert postion to city
  Future<GeoPosition?> getCity() async{
      final position = await getPosition();
      if(position == null) return null;
      final lat =  position.latitude ?? 0.0;
      final lon = position.longitude ?? 0.0;

      List<geocoding.Placemark> placemarks = await geocoding.placemarkFromCoordinates(lat, lon);
      final firstPlace = placemarks.first;
      final GeoPosition geoPosition = GeoPosition(
        city: firstPlace.locality ?? "", 
        lon: lon, 
        lat: lat
      );

      return geoPosition;
  }

  /// Get the coordinates from a city name
  Future<GeoPosition?> getCoordFromCity(String city) async{
    final placemarks = await geocoding.locationFromAddress(city);
    if(placemarks.isEmpty) return null;

    final bestchoice = placemarks.first;

    return GeoPosition(
      city: city, 
      lon: bestchoice.longitude, 
      lat: bestchoice.latitude
      );
  } 
}