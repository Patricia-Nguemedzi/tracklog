import 'package:flutter/material.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({
    super.key,
    required this.confirmationsActivees,
    required this.onConfirmationsChangees,
  });

  final bool confirmationsActivees;
  final ValueChanged<bool> onConfirmationsChangees;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mon profil')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Card(
            child: ListTile(
              leading: CircleAvatar(child: Icon(Icons.person_outline)),
              title: Text('Patricia'),
              subtitle: Text('Profil de démonstration'),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: SwitchListTile(
              title: const Text('Confirmations d’ajout'),
              subtitle: const Text(
                'Afficher une notification quand un envoi est ajouté.',
              ),
              value: confirmationsActivees,
              onChanged: onConfirmationsChangees,
            ),
          ),
        ],
      ),
    );
  }
}