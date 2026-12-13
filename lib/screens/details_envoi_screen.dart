import 'package:flutter/material.dart';

import '../models/envoi.dart';
import 'nouvel_envoi_screen.dart';
import '../widgets/pastille_statut.dart';
import '../theme/app_theme.dart';
import '../utils/format_date.dart';

class DetailsEnvoiScreen extends StatelessWidget {
  const DetailsEnvoiScreen({
    super.key,
    required this.envoi,
    required this.onSupprimer,
  });

  final Envoi envoi;
  final VoidCallback onSupprimer;

  /// Texte affiché sous une étape de la chronologie.
  String _sousTitreEtape(int index, int indexStatut, bool estDerniere) {
    final date = envoi.dateLivraison;

    if (index < indexStatut) return 'Terminée';
    if (index == indexStatut) {
      return estDerniere && date != null
          ? 'Livré le ${formaterDateHeure(date)}'
          : 'Statut actuel';
    }
    return estDerniere && date != null
        ? 'Estimé · ${formaterDateHeure(date)}'
        : 'À venir';
  }

  @override
  Widget build(BuildContext context) {
    final poidsKg = envoi.poidsKg;
    const etapes = ['Expédié', 'En transit', 'Livré'];
    final indexStatut = etapes.indexOf(envoi.statut);
    return Scaffold(
      appBar: AppBar(
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Détails du colis',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            Text(
              'N° ${envoi.numeroSuivi}',
              style: const TextStyle(fontSize: 13, color: Colors.white70),
            ),
          ],
        ),
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(child: PastilleStatut(statut: envoi.statut)),
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(16),

        children: [
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(
                    Icons.place_outlined,
                    color: CouleursTrackLog.violet,
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${envoi.villeDepart} → ${envoi.villeDestination}',
                      style: const TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: _Info(
                      titre: 'Expéditeur',
                      valeur: envoi.expediteur ?? 'Non renseigné',
                    ),
                  ),
                  Expanded(
                    child: _Info(
                      titre: 'Destinataire',
                      valeur: envoi.destinataire ?? 'Non renseigné',
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _Info(
                    titre: 'Adresse de départ',
                    valeur: envoi.adresseDepart ?? 'Non renseignée',
                  ),
                  const SizedBox(height: 12),
                  _Info(
                    titre: 'Adresse de destination',
                    valeur: envoi.adresseDestination ?? 'Non renseignée',
                  ),
                  const SizedBox(height: 12),
                  _Info(
                    titre: 'Poids',
                    valeur: poidsKg == null
                        ? 'Non renseigné'
                        : '${poidsKg.toString().replaceAll('.', ',')} kg',
                  ),
                  const SizedBox(height: 12),
                  _Info(
                    titre: 'Option de livraison',
                    valeur: envoi.optionLivraison,
                  ),
                ],
              ),
            ),
          ),

          //ListTile(),

          //const SizedBox(height: 16),
          //const SizedBox(height: 16),
          const SizedBox(height: 12),
          Text(
            'Chronologie des étapes',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (var index = 0; index < etapes.length; index++)
                  ListTile(
                    leading: Icon(
                      index <= indexStatut
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: index <= indexStatut
                          ? CouleursTrackLog.orange
                          : Colors.black26,
                    ),
                    title: Text(etapes[index]),
                    subtitle: Text(
                      _sousTitreEtape(
                        index,
                        indexStatut,
                        index == etapes.length - 1,
                      ),
                    ),
                  ),
              ],
            ),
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
            style: FilledButton.styleFrom(
              backgroundColor: CouleursTrackLog.violet,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),

            child: const Text('Modifier l’envoi'),
          ),

          OutlinedButton(
            onPressed: () async {
              final confirmation = await showDialog<bool>(
                context: context,
                builder: (dialogContext) => AlertDialog(
                  title: const Text('Supprimer cet envoi ?'),
                  content: Text(
                    'Le colis ${envoi.numeroSuivi} sera retiré de la liste.',
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.of(dialogContext).pop(false),
                      child: const Text('Annuler'),
                    ),
                    FilledButton(
                      onPressed: () => Navigator.of(dialogContext).pop(true),
                      child: const Text('Supprimer'),
                    ),
                  ],
                ),
              );

              if (!context.mounted || confirmation != true) return;

              onSupprimer();
              Navigator.of(context).pop();
            },
            child: const Text('Supprimer l’envoi'),
          ),
        ],
      ),
    );
  }
}

/// Un petit titre gris avec sa valeur en gras en dessous.
class _Info extends StatelessWidget {
  const _Info({required this.titre, required this.valeur});

  final String titre;
  final String valeur;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          titre,
          style: const TextStyle(fontSize: 12, color: Colors.black54),
        ),
        const SizedBox(height: 2),
        Text(valeur, style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}
