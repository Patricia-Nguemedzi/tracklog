import 'package:flutter/material.dart';

import '../models/compte.dart';
import '../services/compte_service.dart';
import '../theme/app_theme.dart';
import '../widgets/champ_auth.dart';
import '../widgets/entete_auth.dart';
import 'inscription_screen.dart';

/// Connexion avec le compte enregistré sur l'appareil.
class ConnexionScreen extends StatefulWidget {
  const ConnexionScreen({
    super.key,
    required this.compte,
    required this.onConnexion,
  });

  /// Compte déjà enregistré sur l'appareil, ou null s'il n'y en a pas.
  final Compte? compte;

  /// Appelée quand l'utilisateur est connecté (ou vient de créer son compte).
  final ValueChanged<Compte> onConnexion;

  @override
  State<ConnexionScreen> createState() => _ConnexionScreenState();
}

class _ConnexionScreenState extends State<ConnexionScreen> {
  final _formKey = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _motDePasse = TextEditingController();
  bool _resterConnecte = false;
  String? _erreur;

  @override
  void dispose() {
    _email.dispose();
    _motDePasse.dispose();
    super.dispose();
  }

  Future<void> _seConnecter() async {
    if (!_formKey.currentState!.validate()) return;

    final compte = widget.compte;
    if (compte == null) {
      setState(() {
        _erreur =
            'Aucun compte sur cet appareil. Créez un compte pour commencer.';
      });
      return;
    }

    if (!identifiantsValides(compte, _email.text, _motDePasse.text)) {
      setState(() {
        _erreur = 'Courriel ou mot de passe incorrect.';
      });
      return;
    }

    final connecte = compte.copieAvec(resterConnecte: _resterConnecte);
    await sauvegarderCompte(connecte);

    if (!mounted) return;
    widget.onConnexion(connecte);
  }

  Future<void> _ouvrirInscription() async {
    final nouveauCompte = await Navigator.of(context).push<Compte>(
      MaterialPageRoute<Compte>(
        builder: (context) => const InscriptionScreen(),
      ),
    );

    if (!mounted || nouveauCompte == null) return;
    widget.onConnexion(nouveauCompte);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        padding: EdgeInsets.zero,
        children: [
          const EnteteAuth(
            titre: 'Bienvenue sur votre suivi logistique',
            sousTitre: 'Connectez-vous pour retrouver vos envois.',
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
                        libelle: 'Courriel',
                        controleur: _email,
                        icone: Icons.mail_outline,
                        clavier: TextInputType.emailAddress,
                        actionClavier: TextInputAction.next,
                        validateur: (valeur) {
                          if (valeur == null || valeur.trim().isEmpty) {
                            return 'Saisissez votre courriel.';
                          }
                          return null;
                        },
                      ),
                      const SizedBox(height: 16),
                      ChampAuth(
                        libelle: 'Mot de passe',
                        controleur: _motDePasse,
                        icone: Icons.lock_outline,
                        motDePasse: true,
                        validateur: (valeur) {
                          if (valeur == null || valeur.isEmpty) {
                            return 'Saisissez votre mot de passe.';
                          }
                          return null;
                        },
                      ),
                      CheckboxListTile(
                        contentPadding: EdgeInsets.zero,
                        controlAffinity: ListTileControlAffinity.leading,
                        value: _resterConnecte,
                        onChanged: (valeur) {
                          setState(() {
                            _resterConnecte = valeur ?? false;
                          });
                        },
                        title: const Text('Enregistrer mes identifiants'),
                      ),
                      if (_erreur != null)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 12),
                          child: Text(
                            _erreur!,
                            style: const TextStyle(
                              color: Color(0xFFDC2626),
                              fontSize: 13,
                            ),
                          ),
                        ),
                      FilledButton(
                        onPressed: _seConnecter,
                        style: FilledButton.styleFrom(
                          backgroundColor: CouleursTrackLog.violet,
                          padding: const EdgeInsets.symmetric(vertical: 14),
                        ),
                        child: const Text('Se connecter'),
                      ),
                      TextButton(
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'Récupération indisponible : le compte est enregistré uniquement sur cet appareil.',
                              ),
                            ),
                          );
                        },
                        child: const Text('Courriel ou mot de passe oublié ?'),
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
              const Text('Pas encore de compte ?'),
              TextButton(
                onPressed: _ouvrirInscription,
                child: const Text('S’inscrire'),
              ),
            ],
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }
}
