import 'package:flutter/material.dart';

import '../models/envoi.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({
  super.key,
  required this.envois,
  required this.onOuvrirNotifications,required this.onOuvrirScanner,
});

final List<Envoi> envois;
final VoidCallback onOuvrirNotifications;
final VoidCallback onOuvrirScanner;

  @override
  Widget build(BuildContext context) {
    final enTransit = envois.where((envoi) => envoi.statut == 'En transit').length;

    return Scaffold(
  appBar: AppBar(
    title: const Text('TrackLog'),
    actions: [
      IconButton(
        onPressed: onOuvrirScanner,
        tooltip: 'Scanner un colis',
        icon: const Icon(Icons.qr_code_scanner),
      ),
      IconButton(
        onPressed: onOuvrirNotifications,
        tooltip: 'Notifications',
        icon: const Icon(Icons.notifications_outlined),
    ),
  ],
),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('Bienvenue sur TrackLog'),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              title: const Text('Total des envois'),
              trailing: Text('${envois.length}'),
            ),
          ),
          Card(
            child: ListTile(
              title: const Text('En transit'),
              trailing: Text('$enTransit'),
            ),
          ),
        ],
      ),
    );
  }
}