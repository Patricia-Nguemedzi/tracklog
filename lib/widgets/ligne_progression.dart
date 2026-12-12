import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Ligne à 3 points qui montre l'avancement d'un envoi.
class LigneProgression extends StatelessWidget {
  const LigneProgression({super.key, required this.statut});

  final String statut;

  static const List<String> _etapes = ['Expédié', 'En transit', 'Livré'];

  @override
  Widget build(BuildContext context) {
    final indexActuel = _etapes.indexOf(statut);

    return Column(
      children: [
        Row(
          children: [
            for (var i = 0; i < _etapes.length; i++) ...[
              _Point(atteint: i <= indexActuel),
              if (i < _etapes.length - 1)
                Expanded(
                  child: Container(
                    height: 2,
                    color: i < indexActuel
                        ? CouleursTrackLog.orange
                        : Colors.black12,
                  ),
                ),
            ],
          ],
        ),
        const SizedBox(height: 6),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            for (final etape in _etapes)
              Text(
                etape,
                style: const TextStyle(fontSize: 11, color: Colors.black54),
              ),
          ],
        ),
      ],
    );
  }
}

/// Un point de la ligne : plein s'il est atteint, vide sinon.
class _Point extends StatelessWidget {
  const _Point({required this.atteint});

  final bool atteint;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 14,
      height: 14,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: atteint ? CouleursTrackLog.orange : Colors.white,
        border: Border.all(
          color: atteint ? CouleursTrackLog.orange : Colors.black26,
          width: 2,
        ),
      ),
    );
  }
}