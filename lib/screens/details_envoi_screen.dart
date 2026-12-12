import 'package:flutter/material.dart';

import '../models/envoi.dart';
import 'nouvel_envoi_screen.dart';
import '../widgets/pastille_statut.dart';

class DetailsEnvoiScreen extends StatelessWidget {
  const DetailsEnvoiScreen({
    super.key,
    required this.envoi,
    required this.onSupprimer,
  });

  final Envoi envoi;
  final VoidCallback onSupprimer;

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
            title: const Text('Expéditeur'),
            subtitle: Text(envoi.expediteur ?? 'Non renseigné'),
          ),
          ListTile(
            title: const Text('Destinataire'),
            subtitle: Text(envoi.destinataire ?? 'Non renseigné'),
          ),

          ListTile(
            title: const Text('Trajet'),
            subtitle: Text('${envoi.villeDepart} → ${envoi.villeDestination}'),
          ),

          ListTile(
            title: const Text('Adresse de départ'),
            subtitle: Text(envoi.adresseDepart ?? 'Non renseignée'),
          ),
          ListTile(
            title: const Text('Adresse de destination'),
            subtitle: Text(envoi.adresseDestination ?? 'Non renseignée'),
          ),
          ListTile(title: const Text('Statut'), subtitle: Text(envoi.statut)),
          ListTile(
            title: const Text('Poids'),
            subtitle: Text(
              poidsKg == null
                  ? 'Non renseigné'
                  : '${poidsKg.toString().replaceAll('.', ',')} kg',
            ),
          ),

          const SizedBox(height: 16),
          Text(
            'Étapes de suivi',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          for (var index = 0; index < etapes.length; index++)
            ListTile(
              leading: Icon(
                index < indexStatut
                    ? Icons.check_circle_outline
                    : index == indexStatut
                    ? Icons.radio_button_checked
                    : Icons.radio_button_unchecked,
              ),
              title: Text(etapes[index]),
              subtitle: Text(
                index < indexStatut
                    ? 'Terminée'
                    : index == indexStatut
                    ? 'Statut actuel'
                    : 'À venir',
              ),
            ),

          ListTile(
            title: const Text('Option de livraison'),
            subtitle: Text(envoi.optionLivraison),
          ),

          const SizedBox(height: 16),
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
