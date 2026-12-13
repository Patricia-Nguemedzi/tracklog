import 'package:flutter/material.dart';

import '../models/envoi.dart';
import '../theme/app_theme.dart';
import '../utils/format_date.dart';
import '../widgets/pastille_statut.dart';
import '../widgets/ligne_progression.dart';
import '../widgets/barre_recherche_colis.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({
    super.key,
    required this.envois,
    required this.onOuvrirNotifications,
    required this.onOuvrirScanner,
    required this.onOuvrirNouvelEnvoi,
    required this.onRechercherColis,
    required this.nomUtilisateur,
  });

  final List<Envoi> envois;
  final VoidCallback onOuvrirNotifications;
  final VoidCallback onOuvrirScanner;
  final VoidCallback onOuvrirNouvelEnvoi;
  final bool Function(String code) onRechercherColis;
  final String nomUtilisateur;

  @override
  Widget build(BuildContext context) {
    final enTransit = envois
        .where((envoi) => envoi.statut == 'En transit')
        .length;

    final datesAVenir =
        envois
            .where(
              (envoi) => envoi.statut != 'Livré' && envoi.dateLivraison != null,
            )
            .map((envoi) => envoi.dateLivraison!)
            .toList()
          ..sort();

    final prochaineLivraison = datesAVenir.isEmpty
        ? '—'
        : formaterDateCourte(datesAVenir.first);

    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: CouleursTrackLog.violet,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 16,
              12,
              20,
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const Text(
                            'Ravis de vous revoir,',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 13,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            '$nomUtilisateur !',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                    IconButton(
                      onPressed: onOuvrirNotifications,
                      tooltip: 'Notifications',
                      icon: const Icon(
                        Icons.notifications_outlined,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 16),
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: BarreRechercheColis(onRechercher: onRechercherColis),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: _CarteResume(
                        valeur: enTransit.toString().padLeft(2, '0'),
                        titre: 'colis en transit',
                        icone: Icons.local_shipping_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CarteResume(
                        valeur: prochaineLivraison,
                        titre: 'prochaine livraison',
                        icone: Icons.calendar_today_outlined,
                      ),
                    ),
                  ],
                ),

                if (envois.isNotEmpty) ...[
                  const SizedBox(height: 16),
                  _CarteEnvoiRecent(envoi: envois.last),
                ],

                const SizedBox(height: 24),
                Text(
                  'Accès rapides',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: onOuvrirScanner,
                        icon: const Icon(Icons.qr_code_scanner),
                        label: const Text('Scanner'),
                        style: FilledButton.styleFrom(
                          backgroundColor: CouleursTrackLog.violet,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: onOuvrirNouvelEnvoi,
                        icon: const Icon(Icons.add),
                        label: const Text('Nouvel envoi'),
                        style: FilledButton.styleFrom(
                          backgroundColor: const Color(0xFF6D5BE8),
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CarteResume extends StatelessWidget {
  const _CarteResume({
    required this.valeur,
    required this.titre,
    required this.icone,
  });

  final String valeur;
  final String titre;
  final IconData icone;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    valeur,
                    style: const TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    titre,
                    style: const TextStyle(fontSize: 12, color: Colors.black54),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: CouleursTrackLog.fondEcran,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icone, size: 20, color: CouleursTrackLog.violet),
            ),
          ],
        ),
      ),
    );
  }
}

class _CarteEnvoiRecent extends StatelessWidget {
  const _CarteEnvoiRecent({required this.envoi});

  final Envoi envoi;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Expanded(
                  child: Text(
                    'Envoi le plus récent',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                PastilleStatut(statut: envoi.statut),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              'N° de suivi : #${envoi.numeroSuivi}',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            Text(
              '${envoi.villeDepart} → ${envoi.villeDestination}',
              style: const TextStyle(fontSize: 12, color: Colors.black54),
            ),
            const SizedBox(height: 16),
            LigneProgression(statut: envoi.statut),
          ],
        ),
      ),
    );
  }
}
