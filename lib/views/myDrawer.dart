import 'package:flutter/material.dart';
import 'package:cloudify/models/geo_position.dart';

// ignore: must_be_immutable
class Mydrawer extends StatelessWidget {
  GeoPosition? myPosition;
  List<String> cities;
  Function(String) onTap;
  Function(String) onDelete;

  Mydrawer({
    required this.myPosition,
    required this.cities,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    final itemCount = (myPosition == null)
        ? cities.length + 1
        : cities.length + 2;

    return Drawer(
      child: ListView.separated(
        itemBuilder: ((context, index) {
          if (index == 0) return header(context);
          if (index == 1 && myPosition != null)
            return tappable(myPosition!.city, false);
          if (myPosition == null) return tappable(cities[index - 1], true);
          return tappable(cities[index - 2], true);
        }),
        separatorBuilder: ((context, index) => Divider()),
        itemCount: itemCount,
      ),
    );
  }

  // Build the drawer header
  DrawerHeader header(BuildContext context) {
    return DrawerHeader(
      child: Column(
        children: [
          Icon(
            Icons.location_city_outlined,
            size: 30,
            color: Theme.of(context).primaryColor,
          ),
          const Text("My cities"),
        ],
      ),
    );
  }

  // Build the drawer items
  ListTile tappable(String string, bool canDelete) {
    return ListTile(
      title: Text(string),
      onTap: (() => onTap(string)),
      trailing: (canDelete)
          ? IconButton(
              onPressed: (() => onDelete(string)),
              icon: const Icon(Icons.delete),
            )
          : null,
    );
  }
}
