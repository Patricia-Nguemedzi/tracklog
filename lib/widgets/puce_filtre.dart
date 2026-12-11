import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Petit bouton arrondi utilisé pour filtrer une liste.
class PuceFiltre extends StatelessWidget {
  const PuceFiltre({
    super.key,
    required this.libelle,
    required this.selectionne,
    required this.onTap,
  });

  final String libelle;
  final bool selectionne;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: selectionne ? Colors.white : Colors.white24,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Text(
          libelle,
          style: TextStyle(
            color: selectionne ? CouleursTrackLog.violet : Colors.white,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }
}