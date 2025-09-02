import 'package:flutter/material.dart';
import 'package:test_app/models/apiResponse.dart';
import 'package:test_app/models/groupedWeather.dart';
import 'package:test_app/services/dataConverter.dart';
import 'package:test_app/views/currentWeather.dart';
import 'package:test_app/views/dailyTile.dart';
import 'package:test_app/views/noDataView.dart';

class Forcastview extends StatelessWidget{
  final ApiResponse response;

  Forcastview({required this.response});

@override
  Widget build(BuildContext context) {
    List<Groupedweather> byDay = Dataconverter().byDay(response);

    if (response.list.isEmpty || byDay.isEmpty) {
      return Center(child: Nodataview());
    }
   return Column(
      children: [
        Currentweather(forecast: response.list.first),
        Expanded(
          child: ListView.builder(
            itemBuilder: ((context, index) => Dailytile(day: byDay[index])),
            itemCount: (byDay.length),
          ),
        )

      ],
    );
  }
}