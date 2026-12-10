import 'package:flutter/material.dart';

import '../models/envoi.dart';
import 'details_envoi_screen.dart';
import 'nouvel_envoi_screen.dart';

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
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Wrap(
              spacing: 8,
              children: [
                for (final statut in ['Tous', 'Expédié', 'En transit', 'Livré'])
                  ChoiceChip(
                    label: Text(statut),
                    selected: _filtreStatut == statut,
                    onSelected: (selectionne) {
                      if (!selectionne) return;
                      setState(() {
                        _filtreStatut = statut;
                      });
                    },
                  ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              itemCount: envoisAffiches.length,
              itemBuilder: (context, index) {
                final envoi = envoisAffiches[index];
                final (fondStatut, texteStatut) = switch (envoi.statut) {
                  'Expédié' => (
                    const Color(0xFFEDE9FE),
                    const Color(0xFF4C1D95),
                  ),
                  'En transit' => (
                    const Color(0xFFFEF3C7),
                    const Color(0xFF78350F),
                  ),
                  'Livré' => (const Color(0xFFDCFCE7), const Color(0xFF14532D)),
                  _ => (
                    const Color.fromRGBO(243, 244, 246, 1),
                    const Color(0xFF374151),
                  ),
                };

                return Card(
                  margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                  child: ListTile(
                    leading: const Icon(Icons.inventory_2_outlined),
                    title: Text(envoi.numeroSuivi),
                    subtitle: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          '${envoi.villeDepart} → ${envoi.villeDestination}',
                        ),
                        const SizedBox(height: 4),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 8,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: fondStatut,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Text(
                            envoi.statut,
                            style: TextStyle(
                              color: texteStatut,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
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
