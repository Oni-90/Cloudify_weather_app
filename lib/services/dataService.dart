import 'package:shared_preferences/shared_preferences.dart';

class Dataservice {
  final key = "cities";

  //get all cities
  Future<List<String>> getCities() async {
    final preferences = await SharedPreferences.getInstance();
    final  list = preferences.getStringList(key);
    return list ?? [];
  }

  //add a city
  Future<bool> addCity(String string) async{
    final prefs = await SharedPreferences.getInstance();
    var list = prefs.getStringList(key) ?? [];

    list.add(string);
    return prefs.setStringList(key, list); 
  }

  //delete a city
  Future<bool> removeCity(String string) async{
    final prefs = await SharedPreferences.getInstance();
    var list = prefs.getStringList(key) ?? [];
    list.remove(string);
    return prefs.setStringList(key, list); 
  }
}