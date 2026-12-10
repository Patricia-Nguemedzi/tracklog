import 'package:flutter/material.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

class CameraScannerScreen extends StatefulWidget {
  const CameraScannerScreen({super.key});

  @override
  State<CameraScannerScreen> createState() => _CameraScannerScreenState();
}

class _CameraScannerScreenState extends State<CameraScannerScreen> {
  bool _codeLu = false;

  void _lireCode(BarcodeCapture capture) {
    if (!mounted || _codeLu || ModalRoute.of(context)?.isCurrent != true) {
      return;
    }

    for (final barcode in capture.barcodes) {
      final code = barcode.rawValue?.trim();
      if (code == null || code.isEmpty) continue;

      _codeLu = true;
      Navigator.of(context).pop(code);
      return;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Scanner un code-barres')),
      body: MobileScanner(
        onDetect: _lireCode,
        errorBuilder: (context, erreur) => const Center(
          child: Padding(
            padding: EdgeInsets.all(24),
            child: Text(
              'Caméra indisponible. Reviens en arrière pour saisir le code.',
              textAlign: TextAlign.center,
            ),
          ),
        ),
      ),
    );
  }
}