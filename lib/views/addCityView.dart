import 'package:flutter/material.dart';

class AddCityView extends StatelessWidget {
  final Function(String) onAddCity;
  final VoidCallback onClose;

  const AddCityView({required this.onAddCity, required this.onClose, Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final TextEditingController controller = TextEditingController();

    return Center(
      child: Material(
        elevation: 8,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          width: 300,
          child: Row(
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  decoration: const InputDecoration(hintText: "Add city"),
                ),
              ),
              IconButton(
                onPressed: () {
                  onAddCity(controller.text);
                  onClose();
                },
                icon: Icon(Icons.send, color: Theme.of(context).primaryColorDark),
              ),
            ],
          ),
        ),
      ),
    );
  }
}