import 'package:flutter/material.dart';

import '../models/notification_envoi.dart';
import '../theme/app_theme.dart';
import '../utils/format_date.dart';
import '../widgets/puce_filtre.dart';

class NotificationsScreen extends StatefulWidget {
  const NotificationsScreen({super.key, required this.notifications});

  final List<NotificationEnvoi> notifications;

  @override
  State<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends State<NotificationsScreen> {
  bool _nonLuesSeulement = false;

  /// Indique dans quel groupe ranger une notification selon sa date.
  String _groupe(DateTime date) {
    final maintenant = DateTime.now();
    final aujourdhui = DateTime(
      maintenant.year,
      maintenant.month,
      maintenant.day,
    );
    final jour = DateTime(date.year, date.month, date.day);
    final ecart = aujourdhui.difference(jour).inDays;

    if (ecart <= 0) return "Aujourd'hui";
    if (ecart == 1) return 'Hier';
    return 'Anciennes';
  }

  void _toutMarquerLu() {
    setState(() {
      for (final notification in widget.notifications) {
        notification.lue = true;
      }
    });
  }

  List<Widget> _construireGroupes(List<NotificationEnvoi> liste) {
    final widgets = <Widget>[];

    for (final groupe in ["Aujourd'hui", 'Hier', 'Anciennes']) {
      final duGroupe = liste.where((n) => _groupe(n.date) == groupe).toList();
      if (duGroupe.isEmpty) continue;

      widgets.add(
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Text(groupe, style: Theme.of(context).textTheme.titleMedium),
        ),
      );

      for (final notification in duGroupe) {
        widgets.add(
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const Icon(
                Icons.local_shipping_outlined,
                color: CouleursTrackLog.orange,
              ),
              title: Text(notification.message),
              subtitle: Text(formaterDateHeure(notification.date)),
              trailing: notification.lue
                  ? null
                  : const Icon(
                      Icons.circle,
                      size: 10,
                      color: CouleursTrackLog.violet,
                    ),
              onTap: () {
                setState(() {
                  notification.lue = true;
                });
              },
            ),
          ),
        );
      }
    }

    return widgets;
  }

  @override
  Widget build(BuildContext context) {
    final nonLues = widget.notifications.where((n) => !n.lue).length;
    final affichees = _nonLuesSeulement
        ? widget.notifications.where((n) => !n.lue).toList()
        : widget.notifications;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: _toutMarquerLu,
            child: const Text(
              'Marquer comme lu',
              style: TextStyle(color: Colors.white),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            color: CouleursTrackLog.violet,
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
            child: Row(
              children: [
                PuceFiltre(
                  libelle: 'Toutes',
                  selectionne: !_nonLuesSeulement,
                  onTap: () => setState(() => _nonLuesSeulement = false),
                ),
                const SizedBox(width: 8),
                PuceFiltre(
                  libelle: 'Non lues ($nonLues)',
                  selectionne: _nonLuesSeulement,
                  onTap: () => setState(() => _nonLuesSeulement = true),
                ),
              ],
            ),
          ),
          Expanded(
            child: affichees.isEmpty
                ? const Center(
                    child: Text('Aucune notification pour le moment.'),
                  )
                : ListView(
                    padding: const EdgeInsets.all(16),
                    children: _construireGroupes(affichees),
                  ),
          ),
        ],
      ),
    );
  }
}
