import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class ProfilScreen extends StatelessWidget {
  const ProfilScreen({
    super.key,
    required this.nom,
    required this.email,
    required this.confirmationsActivees,
    required this.onConfirmationsChangees,
    required this.onDeconnexion,
  });

  final String nom;
  final String email;
  final bool confirmationsActivees;
  final ValueChanged<bool> onConfirmationsChangees;
  final VoidCallback onDeconnexion;

  /// Initiales affichées dans le cercle, par exemple « PN ».
  String get _initiales {
    final mots = nom
        .trim()
        .split(RegExp(r'\s+'))
        .where((mot) => mot.isNotEmpty)
        .toList();
    if (mots.isEmpty) return '?';
    if (mots.length == 1) return mots.first[0].toUpperCase();
    return (mots.first[0] + mots.last[0]).toUpperCase();
  }

  /// Message pour les fonctions qui ne sont pas encore développées.
  void _bientot(BuildContext context, String nomFonction) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$nomFonction : bientôt disponible.')),
    );
  }

  Future<void> _deconnecter(BuildContext context) async {
    final confirmation = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Se déconnecter ?'),
        content: const Text(
          'Vous devrez saisir à nouveau vos identifiants à la prochaine ouverture.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: const Text('Annuler'),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: const Text('Déconnexion'),
          ),
        ],
      ),
    );

    if (!context.mounted || confirmation != true) return;
    onDeconnexion();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: CouleursTrackLog.violet,
            padding: EdgeInsets.fromLTRB(
              20,
              MediaQuery.of(context).padding.top + 16,
              20,
              24,
            ),
            child: Column(
              children: [
                const Align(
                  alignment: Alignment.centerLeft,
                  child: Text(
                    'Mon profil',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                CircleAvatar(
                  radius: 36,
                  backgroundColor: Colors.white,
                  child: Text(
                    _initiales,
                    style: const TextStyle(
                      color: CouleursTrackLog.violet,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  nom,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  email,
                  style: const TextStyle(color: Colors.white70, fontSize: 13),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text(
                  'Paramètres du compte',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _LigneParametre(
                        icone: Icons.place_outlined,
                        titre: 'Adresses enregistrées',
                        sousTitre: 'Gérer vos adresses de départ et d’arrivée',
                        onTap: () =>
                            _bientot(context, 'Adresses enregistrées'),
                      ),
                      _LigneParametre(
                        icone: Icons.credit_card_outlined,
                        titre: 'Modes de paiement',
                        sousTitre: 'Cartes et moyens de paiement',
                        onTap: () => _bientot(context, 'Modes de paiement'),
                      ),
                      SwitchListTile(
                        secondary: const Icon(
                          Icons.notifications_outlined,
                          color: CouleursTrackLog.violet,
                        ),
                        title: const Text('Confirmations d’ajout'),
                        subtitle: const Text(
                          'Afficher une notification quand un envoi est ajouté.',
                        ),
                        value: confirmationsActivees,
                        onChanged: onConfirmationsChangees,
                      ),
                      _LigneParametre(
                        icone: Icons.lock_outline,
                        titre: 'Sécurité et confidentialité',
                        sousTitre: 'Mot de passe et protection du compte',
                        onTap: () =>
                            _bientot(context, 'Sécurité et confidentialité'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Support et à propos',
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 8),
                Card(
                  margin: EdgeInsets.zero,
                  child: Column(
                    children: [
                      _LigneParametre(
                        icone: Icons.help_outline,
                        titre: 'Centre d’aide / FAQ',
                        sousTitre: 'Réponses aux questions fréquentes',
                        onTap: () => _bientot(context, 'Centre d’aide'),
                      ),
                      _LigneParametre(
                        icone: Icons.headset_mic_outlined,
                        titre: 'Contacter le support',
                        sousTitre: 'Une question sur un envoi',
                        onTap: () => _bientot(context, 'Contacter le support'),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 20),
                FilledButton.icon(
                  onPressed: () => _deconnecter(context),
                  icon: const Icon(Icons.logout),
                  label: const Text('Déconnexion'),
                  style: FilledButton.styleFrom(
                    backgroundColor: const Color(0xFFFEE2E2),
                    foregroundColor: const Color(0xFFDC2626),
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

/// Une ligne de menu avec une icône, un titre, un sous-titre et une flèche.
class _LigneParametre extends StatelessWidget {
  const _LigneParametre({
    required this.icone,
    required this.titre,
    required this.sousTitre,
    required this.onTap,
  });

  final IconData icone;
  final String titre;
  final String sousTitre;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: Icon(icone, color: CouleursTrackLog.violet),
      title: Text(titre),
      subtitle: Text(sousTitre),
      trailing: const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }
}