class Envoi {
  const Envoi({
    required this.numeroSuivi,
    required this.villeDepart,
    required this.villeDestination,
    required this.statut,
    this.poidsKg,
    this.optionLivraison = 'Standard',
  });

  final String numeroSuivi;
  final String villeDepart;
  final String villeDestination;
  final String statut;
  final double? poidsKg;
  final String optionLivraison;
}