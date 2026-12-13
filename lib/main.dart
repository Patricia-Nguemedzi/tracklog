import 'package:flutter/material.dart';

import 'screens/mes_envois_screen.dart';
import 'screens/accueil_screen.dart';
import 'models/envoi.dart';
import 'screens/notifications_screen.dart';
import 'screens/profil_screen.dart';
import 'screens/details_envoi_screen.dart';
import 'screens/scanner_screen.dart';
import 'theme/app_theme.dart';
import 'screens/nouvel_envoi_screen.dart';
import 'services/envoi_service.dart';
import 'models/notification_envoi.dart';
import 'services/stockage_service.dart';
import 'models/compte.dart';
import 'screens/connexion_screen.dart';
import 'services/compte_service.dart';

void main() {
  runApp(const TrackLogApp());
}

class TrackLogApp extends StatelessWidget {
  const TrackLogApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'tracklog',
      theme: construireTheme(),
      home: const RacineTrackLog(),
    );
  }
}

/// Choisit l'écran de départ : chargement, connexion ou application.
class RacineTrackLog extends StatefulWidget {
  const RacineTrackLog({super.key});

  @override
  State<RacineTrackLog> createState() => _RacineTrackLogState();
}

class _RacineTrackLogState extends State<RacineTrackLog> {
  bool _chargement = true;
  bool _connecte = false;
  Compte? _compte;

  @override
  void initState() {
    super.initState();
    _chargerSession();
  }

  /// Relit le compte enregistré et ouvre la session si elle a été conservée.
  Future<void> _chargerSession() async {
    final compte = await chargerCompte();
    if (!mounted) return;

    setState(() {
      _compte = compte;
      _connecte = compte?.resterConnecte ?? false;
      _chargement = false;
    });
  }

  /// Ferme la session : la prochaine ouverture repassera par la connexion.
  Future<void> _deconnecter() async {
    final compte = _compte;
    if (compte == null) return;

    final deconnecte = compte.copieAvec(resterConnecte: false);
    await sauvegarderCompte(deconnecte);

    if (!mounted) return;
    setState(() {
      _compte = deconnecte;
      _connecte = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    if (_chargement) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    if (_connecte) {
  return NavigationTrackLog(compte: _compte!, onDeconnexion: _deconnecter);
}

    return ConnexionScreen(
      compte: _compte,
      onConnexion: (compte) {
        setState(() {
          _compte = compte;
          _connecte = true;
        });
      },
    );
  }
}

class NavigationTrackLog extends StatefulWidget {
  const NavigationTrackLog({
    super.key,
    required this.compte,
    required this.onDeconnexion,
  });

  final Compte compte;
  final VoidCallback onDeconnexion;

  @override
  State<NavigationTrackLog> createState() => _NavigationTrackLogState();
}

class _NavigationTrackLogState extends State<NavigationTrackLog> {
  int _ongletActif = 0;
  bool _confirmationsActivees = true;

  final List<NotificationEnvoi> _notifications = [
    NotificationEnvoi(
      message: 'Colis TRL-237-CA pris en charge à Toronto.',
      date: DateTime.now().subtract(const Duration(days: 1)),
    ),
    NotificationEnvoi(
      message: 'Livraison TRL-198-CA effectuée avec succès.',
      date: DateTime.now().subtract(const Duration(days: 3)),
      lue: true,
    ),
  ];
  final List<Envoi> _envois = [
    Envoi(
      numeroSuivi: 'TRL-237-CA',
      villeDepart: 'Toronto',
      villeDestination: 'Montréal',
      statut: 'En transit',
      expediteur: 'Camille Roy',
      destinataire: 'Alex Martin',
      adresseDepart: '100 rue du Colis',
      adresseDestination: '200 avenue du Transit',
      poidsKg: 2.5,
      optionLivraison: 'Express',
      dateLivraison: DateTime(2026, 12, 12, 18, 30),
    ),

    Envoi(
      numeroSuivi: 'TRL-198-CA',
      villeDepart: 'Ottawa',
      villeDestination: 'Toronto',
      statut: 'Livré',
      expediteur: 'Samira Diallo',
      destinataire: 'Julien Morin',
      adresseDepart: '300 rue du Départ',
      adresseDestination: '400 avenue des Envois',
      poidsKg: 1.2,
      optionLivraison: 'Standard',
      dateLivraison: DateTime(2026, 12, 9, 16, 45),
    ),
  ];

  @override
  void initState() {
    super.initState();
    _chargerEnvois();
  }

  /// Relit les envois enregistrés lors de la dernière utilisation.
  Future<void> _chargerEnvois() async {
    final enregistres = await chargerEnvois();
    if (!mounted || enregistres == null) return;

    setState(() {
      _envois
        ..clear()
        ..addAll(enregistres);
    });
  }

  /// Enregistre la liste des envois dans le fichier local.
  void _enregistrer() {
    sauvegarderEnvois(_envois);
  }

  /// Ouvre les détails d'un envoi, puis applique la modification éventuelle.
  Future<void> _ouvrirDetails(Envoi envoi) async {
    final envoiModifie = await Navigator.of(context).push<Envoi>(
      MaterialPageRoute<Envoi>(
        builder: (context) => DetailsEnvoiScreen(
          envoi: envoi,
          onSupprimer: () {
            setState(() {
              _envois.remove(envoi);
            });
            _enregistrer();
          },
        ),
      ),
    );

    if (!mounted || envoiModifie == null) return;

    final index = _envois.indexOf(envoi);
    if (index == -1) return;

    setState(() {
      _envois[index] = envoiModifie;
    });
    _enregistrer();
  }

  Future<void> _ouvrirScanner() async {
    final envoi = await Navigator.of(context).push<Envoi>(
      MaterialPageRoute<Envoi>(
        builder: (context) => ScannerScreen(envois: _envois),
      ),
    );

    if (!mounted || envoi == null) return;
    await _ouvrirDetails(envoi);
  }

  /// Cherche un colis par son numéro. Renvoie vrai s'il existe.
  bool _rechercherColis(String valeur) {
    final code = valeur.trim().toUpperCase();

    for (final envoi in _envois) {
      if (envoi.numeroSuivi.toUpperCase() == code) {
        _ouvrirDetails(envoi);
        return true;
      }
    }
    return false;
  }

  Future<void> _ouvrirNouvelEnvoi() async {
    final nouvelEnvoi = await Navigator.of(context).push<Envoi>(
      MaterialPageRoute<Envoi>(
        builder: (context) =>
            NouvelEnvoiScreen(numeroSuivi: genererNumeroSuivi(_envois)),
      ),
    );

    if (!mounted || nouvelEnvoi == null) return;

    setState(() {
      _envois.add(nouvelEnvoi);
      if (_confirmationsActivees) {
        _notifications.insert(
          0,
          NotificationEnvoi(
            message: 'Envoi ${nouvelEnvoi.numeroSuivi} ajouté.',
            date: DateTime.now(),
          ),
        );
      }
    });
    _enregistrer();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _ongletActif,
        children: [
          AccueilScreen(
            envois: _envois,
            onOuvrirScanner: _ouvrirScanner,
            onRechercherColis: _rechercherColis,
            nomUtilisateur: widget.compte.nom,
            onOuvrirNotifications: () {
              Navigator.of(context).push<void>(
                MaterialPageRoute<void>(
                  builder: (context) =>
                      NotificationsScreen(notifications: _notifications),
                ),
              );
            },
            onOuvrirNouvelEnvoi: _ouvrirNouvelEnvoi,
          ),
          MesEnvoisScreen(
            envois: _envois,
            onEnvoiAjoute: (envoi) {
              setState(() {
                if (_confirmationsActivees) {
                  _notifications.insert(
                    0,
                    NotificationEnvoi(
                      message: 'Envoi ${envoi.numeroSuivi} ajouté.',
                      date: DateTime.now(),
                    ),
                  );
                }
              });
              _enregistrer();
            },
            onEnvoisModifies: () {
              setState(() {});
              _enregistrer();
            },
          ),
          ProfilScreen(
            confirmationsActivees: _confirmationsActivees,
            nom: widget.compte.nom,
            email: widget.compte.email,
            onDeconnexion: widget.onDeconnexion,
            onConfirmationsChangees: (activees) {
              setState(() {
                _confirmationsActivees = activees;
              });
            },
          ),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _ongletActif,
        onDestinationSelected: (index) {
          setState(() {
            _ongletActif = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Accueil',
          ),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Mes envois',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }
}
