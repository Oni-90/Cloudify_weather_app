import 'dart:convert';

import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart';
import 'package:cloudify/models/apiResponse.dart';
import 'package:cloudify/models/geo_position.dart';

class Apiservice {
  final baseUrl = dotenv.env['BASE_URL'];
  final apiKey = dotenv.env['API_KEY'];
  String lat = "lat=";
  String lon = "lon=";
  String appid = "appid=";
  String lang = "lang=en";
  String units = "units=metrics";

  /// Prepare the query string for the API call
  String  prepareQuery(GeoPosition geoPosition){
    final geoLat = geoPosition.lat;
    final geoLon = geoPosition.lon;
    
    return "$baseUrl?$lat$geoLat&$lon$geoLon&$units&$lang&$appid$apiKey";
  }

  /// Call the weather API
  Future<ApiResponse> callApi(GeoPosition position) async{
    final queryString = prepareQuery(position);
    final uri = Uri.parse(queryString);
    final call = await get(uri);

    Map<String, dynamic> map = json.decode(call.body);

    return ApiResponse.fromJson(map);
  }
}