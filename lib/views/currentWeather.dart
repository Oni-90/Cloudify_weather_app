import 'package:flutter/material.dart';
import 'package:cloudify/models/apiResponse.dart';
import 'package:cloudify/services/dataConverter.dart';

// ignore: must_be_immutable
class Currentweather extends StatelessWidget {
  Forcast forecast;

  Currentweather({required this.forecast});

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Container(
      width: size.width,
      height: size.height / 3,
      padding: EdgeInsets.all(8),
      child: Column(
        children: [
          Row(
            mainAxisSize: MainAxisSize.max,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Image.network(
                Dataconverter().formIcon(forecast.weather.first.icon),
              ),
              Text(
                "${(forecast.main.temp - 273.15).toStringAsFixed(1)}°C",
                style: Theme.of(context).textTheme.headlineLarge,
              ),
            ],
          ),
          const Spacer(),
          Text(
            forecast.weather.first.description,
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          Text(
            "Min: ${(forecast.main.temp_min - 273.15).toStringAsFixed(1)}°C - Max: ${(forecast.main.temp_max - 273.15).toStringAsFixed(1)}°C",
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ],
      ),
    );
  }
}
