import 'package:bookyourplace/core/widgets/byp_logo.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'BypSplashGate slides in on Android and unmounts after min duration',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: BypSplashGate(
            enabled: true,
            minDisplayDuration: Duration(milliseconds: 500),
            child: Scaffold(body: Text('Home Ready')),
          ),
        ),
      );

      expect(find.text('Home Ready'), findsOneWidget);
      expect(find.text('BookYourPlay'), findsOneWidget);

      await tester.pump(const Duration(milliseconds: 600));
      await tester.pumpAndSettle();

      expect(find.text('BookYourPlay'), findsNothing);
      expect(find.text('Home Ready'), findsOneWidget);
    },
  );

  testWidgets('BypSplashGate waits until auth hydration completes', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: BypSplashGate(
          enabled: true,
          isHydrating: true,
          minDisplayDuration: Duration(milliseconds: 400),
          child: Scaffold(body: Text('Home')),
        ),
      ),
    );

    await tester.pump(const Duration(milliseconds: 800));
    expect(find.text('BookYourPlay'), findsOneWidget);

    await tester.pumpWidget(
      const MaterialApp(
        home: BypSplashGate(
          enabled: true,
          isHydrating: false,
          minDisplayDuration: Duration(milliseconds: 400),
          child: Scaffold(body: Text('Home')),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('BookYourPlay'), findsNothing);
  });

  testWidgets('BypSplashGate skips overlay when disabled (non-Android)', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: BypSplashGate(
          enabled: false,
          child: Scaffold(body: Text('Home Direct')),
        ),
      ),
    );

    expect(find.text('BookYourPlay'), findsNothing);
    expect(find.text('Home Direct'), findsOneWidget);
  });

  testWidgets('BypSplashGate honors disableAnimations accessibility flag', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MediaQuery(
        data: MediaQueryData(disableAnimations: true),
        child: MaterialApp(
          home: BypSplashGate(
            enabled: true,
            minDisplayDuration: Duration(milliseconds: 300),
            child: Scaffold(body: Text('Home')),
          ),
        ),
      ),
    );

    expect(find.text('BookYourPlay'), findsOneWidget);
    await tester.pump(const Duration(milliseconds: 350));
    await tester.pump();
    expect(find.text('BookYourPlay'), findsNothing);
  });
}
