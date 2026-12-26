import '../../booking/domain/booking_models.dart';

/// Immutable inclusive range of selected slot indices (`[startIdx, endIdx]`).
class SlotRange {
  const SlotRange({required this.startIdx, required this.endIdx});

  final int startIdx;
  final int endIdx;

  int get count => endIdx - startIdx + 1;

  bool contains(int index) => index >= startIdx && index <= endIdx;

  @override
  bool operator ==(Object other) =>
      other is SlotRange &&
      other.startIdx == startIdx &&
      other.endIdx == endIdx;

  @override
  int get hashCode => Object.hash(startIdx, endIdx);
}

/// Formats a single slot block label.
///
/// For exact 1-hour blocks, returns compact hour ranges such as `5–6`, `6–7`,
/// `11–12`, `22–23`, `23–00`, `00–01`. For sub-hour or custom durations,
/// falls back to `HH:MM–HH:MM` so configurable venues remain unambiguous.
String formatSlotBlockLabel(DateTime startLocal, DateTime endLocal) {
  final diffMin = endLocal.difference(startLocal).inMinutes;
  if (diffMin == 60 && startLocal.minute == 0 && endLocal.minute == 0) {
    final s = startLocal.hour == 0 ? '00' : '${startLocal.hour}';
    final e = endLocal.hour == 0
        ? '00'
        : (startLocal.hour == 0 && endLocal.hour == 1)
        ? '01'
        : '${endLocal.hour}';
    return '$s–$e';
  }
  String fmtClock(DateTime dt) =>
      '${dt.hour}:${dt.minute.toString().padLeft(2, '0')}';
  return '${fmtClock(startLocal)}–${fmtClock(endLocal)}';
}

/// Formats a compact step label for the `±` duration stepper (`1h`, `30m`, etc.).
String formatStepLabel(int slotStepMinutes) {
  if (slotStepMinutes >= 60 && slotStepMinutes % 60 == 0) {
    return '${slotStepMinutes ~/ 60}h';
  }
  return '${slotStepMinutes}m';
}

/// Computes the minimum and maximum contiguous slot counts from venue policy.
({int minSlots, int maxSlots}) resolveSlotBounds({
  required int slotStepMinutes,
  required int minBookingMinutes,
  required int maxBookingMinutes,
}) {
  final step = slotStepMinutes > 0 ? slotStepMinutes : 60;
  final maxSlots = (maxBookingMinutes ~/ step).clamp(1, 24);
  final minSlots = (minBookingMinutes ~/ step).clamp(1, maxSlots);
  return (minSlots: minSlots, maxSlots: maxSlots);
}

bool _isRangeAvailable(List<SlotStatus> statuses, int from, int to) {
  if (from < 0 || to >= statuses.length || from > to) return false;
  for (var i = from; i <= to; i++) {
    if (statuses[i] != SlotStatus.available) return false;
  }
  return true;
}

SlotRange _pickFromStart(
  List<SlotStatus> statuses,
  int start,
  int defaultSlots,
) {
  var end = start;
  final desiredEnd = start + defaultSlots - 1;
  for (var i = start + 1; i <= desiredEnd && i < statuses.length; i++) {
    if (statuses[i] == SlotStatus.available) {
      end = i;
    } else {
      break;
    }
  }
  return SlotRange(startIdx: start, endIdx: end);
}

/// Handles tapping a slot block in inclusive block mode.
///
/// Default selection picks `minSlots` (which is **1 slot** when a venue uses
/// 1-hour slots with a 1-hour minimum booking duration).
SlotRange? computeNextSlotSelection({
  required List<SlotStatus> statuses,
  required SlotRange? current,
  required int tappedIdx,
  required int minSlots,
  required int maxSlots,
}) {
  if (tappedIdx < 0 || tappedIdx >= statuses.length) return current;
  if (statuses[tappedIdx] != SlotStatus.available) return current;

  final defaultSlots = minSlots.clamp(1, maxSlots);

  if (current == null) {
    return _pickFromStart(statuses, tappedIdx, defaultSlots);
  }
  if (tappedIdx == current.startIdx) {
    return null;
  }
  if (tappedIdx > current.startIdx) {
    final span = tappedIdx - current.startIdx + 1;
    if (span <= maxSlots &&
        _isRangeAvailable(statuses, current.startIdx, tappedIdx)) {
      return SlotRange(startIdx: current.startIdx, endIdx: tappedIdx);
    }
    return _pickFromStart(statuses, tappedIdx, defaultSlots);
  }
  // tappedIdx < current.startIdx
  final span = current.endIdx - tappedIdx + 1;
  if (span <= maxSlots &&
      _isRangeAvailable(statuses, tappedIdx, current.endIdx)) {
    return SlotRange(startIdx: tappedIdx, endIdx: current.endIdx);
  }
  return _pickFromStart(statuses, tappedIdx, defaultSlots);
}

/// Expands or shrinks the selected slot range by [deltaSlots].
SlotRange? adjustSlotSelection({
  required List<SlotStatus> statuses,
  required SlotRange? current,
  required int deltaSlots,
  required int minSlots,
  required int maxSlots,
}) {
  if (current == null) return null;
  final nextEnd = current.endIdx + deltaSlots;
  final nextSpan = nextEnd - current.startIdx + 1;
  if (nextSpan < minSlots || nextSpan > maxSlots) return current;
  if (nextEnd < 0 || nextEnd >= statuses.length) return current;
  if (deltaSlots > 0 &&
      !_isRangeAvailable(statuses, current.endIdx + 1, nextEnd)) {
    return current;
  }
  return SlotRange(startIdx: current.startIdx, endIdx: nextEnd);
}
