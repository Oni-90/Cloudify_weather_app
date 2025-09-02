import 'package:flutter/material.dart';

class AddCityButton extends StatelessWidget {
  final VoidCallback onPressed;
  const AddCityButton({required this.onPressed, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.bottomRight,
      child: Padding(
        padding: const EdgeInsets.all(24.0),
        child: FloatingActionButton(
          onPressed: onPressed,
          child: const Icon(Icons.add_location),
        ),
      ),
    );
  }
}