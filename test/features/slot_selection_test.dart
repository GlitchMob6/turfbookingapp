import 'package:bookyourplace/features/booking/domain/booking_models.dart';
import 'package:bookyourplace/features/venue_detail/domain/slot_selection.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('formatSlotBlockLabel', () {
    test('formats 1-hour blocks as 6:00am to 7:00am style', () {
      expect(
        formatSlotBlockLabel(
          DateTime(2026, 12, 27, 5, 0),
          DateTime(2026, 12, 27, 6, 0),
        ),
        '5:00am to 6:00am',
      );
      expect(
        formatSlotBlockLabel(
          DateTime(2026, 12, 27, 11, 0),
          DateTime(2026, 12, 27, 12, 0),
        ),
        '11:00am to 12:00pm',
      );
      expect(
        formatSlotBlockLabel(
          DateTime(2026, 12, 27, 23, 0),
          DateTime(2026, 12, 28, 0, 0),
        ),
        '11:00pm to 12:00am',
      );
      expect(
        formatSlotBlockLabel(
          DateTime(2026, 12, 28, 0, 0),
          DateTime(2026, 12, 28, 1, 0),
        ),
        '12:00am to 1:00am',
      );
    });

    test('formats sub-hour venues consistently', () {
      expect(
        formatSlotBlockLabel(
          DateTime(2026, 12, 27, 14, 0),
          DateTime(2026, 12, 27, 14, 30),
        ),
        '2:00pm to 2:30pm',
      );
    });
  });

  group('slot selection (1-hr continuous schedule, default 1 slot)', () {
    List<SlotStatus> open20() => List.filled(20, SlotStatus.available);

    test('defaults to 1 slot on first tap for 1-hr venues', () {
      final bounds = resolveSlotBounds(
        slotStepMinutes: 60,
        minBookingMinutes: 60,
        maxBookingMinutes: 360,
      );
      expect(bounds.minSlots, 1);
      expect(bounds.maxSlots, 6);
      expect(formatStepLabel(60), '1h');

      final picked = computeNextSlotSelection(
        statuses: open20(),
        current: null,
        tappedIdx: 1, // 6–7
        minSlots: bounds.minSlots,
        maxSlots: bounds.maxSlots,
      );
      expect(picked, const SlotRange(startIdx: 1, endIdx: 1));
      expect(picked!.count, 1);
    });

    test('booking 6–8 selects indices 1..2 while leaving 8–9 open', () {
      final statuses = open20();
      final first = computeNextSlotSelection(
        statuses: statuses,
        current: null,
        tappedIdx: 1, // 6–7
        minSlots: 1,
        maxSlots: 6,
      );
      final twoHours = computeNextSlotSelection(
        statuses: statuses,
        current: first,
        tappedIdx: 2, // 7–8
        minSlots: 1,
        maxSlots: 6,
      );
      expect(twoHours, const SlotRange(startIdx: 1, endIdx: 2));
      expect(twoHours!.contains(3), isFalse); // 8–9 stays free

      // Simulate 6–8 booked, verify 8–9 (index 3) is still selectable
      statuses[1] = SlotStatus.booked;
      statuses[2] = SlotStatus.booked;
      final nextCustomer = computeNextSlotSelection(
        statuses: statuses,
        current: null,
        tappedIdx: 3, // 8–9
        minSlots: 1,
        maxSlots: 6,
      );
      expect(nextCustomer, const SlotRange(startIdx: 3, endIdx: 3));
    });

    test('adjustSlotSelection blocks expanding into booked slot and respects min/max', () {
      final statuses = open20();
      statuses[3] = SlotStatus.pendingApproval; // 8–9 held

      const current = SlotRange(startIdx: 1, endIdx: 2); // 6–8
      expect(
        adjustSlotSelection(
          statuses: statuses,
          current: current,
          deltaSlots: 1,
          minSlots: 1,
          maxSlots: 6,
        ),
        current, // cannot extend into 8–9
      );
      expect(
        adjustSlotSelection(
          statuses: statuses,
          current: current,
          deltaSlots: -1,
          minSlots: 1,
          maxSlots: 6,
        ),
        const SlotRange(startIdx: 1, endIdx: 1),
      );
    });
  });
}
