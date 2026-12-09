import 'package:flutter/material.dart';

import '../models/envoi.dart';

class NouvelEnvoiScreen extends StatefulWidget {
  const NouvelEnvoiScreen({super.key, required this.numeroSuivi});

  final String numeroSuivi;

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
        statut: 'Expédié',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Nouvel envoi')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            TextFormField(
              decoration: const InputDecoration(labelText: 'Ville de départ'),
              validator: _validerVille,
              onSaved: (valeur) => _villeDepart = valeur!.trim(),
            ),
            const SizedBox(height: 16),
            TextFormField(
              decoration: const InputDecoration(
                labelText: 'Ville de destination',
              ),
              validator: _validerVille,
              onSaved: (valeur) => _villeDestination = valeur!.trim(),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _validerEnvoi,
              child: const Text("Valider l'expédition"),
            ),
          ],
        ),
      ),
    );
  }
}