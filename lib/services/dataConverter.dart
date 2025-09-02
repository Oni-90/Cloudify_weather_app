import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:test_app/models/apiResponse.dart';
import 'package:test_app/models/groupedWeather.dart';

class Dataconverter {
  List<Map<String,dynamic>> mappableList(List<dynamic> list){
    return list.map((e) => e as  Map<String, dynamic>).toList();
  }

  /// Form the icon URL
  String formIcon(String string){
    final imageUrl = dotenv.env['IMAGE_URL'];
    return "$imageUrl/$string@2x.png";
  }

  /// Group the weather data by day
  List<Groupedweather> byDay(ApiResponse response){
    List<Groupedweather> daily = [];
    response.list.forEach((forecast){
      var date = DateTime.fromMillisecondsSinceEpoch(forecast.dt * 1000);
      String day = dayFromInt(date.weekday);
      int hour = date.hour;
      int min = forecast.main.temp_min.toInt();
      int max = forecast.main.temp_max.toInt();
      String description = forecast.weather.first.description;
      String icon = forecast.weather.first.icon;
      final index = daily.indexWhere((d) => d.day == day);

      if(index ==-1){
        daily.add(Groupedweather(min, max, description, icon, day));
      }
      else{
        if(daily[index].min > min) daily[index].min =min;
        if(daily[index].max > max) daily[index].max =max;
        
        if(hour ==  12 || hour == 13 || hour == 14){
          daily[index].description = description;
          daily[index].icon = icon;

        }
      }
    });

    return daily;
  }

  /// Get the day name from the integer representation
  String dayFromInt(int day){
    switch(day){
      case 1: return "Monday";
      case 2: return "Tuesday";
      case 3: return "Wednesday";
      case 4: return "Thursday";
      case 5: return "Friday";
      case 6: return "Saturday";
      default: return "Sunday";
    }
  }
}