import 'package:flutter/material.dart';

import '../models/envoi.dart';
import '../theme/app_theme.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({
    super.key,
    required this.envois,
    required this.onOuvrirNotifications,
    required this.onOuvrirScanner,
    required this.onOuvrirMesEnvois,
  });

  final List<Envoi> envois;
  final VoidCallback onOuvrirNotifications;
  final VoidCallback onOuvrirScanner;
  final VoidCallback onOuvrirMesEnvois;

  @override
  Widget build(BuildContext context) {
    final enTransit = envois
        .where((envoi) => envoi.statut == 'En transit')
        .length;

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
              24,
            ),
            child: Row(
              children: [
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Ravis de vous revoir,',
                        style: TextStyle(color: Colors.white70, fontSize: 13),
                      ),
                      SizedBox(height: 4),
                      Text(
                        'Patricia Nguemedzi !',
                        style: TextStyle(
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
                        titre: 'Total des envois',
                        nombre: envois.length,
                        icone: Icons.inventory_2_outlined,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: _CarteResume(
                        titre: 'En transit',
                        nombre: enTransit,
                        icone: Icons.local_shipping_outlined,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
                Text(
                  'Accès rapides',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 12,
                  runSpacing: 8,
                  children: [
                    FilledButton.icon(
                      onPressed: onOuvrirMesEnvois,
                      icon: const Icon(Icons.inventory_2_outlined),
                      label: const Text('Voir mes envois'),
                    ),
                    OutlinedButton.icon(
                      onPressed: onOuvrirScanner,
                      icon: const Icon(Icons.qr_code_scanner),
                      label: const Text('Scanner un colis'),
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
    required this.titre,
    required this.nombre,
    required this.icone,
  });

  final String titre;
  final int nombre;
  final IconData icone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icone, color: theme.colorScheme.primary),
            const SizedBox(height: 8),
            Text('$nombre', style: theme.textTheme.headlineSmall),
            Text(titre),
          ],
        ),
      ),
    );
  }
}
