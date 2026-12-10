import 'package:flutter/material.dart';

import '../models/envoi.dart';
import 'details_envoi_screen.dart';
import 'nouvel_envoi_screen.dart';

class MesEnvoisScreen extends StatefulWidget {
  const MesEnvoisScreen({super.key});

  @override
  State<MesEnvoisScreen> createState() => _MesEnvoisScreenState();
}

class _MesEnvoisScreenState extends State<MesEnvoisScreen> {
  final List<Envoi> envois = [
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

  int _prochainNumero = 238;

  Future<void> _ouvrirNouvelEnvoi() async {
    final nouvelEnvoi = await Navigator.of(context).push<Envoi>(
      MaterialPageRoute<Envoi>(
        builder: (context) =>
            NouvelEnvoiScreen(numeroSuivi: 'TRL-$_prochainNumero-CA'),
      ),
    );

    if (!mounted || nouvelEnvoi == null) return;

    setState(() {
      envois.add(nouvelEnvoi);
      _prochainNumero++;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Mes envois')),
      floatingActionButton: FloatingActionButton(
        onPressed: _ouvrirNouvelEnvoi,
        tooltip: 'Nouvel envoi',
        child: const Icon(Icons.add),
      ),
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
              onTap: () async {
                final envoiModifie = await Navigator.of(context).push<Envoi>(
                  MaterialPageRoute<Envoi>(
                    builder: (context) => DetailsEnvoiScreen(
                      envoi: envoi,
                      onSupprimer: () {
                        setState(() {
                          envois.remove(envoi);
                        });
                      },
                    ),
                  ),
                );

                if (!mounted || envoiModifie == null) return;

                setState(() {
                  envois[index] = envoiModifie;
                });
              },
            ),
          );
        },
      ),
    );
  }
}
