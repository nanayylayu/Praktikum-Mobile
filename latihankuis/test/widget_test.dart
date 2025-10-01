import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:latihankuis/main.dart';

void main() {
  testWidgets('Landing Page basic render test', (WidgetTester tester) async {
    // Build our CarLandingPage and trigger a frame.
    await tester.pumpWidget(const MyApp());

    // Pastikan teks utama muncul
    expect(find.text('Find Your\nDream Car'), findsOneWidget);

    // Pastikan tombol Read More ada
    expect(find.text('Read More'), findsOneWidget);

    // Pastikan ada icon mobil
    expect(find.byIcon(Icons.directions_car), findsOneWidget);
  });
}
