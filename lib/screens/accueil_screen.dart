import 'package:flutter/material.dart';

import '../models/envoi.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key, required this.envois});

  final List<Envoi> envois;

  @override
  Widget build(BuildContext context) {
    final enTransit = envois.where((envoi) => envoi.statut == 'En transit').length;

    return Scaffold(
      appBar: AppBar(title: const Text('TrackLog')),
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