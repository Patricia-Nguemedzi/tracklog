import 'package:flutter/material.dart';

import '../models/envoi.dart';
import '../theme/app_theme.dart';

/// Prix de chaque option de livraison, en dollars.
const Map<String, double> _prixOptions = {
  'Économie': 8,
  'Standard': 12,
  'Express': 24,
};

String _formaterPrix(double prix) =>
    '${prix.toStringAsFixed(2).replaceAll('.', ',')} \$';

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
  String _expediteur = '';
  String _destinataire = '';
  String _adresseDepart = '';
  String _adresseDestination = '';

  String? _validerAdresse(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Saisis une adresse.';
    }
    return null;
  }

  String? _validerNom(String? valeur) {
    if (valeur == null || valeur.trim().isEmpty) {
      return 'Saisis un nom.';
    }
    return null;
  }

  double? _poidsKg;
  String _optionLivraison = 'Standard';
  String _typeExpediteur = 'Particulier';
  String _taille = 'M';

  @override
  void initState() {
    super.initState();
    _optionLivraison = widget.envoiInitial?.optionLivraison ?? 'Standard';
    _typeExpediteur = widget.envoiInitial?.typeExpediteur ?? 'Particulier';
    _taille = widget.envoiInitial?.taille ?? 'M';
  }

  double? _lirePoids(String? valeur) {
    return double.tryParse((valeur ?? '').trim().replaceAll(',', '.'));
  }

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
        poidsKg: _poidsKg,
        optionLivraison: _optionLivraison,
        typeExpediteur: _typeExpediteur,
        taille: _taille,
        expediteur: _expediteur,
        destinataire: _destinataire,
        adresseDepart: _adresseDepart,
        adresseDestination: _adresseDestination,
        dateLivraison: widget.envoiInitial?.dateLivraison,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final estModification = widget.envoiInitial != null;
    return Scaffold(
      appBar: AppBar(
        title: Text(estModification ? 'Modifier l\'envoi' : 'Nouvel envoi'),
      ),

      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
          child: FilledButton(
            onPressed: _validerEnvoi,
            style: FilledButton.styleFrom(
              backgroundColor: CouleursTrackLog.violet,
              padding: const EdgeInsets.symmetric(vertical: 14),
            ),
            child: Text(
              estModification ? 'Enregistrer' : "Valider l'expédition",
            ),
          ),
        ),
      ),

      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            const Text("J'expédie en tant que"),
            Wrap(
              spacing: 8,
              children: [
                for (final type in ['Particulier', 'Entreprise'])
                  ChoiceChip(
                    label: Text(type),
                    selected: _typeExpediteur == type,
                    onSelected: (selectionne) {
                      if (!selectionne) return;
                      setState(() {
                        _typeExpediteur = type;
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.envoiInitial?.expediteur,
              decoration: const InputDecoration(labelText: 'Expéditeur'),
              validator: _validerNom,
              onSaved: (valeur) => _expediteur = valeur!.trim(),
            ),

            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.envoiInitial?.destinataire,
              decoration: const InputDecoration(labelText: 'Destinataire'),
              validator: _validerNom,
              onSaved: (valeur) => _destinataire = valeur!.trim(),
            ),

            const SizedBox(height: 16),

            TextFormField(
              initialValue: widget.envoiInitial?.villeDepart,
              decoration: const InputDecoration(labelText: 'Ville de départ'),
              validator: _validerVille,
              onSaved: (valeur) => _villeDepart = valeur!.trim(),
            ),

            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.envoiInitial?.adresseDepart,
              decoration: const InputDecoration(labelText: 'Adresse de départ'),
              validator: _validerAdresse,
              onSaved: (valeur) => _adresseDepart = valeur!.trim(),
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

            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.envoiInitial?.adresseDestination,
              decoration: const InputDecoration(
                labelText: 'Adresse de destination',
              ),
              validator: _validerAdresse,
              onSaved: (valeur) => _adresseDestination = valeur!.trim(),
            ),

            const SizedBox(height: 16),
            TextFormField(
              initialValue: widget.envoiInitial?.poidsKg?.toString(),
              decoration: const InputDecoration(labelText: 'Poids (kg)'),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (valeur) {
                final poids = _lirePoids(valeur);
                if (poids == null || !poids.isFinite || poids <= 0) {
                  return 'Saisis un poids supérieur à 0.';
                }
                return null;
              },
              onSaved: (valeur) => _poidsKg = _lirePoids(valeur),
            ),
            const SizedBox(height: 16),
            const SizedBox(height: 16),
            const Text('Taille'),
            Wrap(
              spacing: 8,
              children: [
                for (final taille in ['S', 'M', 'L'])
                  ChoiceChip(
                    label: Text(taille),
                    selected: _taille == taille,
                    onSelected: (selectionne) {
                      if (!selectionne) return;
                      setState(() {
                        _taille = taille;
                      });
                    },
                  ),
              ],
            ),
            const Text('Option de livraison'),
            Wrap(
              spacing: 8,
              children: [
                for (final option in ['Économie', 'Standard', 'Express'])
                  ChoiceChip(
                    label: Text(
                      '$option · ${_formaterPrix(_prixOptions[option]!)}',
                    ),
                    selected: _optionLivraison == option,
                    onSelected: (selectionnee) {
                      if (!selectionnee) return;
                      setState(() {
                        _optionLivraison = option;
                      });
                    },
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Align(
              alignment: Alignment.centerRight,
              child: Text(
                'Total : ${_formaterPrix(_prixOptions[_optionLivraison] ?? 0)}',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
