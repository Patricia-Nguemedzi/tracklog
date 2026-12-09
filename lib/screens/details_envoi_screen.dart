import 'package:flutter/material.dart';
import '../models/envoi.dart';

class DetailsEnvoiScreen extends StatelessWidget {
  const DetailsEnvoiScreen({super.key, required this.envoi});

  final Envoi envoi;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Détails du colis')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          ListTile(
            title: const Text('Numéro de suivi'),
            subtitle: Text(envoi.numeroSuivi),
          ),
          ListTile(
            title: const Text('Trajet'),
            subtitle: Text(
              '${envoi.villeDepart} → ${envoi.villeDestination}',
            ),
          ),
          ListTile(
            title: const Text('Statut'),
            subtitle: Text(envoi.statut),
          ),
        ],
      ),
    );
  }
}