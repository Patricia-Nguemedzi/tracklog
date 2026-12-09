import 'package:flutter/material.dart';
import '../models/envoi.dart';
import 'details_envoi_screen.dart';

class MesEnvoisScreen extends StatelessWidget {
  const MesEnvoisScreen({super.key});

  static const envois = [
    Envoi(
      numeroSuivi: 'TRL-237-CA',
      villeDepart: 'Toronto',
      villeDestination: 'Montréal',
      statut: 'En transit',
    ),
    Envoi(
      numeroSuivi: 'TRL-198-CA',
      villeDepart: 'Ottawa',
      villeDestination: 'Toronto',
      statut: 'Livré',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes envois')),
      body: ListView.builder(
        itemCount: envois.length,
        itemBuilder: (context, index) {
          final envoi = envois[index];

          return Card(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: ListTile(
              leading: const Icon(Icons.inventory_2_outlined),
              title: Text(envoi.numeroSuivi),
              subtitle: Text(
                '${envoi.villeDepart} → ${envoi.villeDestination}\n'
                '${envoi.statut}',
              ),
              isThreeLine: true,
              onTap: () {
                Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (context) => DetailsEnvoiScreen(envoi: envoi),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}