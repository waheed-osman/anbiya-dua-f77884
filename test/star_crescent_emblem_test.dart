import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:anbiya_dua/widgets/star_crescent_emblem.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  SharedPreferences.setMockInitialValues(<String, Object>{});
  testWidgets('StarCrescentEmblem renders without errors', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: StarCrescentEmblem(size: 40),
          ),
        ),
      ),
    );

    expect(find.byType(StarCrescentEmblem), findsOneWidget);
  });
}
