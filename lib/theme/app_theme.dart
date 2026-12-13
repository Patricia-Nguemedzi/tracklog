import 'package:flutter/material.dart';

/// Couleurs principales de TrackLog, prises du prototype Figma.
class CouleursTrackLog {
  static const Color violet = Color(0xFF4F39D8);
  static const Color fondEcran = Color(0xFFEEF2FF);
  static const Color orange = Color(0xFFF97316);
  static const Color vert = Color(0xFF16A34A);
}

/// Construit le thème utilisé par toute l'application.
ThemeData construireTheme() {
  return ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(seedColor: CouleursTrackLog.violet),
    scaffoldBackgroundColor: CouleursTrackLog.fondEcran,
    appBarTheme: const AppBarTheme(
      backgroundColor: CouleursTrackLog.violet,
      foregroundColor: Colors.white,
    ),
    cardTheme: CardThemeData(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    navigationBarTheme: NavigationBarThemeData(
      backgroundColor: Colors.white,
      surfaceTintColor: Colors.transparent,
      indicatorColor: CouleursTrackLog.fondEcran,
      elevation: 3,
      iconTheme: WidgetStateProperty.resolveWith((etats) {
        return IconThemeData(
          color: etats.contains(WidgetState.selected)
              ? CouleursTrackLog.violet
              : Colors.black45,
        );
      }),
      labelTextStyle: WidgetStateProperty.resolveWith((etats) {
        return TextStyle(
          fontSize: 12,
          fontWeight: etats.contains(WidgetState.selected)
              ? FontWeight.w600
              : FontWeight.normal,
          color: etats.contains(WidgetState.selected)
              ? CouleursTrackLog.violet
              : Colors.black54,
        );
      }),
    ),
    floatingActionButtonTheme: const FloatingActionButtonThemeData(
      backgroundColor: CouleursTrackLog.violet,
      foregroundColor: Colors.white,
      shape: CircleBorder(),
    ),
  );
}