import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../core/errors/api_exception.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../data/staff_repository.dart';

class StaffQrScannerScreen extends ConsumerStatefulWidget {
  const StaffQrScannerScreen({super.key});

  @override
  ConsumerState<StaffQrScannerScreen> createState() =>
      _StaffQrScannerScreenState();
}

class _StaffQrScannerScreenState extends ConsumerState<StaffQrScannerScreen> {
  final _scannerCtrl = MobileScannerController();
  bool _handling = false;
  String? _error;

  @override
  void dispose() {
    _scannerCtrl.dispose();
    super.dispose();
  }

  Future<void> _handleInput(String raw) async {
    if (_handling) return;
    final parsed = QrPayloadParser.parse(raw);
    if (parsed.bookingCode == null) {
      HapticFeedback.heavyImpact();
      setState(
        () => _error = 'Unrecognized QR code. Expected BYT booking pass.',
      );
      return;
    }
    setState(() {
      _handling = true;
      _error = null;
    });
    try {
      final result = await ref
          .read(staffRepositoryProvider)
          .lookupByRawInput(raw);
      HapticFeedback.mediumImpact();
      if (!mounted) return;
      context.pushReplacement(
        '/staff/bookings/${result.booking.id}',
        extra: result.booking,
      );
    } on ApiException catch (e) {
      HapticFeedback.heavyImpact();
      if (mounted) {
        setState(() {
          _error = e.message;
          _handling = false;
        });
      }
    }
  }

  Future<void> _openManualSheet() async {
    final ctrl = TextEditingController();
    final code = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(
          20,
          20,
          20,
          MediaQuery.of(ctx).viewInsets.bottom + 20,
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'Manual Booking Code',
              style: Theme.of(ctx).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            TextField(
              controller: ctrl,
              textCapitalization: TextCapitalization.characters,
              decoration: const InputDecoration(
                labelText: 'Booking code',
                hintText: 'e.g. BYT-261226-X9K2',
              ),
            ),
            const SizedBox(height: 14),
            BytLimeButton(
              label: 'Find Booking',
              onPressed: () => Navigator.pop(ctx, ctrl.text.trim()),
            ),
          ],
        ),
      ),
    );
    ctrl.dispose();
    if (code != null && code.isNotEmpty) {
      await _handleInput(code);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Scan Booking QR'),
        actions: [
          IconButton(
            tooltip: 'Toggle Torch',
            icon: const Icon(Icons.flash_on_rounded),
            onPressed: () => _scannerCtrl.toggleTorch(),
          ),
        ],
      ),
      body: Stack(
        children: [
          MobileScanner(
            controller: _scannerCtrl,
            onDetect: (capture) {
              final value = capture.barcodes.firstOrNull?.rawValue;
              if (value != null && value.isNotEmpty) {
                _handleInput(value);
              }
            },
          ),
          Center(
            child: Container(
              width: 240,
              height: 240,
              decoration: BoxDecoration(
                border: Border.all(color: BytColors.lime400, width: 3),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              padding: const EdgeInsets.all(20),
              color: BytColors.navy950.withValues(alpha: 0.85),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    if (_error != null) ...[
                      Text(
                        _error!,
                        style: const TextStyle(
                          color: Color(0xFFFDA4AF),
                          fontSize: 13,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 10),
                    ],
                    if (_handling)
                      const Center(
                        child: CircularProgressIndicator(
                          color: BytColors.lime400,
                        ),
                      )
                    else
                      BytLimeButton(
                        label: 'Enter Booking Code Manually',
                        icon: Icons.keyboard_rounded,
                        onPressed: _openManualSheet,
                      ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
