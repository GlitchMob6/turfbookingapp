import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/api_exception.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../booking/data/booking_repository.dart';
import '../../booking/domain/booking_models.dart';

class ReceiptScreen extends ConsumerStatefulWidget {
  const ReceiptScreen({required this.bookingId, super.key});
  final String bookingId;

  @override
  ConsumerState<ReceiptScreen> createState() => _ReceiptScreenState();
}

class _ReceiptScreenState extends ConsumerState<ReceiptScreen> {
  DigitalReceipt? _receipt;
  bool _loading = true;
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final r = await ref
          .read(bookingRepositoryProvider)
          .fetchReceipt(widget.bookingId);
      if (mounted) setState(() => _receipt = r);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _acknowledge() async {
    setState(() => _busy = true);
    try {
      final r = await ref
          .read(bookingRepositoryProvider)
          .acknowledgeReceipt(widget.bookingId);
      if (mounted) setState(() => _receipt = r);
    } on ApiException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context)
            .showSnackBar(SnackBar(content: Text(e.message)));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _openDisputeSheet() async {
    final descCtrl = TextEditingController();
    var category = 'AMOUNT_MISMATCH';
    final submitted = await showModalBottomSheet<bool>(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => StatefulBuilder(
        builder: (ctx, setSheetState) => Padding(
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
                'Report a problem',
                style: Theme.of(ctx).textTheme.titleLarge,
              ),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                initialValue: category,
                items: const [
                  DropdownMenuItem(
                    value: 'AMOUNT_MISMATCH',
                    child: Text('Amount mismatch'),
                  ),
                  DropdownMenuItem(
                    value: 'RECEIPT_ERROR',
                    child: Text('Receipt error'),
                  ),
                  DropdownMenuItem(
                    value: 'REFUND_ISSUE',
                    child: Text('Refund issue'),
                  ),
                  DropdownMenuItem(value: 'OTHER', child: Text('Other')),
                ],
                onChanged: (v) => setSheetState(() => category = v ?? category),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: descCtrl,
                maxLines: 3,
                decoration: const InputDecoration(
                  labelText: 'Describe the discrepancy (min 10 chars)',
                ),
              ),
              const SizedBox(height: 14),
              FilledButton(
                onPressed: () => Navigator.pop(ctx, true),
                style: FilledButton.styleFrom(
                  backgroundColor: BytColors.disputeFg,
                  foregroundColor: Colors.white,
                ),
                child: const Text('Submit Dispute'),
              ),
            ],
          ),
        ),
      ),
    );
    if (submitted == true) {
      setState(() => _busy = true);
      try {
        await ref
            .read(bookingRepositoryProvider)
            .openDispute(
              bookingId: widget.bookingId,
              category: category,
              description: descCtrl.text,
            );
        await _load();
      } on ApiException catch (e) {
        if (mounted) {
          ScaffoldMessenger.of(context)
              .showSnackBar(SnackBar(content: Text(e.message)));
        }
      } finally {
        if (mounted) setState(() => _busy = false);
      }
    }
    descCtrl.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_loading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_receipt == null) {
      return Scaffold(
        appBar: AppBar(title: const Text('Digital Receipt')),
        body: ErrorRetryView(
          message: _error ?? 'Receipt not issued yet.',
          onRetry: _load,
        ),
      );
    }
    final r = _receipt!;
    Widget line(String k, String v) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(k),
          Text(
            v,
            style: const TextStyle(
              fontWeight: FontWeight.w700,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ],
      ),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('Digital Receipt')),
      body: RefreshIndicator(
        onRefresh: _load,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      r.bookingCode,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 10),
                    line(
                      'Original total',
                      MoneyFormatter.formatPaise(r.totalPaise),
                    ),
                    line(
                      'Reservation fee deducted',
                      '− ${MoneyFormatter.formatPaise(r.reservationFeePaise)}',
                    ),
                    line(
                      'Remaining due',
                      MoneyFormatter.formatPaise(r.remainingDuePaise),
                    ),
                    const Divider(),
                    line(
                      'Actual collected (${r.collectionMethod})',
                      MoneyFormatter.formatPaise(r.actualCollectedPaise),
                    ),
                    if (r.variancePaise != 0) ...[
                      line(
                        'Variance',
                        MoneyFormatter.formatPaise(r.variancePaise),
                      ),
                      if (r.varianceReason != null)
                        Text(
                          'Reason: ${r.varianceReason}',
                          style: const TextStyle(
                            fontSize: 12,
                            color: BytColors.slate600,
                          ),
                        ),
                    ],
                  ],
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (r.customerAckStatus == 'PENDING') ...[
              BytLimeButton(
                label: 'Everything correct',
                icon: Icons.check_rounded,
                isLoading: _busy,
                onPressed: _acknowledge,
              ),
              const SizedBox(height: 10),
              OutlinedButton.icon(
                onPressed: _busy ? null : _openDisputeSheet,
                icon: const Icon(Icons.report_problem_outlined),
                label: const Text('Report a problem'),
                style: OutlinedButton.styleFrom(
                  foregroundColor: BytColors.disputeFg,
                ),
              ),
            ] else
              StatusPill(
                label: r.customerAckStatus == 'DISPUTED'
                    ? 'Dispute opened — under review'
                    : 'Receipt confirmed',
                icon: r.customerAckStatus == 'DISPUTED'
                    ? Icons.report_problem_outlined
                    : Icons.verified_rounded,
                background: r.customerAckStatus == 'DISPUTED'
                    ? BytColors.disputeBg
                    : BytColors.successBg,
                foreground: r.customerAckStatus == 'DISPUTED'
                    ? BytColors.disputeFg
                    : BytColors.successFg,
              ),
          ],
        ),
      ),
    );
  }
}

class VerifiedReviewScreen extends ConsumerStatefulWidget {
  const VerifiedReviewScreen({required this.bookingId, super.key});
  final String bookingId;

  @override
  ConsumerState<VerifiedReviewScreen> createState() =>
      _VerifiedReviewScreenState();
}

class _VerifiedReviewScreenState extends ConsumerState<VerifiedReviewScreen> {
  int _rating = 5;
  final _commentCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _commentCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref
          .read(bookingRepositoryProvider)
          .submitReview(
            bookingId: widget.bookingId,
            rating: _rating,
            comment: _commentCtrl.text,
          );
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Thanks for your verified review!')),
        );
        Navigator.pop(context);
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Verified Review')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Rate your match experience',
            style: Theme.of(context).textTheme.headlineMedium,
          ),
          const SizedBox(height: 12),
          Row(
            children: List.generate(5, (i) {
              final star = i + 1;
              return IconButton(
                iconSize: 36,
                onPressed: () => setState(() => _rating = star),
                icon: Icon(
                  star <= _rating
                      ? Icons.star_rounded
                      : Icons.star_border_rounded,
                  color: BytColors.lime600,
                ),
              );
            }),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _commentCtrl,
            maxLines: 4,
            maxLength: 1000,
            decoration: const InputDecoration(
              labelText: 'Share details about pitch, lighting, or service',
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(
              _error!,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          ],
          const SizedBox(height: 16),
          BytLimeButton(
            label: 'Submit Verified Review',
            isLoading: _loading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}
