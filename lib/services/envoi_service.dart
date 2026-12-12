import '../models/envoi.dart';

/// Génère le prochain numéro de suivi libre, par exemple « TRL-238-CA ».
String genererNumeroSuivi(List<Envoi> envois) {
  var plusGrand = 237;

  for (final envoi in envois) {
    final correspondance = RegExp(
      r'TRL-(\d+)-CA',
    ).firstMatch(envoi.numeroSuivi);
    final numero = int.tryParse(correspondance?.group(1) ?? '');
    if (numero != null && numero > plusGrand) {
      plusGrand = numero;
    }
  }

  return 'TRL-${plusGrand + 1}-CA';
}