import 'package:flutter/material.dart';
import 'package:cloudify/models/groupedWeather.dart';
import 'package:cloudify/services/dataConverter.dart';

// ignore: must_be_immutable
class Dailytile extends StatelessWidget {
  Groupedweather day;
  Dailytile({required this.day});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).primaryColorLight,
      elevation: 7,
      child: ListTile(
        trailing: Image.network(Dataconverter().formIcon(day.icon)),
        leading: Text(day.day),
        title: Text(day.description),
        subtitle: Text(day.minAndMax()),
      ),
    );
  }
}
