import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// En-tête violet des écrans de connexion et d'inscription.
class EnteteAuth extends StatelessWidget {
  const EnteteAuth({
    super.key,
    required this.titre,
    required this.sousTitre,
    this.onRetour,
  });

  final String titre;
  final String sousTitre;
  final VoidCallback? onRetour;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      color: CouleursTrackLog.violet,
      padding: EdgeInsets.fromLTRB(
        24,
        MediaQuery.of(context).padding.top + 16,
        24,
        32,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (onRetour != null)
            IconButton(
              onPressed: onRetour,
              tooltip: 'Retour',
              padding: EdgeInsets.zero,
              alignment: Alignment.centerLeft,
              icon: const Icon(Icons.arrow_back, color: Colors.white),
            )
          else
            const SizedBox(height: 16),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.local_shipping_outlined,
              color: CouleursTrackLog.violet,
              size: 32,
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'TrackLog',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            titre,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            sousTitre,
            style: const TextStyle(color: Colors.white70, fontSize: 13),
          ),
        ],
      ),
    );
  }
}
