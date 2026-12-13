import 'package:flutter/material.dart';

/// Barre de recherche d'un colis par son numéro de suivi.
class BarreRechercheColis extends StatefulWidget {
  const BarreRechercheColis({super.key, required this.onRechercher});

  /// Reçoit le numéro saisi, renvoie vrai si un colis a été trouvé.
  final bool Function(String code) onRechercher;

  @override
  State<BarreRechercheColis> createState() => _BarreRechercheColisState();
}

class _BarreRechercheColisState extends State<BarreRechercheColis> {
  final _controleur = TextEditingController();
  String? _erreur;

  @override
  void dispose() {
    _controleur.dispose();
    super.dispose();
  }

  void _valider(String valeur) {
    final code = valeur.trim();
    if (code.isEmpty) return;

    final trouve = widget.onRechercher(code);
    setState(() {
      _erreur = trouve ? null : 'Aucun colis ne correspond à ce numéro.';
    });
    if (trouve) _controleur.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextField(
          controller: _controleur,
          textInputAction: TextInputAction.search,
          onSubmitted: _valider,
          onChanged: (_) {
            if (_erreur != null) {
              setState(() {
                _erreur = null;
              });
            }
          },
          decoration: InputDecoration(
            hintText: 'Rechercher un colis (ex. : TRL-237)',
            hintStyle: const TextStyle(fontSize: 13),
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.zero,
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(24),
              borderSide: BorderSide.none,
            ),
          ),
        ),
        if (_erreur != null)
          Padding(
            padding: const EdgeInsets.only(top: 6, left: 16),
            child: Text(
              _erreur!,
              style: const TextStyle(color: Color(0xFFFECACA), fontSize: 12),
            ),
          ),
      ],
    );
  }
}