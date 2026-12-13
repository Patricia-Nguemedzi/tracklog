import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tracklog/main.dart';
import 'package:tracklog/models/compte.dart';
import 'package:tracklog/screens/connexion_screen.dart';
import 'package:tracklog/theme/app_theme.dart';

void main() {
  const compteTest = Compte(
    nom: 'Patricia Nguemedzi',
    email: 'patricia@exemple.com',
    motDePasseHache: 'empreinte',
  );

  testWidgets('Mes envois affiche les deux colis', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: construireTheme(),
        home: NavigationTrackLog(compte: compteTest, onDeconnexion: () {}),
      ),
    );

    expect(find.text('Patricia Nguemedzi !'), findsOneWidget);

    await tester.tap(find.text('Mes envois'));
    await tester.pumpAndSettle();

    expect(find.text('TRL-237-CA'), findsOneWidget);
    expect(find.text('TRL-198-CA'), findsOneWidget);
  });

  testWidgets('La connexion refuse les champs vides', (tester) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: construireTheme(),
        home: ConnexionScreen(compte: null, onConnexion: (_) {}),
      ),
    );

    await tester.ensureVisible(find.text('Se connecter'));
    await tester.tap(find.text('Se connecter'));
    await tester.pump();

    expect(find.text('Saisissez votre courriel.'), findsOneWidget);
    expect(find.text('Saisissez votre mot de passe.'), findsOneWidget);
  });
}