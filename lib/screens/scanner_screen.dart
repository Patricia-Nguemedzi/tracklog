import 'package:flutter/material.dart';

import '../models/envoi.dart';
import '../theme/app_theme.dart';
import 'camera_scanner_screen.dart';

class ScannerScreen extends StatefulWidget {
  const ScannerScreen({super.key, required this.envois});

  final List<Envoi> envois;

  @override
  State<ScannerScreen> createState() => _ScannerScreenState();
}

class _ScannerScreenState extends State<ScannerScreen> {
  String _code = '';
  String? _erreur;

  /// Vrai si le code saisi correspond à un colis de la liste.
  bool get _codeReconnu {
    final code = _code.trim().toUpperCase();
    if (code.isEmpty) return false;
    return widget.envois.any(
      (envoi) => envoi.numeroSuivi.toUpperCase() == code,
    );
  }

  void _rechercher() => _rechercherCode(_code);

  void _rechercherCode(String valeur) {
    final code = valeur.trim().toUpperCase();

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

  Future<void> _ouvrirCamera() async {
    final code = await Navigator.of(context).push<String>(
      MaterialPageRoute<String>(
        builder: (context) => const CameraScannerScreen(),
      ),
    );

    if (!mounted || code == null) return;
    _rechercherCode(code);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF111827),
      body: Column(
        children: [
          Padding(
            padding: EdgeInsets.fromLTRB(
              8,
              MediaQuery.of(context).padding.top + 8,
              16,
              8,
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.of(context).pop(),
                  tooltip: 'Fermer',
                  icon: const Icon(Icons.close, color: Colors.white),
                ),
                const SizedBox(width: 4),
                const Text(
                  'Scanner un colis',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: Center(
              child: Container(
                width: 240,
                height: 150,
                decoration: BoxDecoration(
                  color: Colors.white10,
                  borderRadius: BorderRadius.circular(16),
                  border: Border.all(color: const Color(0xFF10B981), width: 3),
                ),
                child: const Icon(
                  Icons.qr_code_scanner,
                  size: 72,
                  color: Colors.white54,
                ),
              ),
            ),
          ),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
            ),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text(
                  'Placez le code-barres ou le QR code dans le cadre',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.black54),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: InputDecoration(
                    labelText: 'Numéro de suivi',
                    hintText: 'TRL-237-CA',
                    errorText: _erreur,
                  ),
                  onChanged: (valeur) {
                    setState(() {
                      _code = valeur;
                      _erreur = null;
                    });
                  },
                  onSubmitted: (_) => _rechercher(),
                ),
                if (_codeReconnu) ...[
                  const SizedBox(height: 12),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(12),
                    decoration: BoxDecoration(
                      color: const Color(0xFFD1FAE5),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.check_circle,
                          color: Color(0xFF059669),
                        ),
                        const SizedBox(width: 12),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Code détecté',
                              style: TextStyle(
                                fontSize: 11,
                                color: Color(0xFF059669),
                              ),
                            ),
                            Text(
                              '#${_code.trim().toUpperCase()}',
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
                const SizedBox(height: 16),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: _rechercher,
                    style: FilledButton.styleFrom(
                      backgroundColor: CouleursTrackLog.violet,
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                    child: const Text('Valider le scan'),
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: _ouvrirCamera,
                    icon: const Icon(Icons.qr_code_scanner),
                    label: const Text('Ouvrir la caméra'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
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
