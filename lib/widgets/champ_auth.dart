import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Champ de formulaire des écrans de connexion et d'inscription.
/// Pour un mot de passe, un bouton œil permet d'afficher ou de masquer le texte.
class ChampAuth extends StatefulWidget {
  const ChampAuth({
    super.key,
    required this.libelle,
    required this.controleur,
    required this.validateur,
    required this.icone,
    this.motDePasse = false,
    this.clavier,
    this.actionClavier,
  });

  final String libelle;
  final TextEditingController controleur;
  final String? Function(String?) validateur;
  final IconData icone;
  final bool motDePasse;
  final TextInputType? clavier;
  final TextInputAction? actionClavier;

  @override
  State<ChampAuth> createState() => _ChampAuthState();
}

class _ChampAuthState extends State<ChampAuth> {
  late bool _masque = widget.motDePasse;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controleur,
      validator: widget.validateur,
      obscureText: _masque,
      keyboardType: widget.clavier,
      textInputAction: widget.actionClavier,
      autocorrect: false,
      enableSuggestions: !widget.motDePasse,
      decoration: InputDecoration(
        labelText: widget.libelle,
        prefixIcon: Icon(widget.icone),
        suffixIcon: widget.motDePasse
            ? IconButton(
                onPressed: () {
                  setState(() {
                    _masque = !_masque;
                  });
                },
                tooltip: _masque ? 'Afficher' : 'Masquer',
                icon: Icon(
                  _masque
                      ? Icons.visibility_outlined
                      : Icons.visibility_off_outlined,
                ),
              )
            : null,
        filled: true,
        fillColor: CouleursTrackLog.fondEcran,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
