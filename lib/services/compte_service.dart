import 'dart:convert';
import 'dart:io';

import 'package:crypto/crypto.dart';
import 'package:path_provider/path_provider.dart';

import '../models/compte.dart';

/// Transforme un mot de passe en empreinte SHA-256 (impossible à relire).
String hacherMotDePasse(String motDePasse) {
  return sha256.convert(utf8.encode(motDePasse)).toString();
}

Future<File> _fichierCompte() async {
  final dossier = await getApplicationDocumentsDirectory();
  return File('${dossier.path}/compte.json');
}

/// Lit le compte enregistré. Renvoie null s'il n'y en a pas.
Future<Compte?> chargerCompte() async {
  try {
    final fichier = await _fichierCompte();
    if (!await fichier.exists()) return null;

    final json = jsonDecode(await fichier.readAsString());
    return Compte.fromJson(json as Map<String, dynamic>);
  } catch (_) {
    return null;
  }
}

/// Enregistre le compte dans le fichier local.
Future<void> sauvegarderCompte(Compte compte) async {
  try {
    final fichier = await _fichierCompte();
    await fichier.writeAsString(jsonEncode(compte.toJson()));
  } catch (_) {
    // En cas d'échec, l'application continue sans enregistrer.
  }
}

/// Vérifie le courriel et le mot de passe saisis face au compte enregistré.
bool identifiantsValides(Compte compte, String email, String motDePasse) {
  return compte.email.toLowerCase() == email.trim().toLowerCase() &&
      compte.motDePasseHache == hacherMotDePasse(motDePasse);
}
