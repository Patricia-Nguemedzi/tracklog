/// Compte utilisateur enregistré sur l'appareil.
class Compte {
  const Compte({
    required this.nom,
    required this.email,
    required this.motDePasseHache,
    this.resterConnecte = false,
  });

  final String nom;
  final String email;

  /// Empreinte du mot de passe : le mot de passe lui-même n'est jamais stocké.
  final String motDePasseHache;

  /// Si vrai, la session reste ouverte au prochain démarrage.
  final bool resterConnecte;

  Compte copieAvec({bool? resterConnecte}) {
    return Compte(
      nom: nom,
      email: email,
      motDePasseHache: motDePasseHache,
      resterConnecte: resterConnecte ?? this.resterConnecte,
    );
  }

  Map<String, dynamic> toJson() => {
    'nom': nom,
    'email': email,
    'motDePasseHache': motDePasseHache,
    'resterConnecte': resterConnecte,
  };

  factory Compte.fromJson(Map<String, dynamic> json) {
    return Compte(
      nom: json['nom'] as String,
      email: json['email'] as String,
      motDePasseHache: json['motDePasseHache'] as String,
      resterConnecte: json['resterConnecte'] as bool? ?? false,
    );
  }
}