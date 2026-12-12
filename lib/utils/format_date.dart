const List<String> _mois = [
  'janv.', 'févr.', 'mars', 'avr.', 'mai', 'juin',
  'juil.', 'août', 'sept.', 'oct.', 'nov.', 'déc.',
];

/// Transforme une date en texte, par exemple « 12 oct., 18:30 ».
String formaterDateHeure(DateTime date) {
  final heure = date.hour.toString().padLeft(2, '0');
  final minute = date.minute.toString().padLeft(2, '0');
  return '${date.day} ${_mois[date.month - 1]}, $heure:$minute';
  
}

/// Transforme une date en texte court, par exemple « 12 oct. ».
String formaterDateCourte(DateTime date) {
  return '${date.day} ${_mois[date.month - 1]}';
}