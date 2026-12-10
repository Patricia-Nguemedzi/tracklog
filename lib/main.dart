import 'package:flutter/material.dart';
import 'screens/mes_envois_screen.dart';
import 'screens/accueil_screen.dart';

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

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _ongletActif,
        children: const [
          AccueilScreen(),
          MesEnvoisScreen(),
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