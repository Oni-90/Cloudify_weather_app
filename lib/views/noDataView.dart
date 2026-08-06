import 'package:flutter/material.dart';

class Nodataview extends StatelessWidget {
  final VoidCallback? onRetry;
  final VoidCallback? onOpenSettings;

  const Nodataview({Key? key, this.onRetry, this.onOpenSettings})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.location_off_rounded,
              size: 72,
              color: Colors.blueGrey.shade300,
            ),
            const SizedBox(height: 20),
            Text(
              "Localisation introuvable",
              style: Theme.of(context)
                  .textTheme
                  .titleLarge
                  ?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 10),
            Text(
              onOpenSettings != null
                  ? "L'accès à la localisation a été refusé définitivement. Autorisez-le dans les paramètres de l'app."
                  : "Activez le GPS et autorisez l'accès à votre position pour afficher la météo locale.",
              style: Theme.of(context)
                  .textTheme
                  .bodyMedium
                  ?.copyWith(color: Colors.blueGrey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 28),

            // Bouton principal : ouvrir les paramètres ou réessayer
            if (onOpenSettings != null)
              FilledButton.icon(
                onPressed: onOpenSettings,
                icon: const Icon(Icons.settings_outlined),
                label: const Text("Ouvrir les paramètres"),
              )
            else if (onRetry != null)
              FilledButton.icon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: const Text("Réessayer"),
              ),
          ],
        ),
      ),
    );
  }
}