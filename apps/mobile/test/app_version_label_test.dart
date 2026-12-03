import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_application_entrehuellas/app/app_version_label.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('Muestra la versión y compilación devueltas por Android', (
    tester,
  ) async {
    const channel = MethodChannel('entrehuellas/app-version');
    final messenger =
        TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger;
    messenger.setMockMethodCallHandler(channel, (call) async {
      expect(call.method, 'read');
      return {'version': '1.0.1', 'buildNumber': '7'};
    });
    addTearDown(() => messenger.setMockMethodCallHandler(channel, null));

    await tester.pumpWidget(
      const MaterialApp(home: Scaffold(body: AppVersionLabel())),
    );
    await tester.pumpAndSettle();

    expect(find.text('Versión 1.0.1 · Compilación 7'), findsOneWidget);
  });
}
