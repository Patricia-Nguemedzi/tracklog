import 'package:flutter/material.dart';

import '../models/envoi.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key, required this.envois});

  final List<Envoi> envois;

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  String _code = '';
  String? _erreur;

  void _rechercher() {
    final code = _code.trim().toUpperCase();

    for (final envoi in widget.envois) {
      if (envoi.numeroSuivi.toUpperCase() == code) {
        Navigator.of(context).pop(envoi);
        return;
      }
    }

    setState(() {
      _erreur = code.isEmpty
          ? 'Saisis un numéro de suivi.'
          : 'Aucun colis ne correspond à ce numéro.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          TextField(
            decoration: InputDecoration(
              labelText: 'Numéro de suivi',
              hintText: 'TRL-237-CA',
              errorText: _erreur,
            ),
            onChanged: (valeur) {
              _code = valeur;
              if (_erreur != null) {
                setState(() {
                  _erreur = null;
                });
              }
            },
            onSubmitted: (_) => _rechercher(),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _rechercher,
            child: const Text('Rechercher le colis'),
          ),
        ],
      ),
    );
  }
}