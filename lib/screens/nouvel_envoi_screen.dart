import 'package:flutter/material.dart';

import '../models/envoi.dart';

class NouvelEnvoiScreen extends StatefulWidget {
  const NouvelEnvoiScreen({
    super.key, 
    required this.numeroSuivi,
    this.envoiInitial,
    });

  final String numeroSuivi;
  final Envoi? envoiInitial;

  @override
  State<NouvelEnvoiScreen> createState() => _NouvelEnvoiScreenState();
}

class _NouvelEnvoiScreenState extends State<NouvelEnvoiScreen> {
  final _formKey = GlobalKey<FormState>();
  String _villeDepart = '';
  String _villeDestination = '';

  String? _validerVille(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Saisis une ville.';
    }
    return null;
  }

  void _validerEnvoi() {
    final formulaire = _formKey.currentState!;
    if (!formulaire.validate()) return;

    formulaire.save();
    Navigator.of(context).pop(
      Envoi(
        numeroSuivi: widget.numeroSuivi,
        villeDepart: _villeDepart,
        villeDestination: _villeDestination,
        statut: widget.envoiInitial?.statut ?? 'Expédié',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final estModification = widget.envoiInitial != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(
          estModification ? 'Modifier l\'envoi' : 'Nouvel envoi',
        ),
      ),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              initialValue: widget.envoiInitial?.villeDepart,
              decoration: const InputDecoration(labelText: 'Ville de départ'),
              validator: _validerVille,
              onSaved: (valeur) => _villeDepart = valeur!.trim(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.envoiInitial?.villeDestination,
              decoration: const InputDecoration(
                labelText: 'Ville de destination',
              ),
              validator: _validerVille,
              onSaved: (valeur) => _villeDestination = valeur!.trim(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _validerEnvoi,
              child: Text(estModification ? 'Enregistrer' : "valider l'expédition"),
            ),
          ],
        ),
      ),
    );
  }
}