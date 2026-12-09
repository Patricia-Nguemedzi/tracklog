import 'package:flutter/material.dart';
import 'screens/mes_envois_screen.dart';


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
      home: const MesEnvoisScreen(),
    );
  }
}
