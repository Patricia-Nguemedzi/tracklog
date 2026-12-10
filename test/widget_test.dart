import 'package:flutter_test/flutter_test.dart';
import 'package:tracklog/main.dart';

void main() {
   testWidgets('Mes envois affiche les deux colis', (tester) async {
    await tester.pumpWidget(const TrackLogApp());

    expect(find.text('Bienvenue sur TrackLog'), findsOneWidget);

    await tester.tap(find.text('Mes envois'));
    await tester.pumpAndSettle();

    
    expect(find.text('TRL-237-CA'), findsOneWidget);
    expect(find.text('TRL-198-CA'), findsOneWidget);
  });
}