import 'package:flutter/material.dart';
import '../models/envoi.dart';
import 'nouvel_envoi_screen.dart';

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
 
  const SizedBox(height: 16),
FilledButton(
  onPressed: () async {
    final envoiModifie = await Navigator.of(context).push<Envoi>(
      MaterialPageRoute<Envoi>(
        builder: (context) => NouvelEnvoiScreen(
          numeroSuivi: envoi.numeroSuivi,
          envoiInitial: envoi,
        ),
      ),
    );

    if (!context.mounted || envoiModifie == null) return;
    Navigator.of(context).pop(envoiModifie);
  },
  child: const Text('Modifier l’envoi'),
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