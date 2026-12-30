import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/app_constants.dart';
import '../../../core/errors/api_exception.dart';
import '../../../core/network/dio_client.dart';
import '../../../core/theme/byt_theme.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byp_logo.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../config/data/config_repository.dart';
import '../data/auth_repository.dart';

class LoginScreen extends ConsumerStatefulWidget {
  const LoginScreen({this.nextRoute, super.key});
  final String? nextRoute;

  @override
  ConsumerState<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends ConsumerState<LoginScreen> {
  bool _loading = false;
  String? _error;

  Future<void> _googleSignIn() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final user = await ref
          .read(authControllerProvider.notifier)
          .signInWithGoogle();
      if (!mounted || user == null) return;
      if (user.needsUsername) {
        context.go('/login/username');
      } else {
        final next = widget.nextRoute;
        context.go(next != null && next.startsWith('/') ? next : '/');
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final env = ref.watch(envConfigProvider);
    final cfg = ref.watch(platformConfigProvider).valueOrNull;
    final showGoogle =
        env.googleServerClientId.isNotEmpty ||
        ((cfg?.auth.googleEnabled ?? false) &&
            (cfg?.auth.googleWebClientId.isNotEmpty ?? false));
    return Scaffold(
      appBar: AppBar(title: const Text('Sign In')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            const Align(
              alignment: Alignment.centerLeft,
              child: BypLogoBadge(width: 68, height: 40, borderRadius: 10),
            ),
            const SizedBox(height: 16),
            Text(
              'Welcome to BookYourPlay',
              style: theme.textTheme.displayLarge,
            ),
            const SizedBox(height: 8),
            Text(
              'Sign in with Google to browse venues, verify your mobile number, and request bookings.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: BytColors.slate600,
              ),
            ),
            const SizedBox(height: 28),
            if (showGoogle)
              BytLimeButton(
                label: 'Continue with Google',
                isLoading: _loading,
                onPressed: _googleSignIn,
              )
            else
              const Card(
                color: BytColors.warningBg,
                child: Padding(
                  padding: EdgeInsets.all(14),
                  child: Text(
                    'Google Sign-In is not configured for this build.',
                    style: TextStyle(color: BytColors.warningFg),
                  ),
                ),
              ),
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: theme.colorScheme.error, fontSize: 13),
              ),
            ],
            const SizedBox(height: 14),
            Text(
              'You will be asked to verify your mobile number once before booking a spot.',
              style: theme.textTheme.bodySmall?.copyWith(
                color: BytColors.slate600,
              ),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 36),
            const Divider(),
            Center(
              child: TextButton(
                onPressed: () => context.push('/staff/login'),
                child: const Text('Venue Staff Sign In'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class LinkPhoneScreen extends ConsumerStatefulWidget {
  const LinkPhoneScreen({this.nextRoute, super.key});
  final String? nextRoute;

  @override
  ConsumerState<LinkPhoneScreen> createState() => _LinkPhoneScreenState();
}

class _LinkPhoneScreenState extends ConsumerState<LinkPhoneScreen> {
  final _phoneCtrl = TextEditingController();
  final _otpCtrl = TextEditingController();
  bool _otpSent = false;
  bool _loading = false;
  String? _error;
  String? _devOtpHint;
  String? _normalizedPhone;
  int _cooldown = 0;
  Timer? _timer;

  @override
  void dispose() {
    _phoneCtrl.dispose();
    _otpCtrl.dispose();
    _timer?.cancel();
    super.dispose();
  }

  void _startCooldown(int seconds) {
    _timer?.cancel();
    setState(() => _cooldown = seconds);
    _timer = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_cooldown <= 1) {
        t.cancel();
        if (mounted) setState(() => _cooldown = 0);
      } else {
        if (mounted) setState(() => _cooldown--);
      }
    });
  }

  Future<void> _sendOtp() async {
    final norm = PhoneValidator.normalizeIndian(_phoneCtrl.text);
    if (norm == null) {
      setState(() => _error = 'Enter a valid 10-digit Indian mobile number.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final res = await ref.read(authRepositoryProvider).requestOtp(norm);
      if (!mounted) return;
      setState(() {
        _otpSent = true;
        _normalizedPhone = norm;
        _devOtpHint = res.devOtp;
      });
      _startCooldown(res.cooldownSeconds);
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  Future<void> _verifyAndLink() async {
    final code = _otpCtrl.text.trim();
    if (!RegExp(r'^\d{6}$').hasMatch(code) || _normalizedPhone == null) {
      setState(() => _error = 'Enter the 6-digit OTP code.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .linkPhone(phoneE164: _normalizedPhone!, code: code);
      if (!mounted) return;
      final next = widget.nextRoute;
      context.go(next != null && next.startsWith('/') ? next : '/');
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Verify Mobile Number')),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Text(
              'Link your mobile number',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(
              'Required for Cashfree UPI checkout and venue contact before your match.',
              style: theme.textTheme.bodyMedium?.copyWith(
                color: BytColors.slate600,
              ),
            ),
            const SizedBox(height: 24),
            TextField(
              controller: _phoneCtrl,
              enabled: !_otpSent && !_loading,
              keyboardType: TextInputType.phone,
              autofillHints: const [AutofillHints.telephoneNumber],
              decoration: const InputDecoration(
                labelText: 'Mobile number',
                prefixText: '+91 ',
                hintText: '9876543210',
              ),
            ),
            if (_otpSent) ...[
              const SizedBox(height: 16),
              TextField(
                controller: _otpCtrl,
                enabled: !_loading,
                keyboardType: TextInputType.number,
                maxLength: 6,
                autofillHints: const [AutofillHints.oneTimeCode],
                decoration: const InputDecoration(
                  labelText: '6-digit OTP',
                  counterText: '',
                ),
              ),
              if (_devOtpHint != null) ...[
                const SizedBox(height: 8),
                Text(
                  'Dev mock OTP: $_devOtpHint',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: BytColors.lime700,
                  ),
                ),
              ],
            ],
            if (_error != null) ...[
              const SizedBox(height: 12),
              Text(
                _error!,
                style: TextStyle(color: theme.colorScheme.error, fontSize: 13),
              ),
            ],
            const SizedBox(height: 20),
            BytLimeButton(
              label: _otpSent ? 'Verify & Link Number' : 'Send OTP',
              isLoading: _loading,
              onPressed: _otpSent ? _verifyAndLink : _sendOtp,
            ),
            if (_otpSent) ...[
              const SizedBox(height: 10),
              TextButton(
                onPressed: _cooldown > 0 || _loading ? null : _sendOtp,
                child: Text(
                  _cooldown > 0 ? 'Resend OTP in ${_cooldown}s' : 'Resend OTP',
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}

class UsernameSetupScreen extends ConsumerStatefulWidget {
  const UsernameSetupScreen({super.key});

  @override
  ConsumerState<UsernameSetupScreen> createState() =>
      _UsernameSetupScreenState();
}

class _UsernameSetupScreenState extends ConsumerState<UsernameSetupScreen> {
  final _nameCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _nameCtrl.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final name = _nameCtrl.text.trim();
    if (name.length < 2) {
      setState(() => _error = 'Enter at least 2 characters.');
      return;
    }
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref.read(authControllerProvider.notifier).updateUsername(name);
      if (mounted) context.go('/');
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Complete Profile')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              'What should venues call you?',
              style: theme.textTheme.headlineMedium,
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _nameCtrl,
              decoration: const InputDecoration(
                labelText: 'Display name',
                hintText: 'e.g. Rahul Sharma',
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 10),
              Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            ],
            const SizedBox(height: 20),
            BytLimeButton(
              label: 'Save & Continue',
              isLoading: _loading,
              onPressed: _save,
            ),
          ],
        ),
      ),
    );
  }
}

class StaffLoginScreen extends ConsumerStatefulWidget {
  const StaffLoginScreen({super.key});

  @override
  ConsumerState<StaffLoginScreen> createState() => _StaffLoginScreenState();
}

class _StaffLoginScreenState extends ConsumerState<StaffLoginScreen> {
  final _emailCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _totpCtrl = TextEditingController();
  bool _loading = false;
  String? _error;

  @override
  void dispose() {
    _emailCtrl.dispose();
    _passCtrl.dispose();
    _totpCtrl.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await ref
          .read(authControllerProvider.notifier)
          .staffLogin(
            email: _emailCtrl.text.trim(),
            password: _passCtrl.text,
            totpCode: _totpCtrl.text.trim(),
          );
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Venue Staff Sign In')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text('Staff Operations', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 6),
          const Text(
            'Only assigned Venue Staff accounts may sign in on mobile.',
          ),
          const SizedBox(height: 20),
          TextField(
            controller: _emailCtrl,
            keyboardType: TextInputType.emailAddress,
            decoration: const InputDecoration(labelText: 'Staff email'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _passCtrl,
            obscureText: true,
            decoration: const InputDecoration(labelText: 'Password'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _totpCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'Authenticator code (if enabled)',
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 12),
            Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
          ],
          const SizedBox(height: 20),
          BytLimeButton(
            label: 'Sign In',
            isLoading: _loading,
            onPressed: _submit,
          ),
        ],
      ),
    );
  }
}

class WebPortalOnlyScreen extends ConsumerWidget {
  const WebPortalOnlyScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.webPortalRedirectTitle)),
      body: EmptyStateView(
        icon: Icons.desktop_windows_rounded,
        title: AppStrings.webPortalRedirectTitle,
        subtitle: AppStrings.webPortalRedirectBody,
        action: BytLimeButton(
          label: 'Back to Discovery',
          onPressed: () {
            ref.read(authControllerProvider.notifier).returnToGuest();
            context.go('/');
          },
        ),
      ),
    );
  }
}

class DeleteAccountScreen extends ConsumerStatefulWidget {
  const DeleteAccountScreen({super.key});

  @override
  ConsumerState<DeleteAccountScreen> createState() =>
      _DeleteAccountScreenState();
}

class _DeleteAccountScreenState extends ConsumerState<DeleteAccountScreen> {
  bool _loading = false;
  String? _error;
  List<Map<String, dynamic>> _blocking = const [];

  Future<void> _confirmDelete() async {
    setState(() {
      _loading = true;
      _error = null;
      _blocking = const [];
    });
    try {
      await ref.read(authControllerProvider.notifier).deleteAccount();
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Account deleted and personal data anonymized.'),
          ),
        );
        context.go('/');
      }
    } on ConflictException catch (e) {
      if (mounted) {
        setState(() {
          _error = e.message;
          _blocking = e.blockingBookings;
        });
      }
    } on ApiException catch (e) {
      if (mounted) setState(() => _error = e.message);
    } finally {
      if (mounted) setState(() => _loading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: const Text('Delete Account')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Text(
            'Permanent account deletion',
            style: theme.textTheme.headlineMedium,
          ),
          const SizedBox(height: 10),
          const Text(
            'Your mobile number, display name, sessions, and device tokens will be removed/anonymized. Historical financial & audit records are retained where legally required.',
          ),
          const SizedBox(height: 16),
          if (_error != null) ...[
            Card(
              color: BytColors.dangerBg,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Text(
                  _error!,
                  style: const TextStyle(color: BytColors.dangerFg),
                ),
              ),
            ),
            for (final b in _blocking)
              ListTile(
                leading: const Icon(Icons.event_busy_rounded),
                title: Text('${b['bookingCode'] ?? 'Booking'}'),
                subtitle: Text('Status: ${b['status']}'),
              ),
            const SizedBox(height: 12),
          ],
          FilledButton(
            onPressed: _loading ? null : _confirmDelete,
            style: FilledButton.styleFrom(
              backgroundColor: BytColors.dangerFg,
              foregroundColor: Colors.white,
              minimumSize: const Size.fromHeight(50),
            ),
            child: _loading
                ? const CircularProgressIndicator(color: Colors.white)
                : const Text('Permanently Delete Account'),
          ),
        ],
      ),
    );
  }
}
