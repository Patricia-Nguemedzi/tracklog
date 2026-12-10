import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Petite pastille colorée qui affiche le statut d'un envoi.
class PastilleStatut extends StatelessWidget {
  const PastilleStatut({super.key, required this.statut});

  final String statut;

  /// Choisit la couleur de fond selon le statut.
  Color get _couleurFond => switch (statut) {
    'Livré' => CouleursTrackLog.vert,
    'Expédié' || 'En transit' => CouleursTrackLog.orange,
    _ => Colors.grey,
  };

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
      decoration: BoxDecoration(
        color: _couleurFond,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        statut,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}