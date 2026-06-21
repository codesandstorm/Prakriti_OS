import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mitti_khata/app.dart';

void main() {
  testWidgets('Mitti Khata smoke test', (WidgetTester tester) async {
    // App boots without throwing
    await tester.pumpWidget(const MittiKhataApp());
    expect(find.byType(MaterialApp), findsWidgets);
  });
}
