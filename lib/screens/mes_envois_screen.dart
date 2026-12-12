import 'package:flutter/material.dart';

import '../models/envoi.dart';
import 'details_envoi_screen.dart';
import 'nouvel_envoi_screen.dart';
import '../widgets/pastille_statut.dart';
import '../theme/app_theme.dart';
import '../widgets/puce_filtre.dart';
import '../utils/format_date.dart';

class MesEnvoisScreen extends StatefulWidget {
  const MesEnvoisScreen({
    super.key,
    required this.envois,
    required this.onEnvoisModifies,
    required this.onEnvoiAjoute,
  });

  final List<Envoi> envois;
  final VoidCallback onEnvoisModifies;
  final ValueChanged<Envoi> onEnvoiAjoute;

  @override
  State<MesEnvoisScreen> createState() => _MesEnvoisScreenState();
}

class _MesEnvoisScreenState extends State<MesEnvoisScreen> {
  String _filtreStatut = 'Tous';
  List<Envoi> get envois => widget.envois;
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

    widget.onEnvoiAjoute(nouvelEnvoi);
  }

  @override
  Widget build(BuildContext context) {
    final envoisAffiches = _filtreStatut == 'Tous'
        ? envois
        : envois.where((envoi) => envoi.statut == _filtreStatut).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('Mes envois')),
      floatingActionButton: FloatingActionButton(
        onPressed: _ouvrirNouvelEnvoi,
        tooltip: 'Nouvel envoi',
        child: const Icon(Icons.add),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: CouleursTrackLog.violet,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  for (final statut in [
                    'Tous',
                    'Expédié',
                    'En transit',
                    'Livré',
                  ])
                    Padding(
                      padding: const EdgeInsets.only(right: 8),
                      child: PuceFiltre(
                        libelle: statut,
                        selectionne: _filtreStatut == statut,
                        onTap: () {
                          setState(() {
                            _filtreStatut = statut;
                          });
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: envoisAffiches.length,
              itemBuilder: (context, index) {
                final envoi = envoisAffiches[index];

                return Card(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: ListTile(
                    leading: const Icon(
                      Icons.inventory_2_outlined,
                      color: CouleursTrackLog.violet,
                    ),
                    trailing: const Icon(Icons.chevron_right),
                    title: Text(envoi.numeroSuivi),
                    subtitle: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${envoi.villeDepart} → ${envoi.villeDestination}',
                        ),
                        if (envoi.dateLivraison != null)
                          Text(
                            envoi.statut == 'Livré'
                                ? 'Livré le ${formaterDateHeure(envoi.dateLivraison!)}'
                                : 'Livraison estimée : ${formaterDateHeure(envoi.dateLivraison!)}',
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black54,
                            ),
                          ),

                        const SizedBox(height: 4),
                        PastilleStatut(statut: envoi.statut),
                      ],
                    ),
                    onTap: () async {
                      final envoiModifie = await Navigator.of(context)
                          .push<Envoi>(
                            MaterialPageRoute<Envoi>(
                              builder: (context) => DetailsEnvoiScreen(
                                envoi: envoi,
                                onSupprimer: () {
                                  setState(() {
                                    envois.remove(envoi);
                                  });

                                  widget.onEnvoisModifies();
                                },
                              ),
                            ),
                          );
                      if (!mounted || envoiModifie == null) return;

                      final indexEnvoi = envois.indexOf(envoi);
                      if (indexEnvoi == -1) return;

                      setState(() {
                        envois[indexEnvoi] = envoiModifie;
                      });
                      widget.onEnvoisModifies();
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
