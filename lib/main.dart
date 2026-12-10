import 'package:flutter/material.dart';
import 'screens/mes_envois_screen.dart';
import 'screens/accueil_screen.dart';
import 'models/envoi.dart';
import 'screens/notifications_screen.dart';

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
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const NavigationTrackLog(),
    );
  }
}

class NavigationTrackLog extends StatefulWidget {
  const NavigationTrackLog({super.key});

  @override
  State<NavigationTrackLog> createState() => _NavigationTrackLogState();
}

class _NavigationTrackLogState extends State<NavigationTrackLog> {
  int _ongletActif = 0;

  final List<String> _notifications = [];
  final List<Envoi> _envois = [
    Envoi(
      numeroSuivi: 'TRL-237-CA',
      villeDepart: 'Toronto',
      villeDestination: 'Montréal',
      statut: 'En transit',
    ),
    Envoi(
      numeroSuivi: 'TRL-198-CA',
      villeDepart: 'Ottawa',
      villeDestination: 'Toronto',
      statut: 'Livré',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _ongletActif,
        children: [  
        AccueilScreen(
          envois: _envois,
          onOuvrirNotifications: () {
            Navigator.of(context).push<void>(
              MaterialPageRoute<void>(
                builder: (context) =>
                    NotificationsScreen(notifications: _notifications),
              ),
            );
          },
        ),
          MesEnvoisScreen(
            envois: _envois,
            onEnvoiAjoute: (envoi) {
              setState(() {
                 _notifications.insert(0, 'Envoi ${envoi.numeroSuivi} ajouté.');
  });
},
            onEnvoisModifies: () {
              setState(() {});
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
          NavigationDestination(icon: Icon(Icons.home), label: 'Accueil'),
          NavigationDestination(
            icon: Icon(Icons.inventory_2_outlined),
            label: 'Mes envois',
          ),
        ],
      ),
    );
  }
}