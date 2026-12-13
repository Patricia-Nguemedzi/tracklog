import 'package:flutter/material.dart';

import '../models/compte.dart';
import '../services/compte_service.dart';
import '../theme/app_theme.dart';
import '../widgets/champ_auth.dart';
import '../widgets/entete_auth.dart';

/// Création du compte : nom, courriel et mot de passe confirmé.
class InscriptionScreen extends StatefulWidget {
  const InscriptionScreen({super.key});

  @override
  State<InscriptionScreen> createState() => _InscriptionScreenState();
}

class _InscriptionScreenState extends State<InscriptionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nom = TextEditingController();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();
  final _confirmation = TextEditingController();

  @override
  void dispose() {
    _nom.dispose();
    _email.dispose();
    _motDePasse.dispose();
    _confirmation.dispose();
    super.dispose();
  }

  String? _validerNom(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Saisissez votre nom complet.';
    }
    return null;
  }

  String? _validerEmail(String? valeur) {
    final email = (valeur ?? '').trim();
    final modele = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!modele.hasMatch(email)) {
      return 'Saisissez un courriel valide.';
    }
    return null;
  }

  String? _validerMotDePasse(String? valeur) {
    if (valeur == null || valeur.length < 6) {
      return 'Le mot de passe doit contenir au moins 6 caractères.';
    }
    return null;
  }

  String? _validerConfirmation(String? valeur) {
    if (valeur != _motDePasse.text) {
      return 'Les mots de passe ne correspondent pas.';
    }
    return null;
  }

  Future<void> _creerCompte() async {
    if (!_formKey.currentState!.validate()) return;

    final compte = Compte(
      nom: _nom.text.trim(),
      email: _email.text.trim(),
      motDePasseHache: hacherMotDePasse(_motDePasse.text),
    );
    await sauvegarderCompte(compte);

    if (!mounted) return;
    Navigator.of(context).pop(compte);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          EnteteAuth(
            titre: 'Rejoignez TrackLog pour gérer vos envois',
            sousTitre: 'Créez votre compte en quelques secondes.',
            onRetour: () => Navigator.of(context).pop(),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Card(
              margin: EdgeInsets.zero,
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      ChampAuth(
                        libelle: 'Nom complet',
                        controleur: _nom,
                        icone: Icons.person_outline,
                        actionClavier: TextInputAction.next,
                        validateur: _validerNom,
                      ),
                      const SizedBox(height: 16),
                      ChampAuth(
                        libelle: 'Courriel',
                        controleur: _email,
                        icone: Icons.mail_outline,
                        clavier: TextInputType.emailAddress,
                        actionClavier: TextInputAction.next,
                        validateur: _validerEmail,
                      ),
                      const SizedBox(height: 16),
                      ChampAuth(
                        libelle: 'Mot de passe',
                        controleur: _motDePasse,
                        icone: Icons.lock_outline,
                        motDePasse: true,
                        actionClavier: TextInputAction.next,
                        validateur: _validerMotDePasse,
                      ),
                      const SizedBox(height: 16),
                      ChampAuth(
                        libelle: 'Confirmer le mot de passe',
                        controleur: _confirmation,
                        icone: Icons.lock_outline,
                        motDePasse: true,
                        validateur: _validerConfirmation,
                      ),
                      const SizedBox(height: 24),
                      FilledButton(
                        onPressed: _creerCompte,
                        style: FilledButton.styleFrom(
                          backgroundColor: CouleursTrackLog.violet,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Créer le compte'),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('Déjà un compte ?'),
              TextButton(
                onPressed: () => Navigator.of(context).pop(),
                child: const Text('Se connecter'),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
