import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/envoi.dart';

/// Trouve le fichier « envois.json » dans le dossier de l'application.
Future<File> _fichierEnvois() async {
  final dossier = await getApplicationDocumentsDirectory();
  return File('${dossier.path}/envois.json');
}

/// Lit les envois enregistrés. Renvoie null s'il n'y a rien à lire.
Future<List<Envoi>?> chargerEnvois() async {
  try {
    final fichier = await _fichierEnvois();
    if (!await fichier.exists()) return null;

    final texte = await fichier.readAsString();
    final liste = jsonDecode(texte) as List<dynamic>;
    return liste
        .map((element) => Envoi.fromJson(element as Map<String, dynamic>))
        .toList();
  } catch (_) {
    return null;
  }
}

/// Écrit la liste des envois dans le fichier.
Future<void> sauvegarderEnvois(List<Envoi> envois) async {
  try {
    final fichier = await _fichierEnvois();
    final texte = jsonEncode(envois.map((envoi) => envoi.toJson()).toList());
    await fichier.writeAsString(texte);
  } catch (_) {
    // Si l'écriture échoue, l'application continue de fonctionner en mémoire.
  }
}