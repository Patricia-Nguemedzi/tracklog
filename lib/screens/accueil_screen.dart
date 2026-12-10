import 'package:flutter/material.dart';

class AccueilScreen extends StatelessWidget {
  const AccueilScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('TrackLog')),
      body: const Padding(
        padding: EdgeInsets.all(16),
        child: Text('Bienvenue sur TrackLog'),
      ),
    );
  }
}