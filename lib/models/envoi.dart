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

  /// Transforme l'envoi en données simples qu'on peut écrire dans un fichier.
  Map<String, dynamic> toJson() => {
    'numeroSuivi': numeroSuivi,
    'villeDepart': villeDepart,
    'villeDestination': villeDestination,
    'statut': statut,
    'poidsKg': poidsKg,
    'optionLivraison': optionLivraison,
    'expediteur': expediteur,
    'destinataire': destinataire,
    'adresseDepart': adresseDepart,
    'adresseDestination': adresseDestination,
    'dateLivraison': dateLivraison?.toIso8601String(),
    'typeExpediteur': typeExpediteur,
    'taille': taille,
  };

  /// Recrée un envoi à partir des données lues dans le fichier.
  factory Envoi.fromJson(Map<String, dynamic> json) {
    return Envoi(
      numeroSuivi: json['numeroSuivi'] as String,
      villeDepart: json['villeDepart'] as String,
      villeDestination: json['villeDestination'] as String,
      statut: json['statut'] as String,
      poidsKg: (json['poidsKg'] as num?)?.toDouble(),
      optionLivraison: json['optionLivraison'] as String? ?? 'Standard',
      expediteur: json['expediteur'] as String?,
      destinataire: json['destinataire'] as String?,
      adresseDepart: json['adresseDepart'] as String?,
      adresseDestination: json['adresseDestination'] as String?,
      dateLivraison: json['dateLivraison'] == null
          ? null
          : DateTime.parse(json['dateLivraison'] as String),
      typeExpediteur: json['typeExpediteur'] as String? ?? 'Particulier',
      taille: json['taille'] as String? ?? 'M',
    );
  }
}
