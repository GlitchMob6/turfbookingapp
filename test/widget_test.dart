import 'package:bookyourplace/core/theme/byt_theme.dart';
import 'package:bookyourplace/core/widgets/byt_widgets.dart';
import 'package:bookyourplace/features/booking/presentation/booking_request_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('PostpaidBreakdownCard deducts reservation fee from total', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: BytTheme.light(),
        home: const Scaffold(
          body: PostpaidBreakdownCard(
            totalPaise: 100000, // ₹1,000
            feePaise: 20000, // ₹200
          ),
        ),
      ),
    );

    expect(find.text('₹1,000'), findsOneWidget);
    expect(find.text('− ₹200'), findsOneWidget);
    expect(find.text('₹800'), findsOneWidget);
  });

  testWidgets('BytLimeButton strictly uses dark navy text on electric lime', (
    tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: BytTheme.light(),
        home: Scaffold(
          body: BytLimeButton(label: 'Request Booking', onPressed: () {}),
        ),
      ),
    );

    final btn = tester.widget<FilledButton>(find.byType(FilledButton));
    final fg = btn.style?.foregroundColor?.resolve({});
    final bg = btn.style?.backgroundColor?.resolve({});
    expect(fg, BytColors.navy900);
    expect(bg, BytColors.lime500);
  });
}
