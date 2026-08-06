import 'package:flutter/material.dart';
import 'package:cloudify/models/apiResponse.dart';
import 'package:cloudify/models/groupedWeather.dart';
import 'package:cloudify/services/dataConverter.dart';
import 'package:cloudify/views/currentWeather.dart';
import 'package:cloudify/views/dailyTile.dart';
import 'package:cloudify/views/noDataView.dart';

class Forcastview extends StatelessWidget {
  final ApiResponse response;

  Forcastview({required this.response});

  @override
  Widget build(BuildContext context) {
    List<Groupedweather> byDay = Dataconverter().byDay(response);

    if (response.list.isEmpty || byDay.isEmpty) {
      return Center(child: Nodataview());
    }

    return CustomScrollView(
      physics: const AlwaysScrollableScrollPhysics(),
      slivers: [
        // Météo actuelle en header
        SliverToBoxAdapter(
          child: Currentweather(forecast: response.list.first),
        ),
        // Liste des jours
        SliverList(
          delegate: SliverChildBuilderDelegate(
            (context, index) => Dailytile(day: byDay[index]),
            childCount: byDay.length,
          ),
        ),
      ],
    );
  }
}
