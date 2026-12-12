class Envoi {
  const Envoi({
    required this.numeroSuivi,
    required this.villeDepart,
    required this.villeDestination,
    required this.statut,
    this.poidsKg,
    this.optionLivraison = 'Standard',
    this.expediteur,
    this.destinataire,
    this.adresseDepart,
    this.adresseDestination,
    this.dateLivraison,
    this.typeExpediteur = 'Particulier',
    this.taille = 'M',
  });

  final String numeroSuivi;
  final String villeDepart;
  final String villeDestination;
  final String statut;
  final double? poidsKg;
  final String optionLivraison;
  final String? expediteur;
  final String? destinataire;
  final String? adresseDepart;
  final String? adresseDestination;
  final DateTime? dateLivraison;
  final String typeExpediteur;
  final String taille;
}