import 'package:bookyourplace/core/theme/byt_theme.dart';
import 'package:bookyourplace/features/staff/presentation/staff_screens.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'CompleteCollectionSheet requires mandatory variance reason when amount differs',
    (tester) async {
      ({int collectedPaise, String method, String reason})? result;

      await tester.pumpWidget(
        MaterialApp(
          theme: BytTheme.light(),
          home: Scaffold(
            body: Builder(
              builder: (context) => ElevatedButton(
                onPressed: () async {
                  result =
                      await showModalBottomSheet<
                        ({int collectedPaise, String method, String reason})
                      >(
                        context: context,
                        isScrollControlled: true,
                        builder: (_) => const CompleteCollectionSheet(
                          expectedRemainingPaise: 80000, // ₹800
                        ),
                      );
                },
                child: const Text('Open'),
              ),
            ),
          ),
        ),
      );

      await tester.tap(find.text('Open'));
      await tester.pumpAndSettle();

      // Initially matches ₹800 -> variance reason field hidden
      expect(find.text('Variance reason (mandatory)'), findsNothing);

      // Change collected amount to ₹750 -> variance reason field appears
      await tester.enterText(find.byType(TextField).first, '750');
      await tester.pumpAndSettle();
      expect(find.text('Variance reason (mandatory)'), findsOneWidget);

      // Submitting without reason shows validation error and keeps sheet open
      await tester.tap(find.text('Complete & Issue Receipt'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Reason is required'), findsOneWidget);
      expect(result, isNull);

      // Enter valid reason -> succeeds with 75000 paise
      await tester.enterText(
        find.byType(TextField).at(1),
        'Floodlight issue discount',
      );
      await tester.tap(find.text('Complete & Issue Receipt'));
      await tester.pumpAndSettle();

      expect(result?.collectedPaise, 75000);
      expect(result?.reason, 'Floodlight issue discount');
    },
  );
}
