import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/storage/app_prefs.dart';
import '../../../core/utils/formatters.dart';
import '../../../core/widgets/byt_widgets.dart';
import '../../auth/data/auth_repository.dart';
import '../../auth/domain/auth_models.dart';
import '../../config/data/config_repository.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final auth = ref.watch(authControllerProvider);
    final themeMode = ref.watch(themeModeProvider);
    final config = ref.watch(platformConfigProvider).valueOrNull;
    final user = auth is AuthAuthenticated ? auth.user : null;

    return Scaffold(
      appBar: AppBar(title: const Text('Profile & Settings')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          if (user == null)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Sign in to Bookyourplace',
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Access your requests, QR passes, and receipts.',
                    ),
                    const SizedBox(height: 14),
                    BytLimeButton(
                      label: 'Sign In with Google',
                      onPressed: () => context.push('/login'),
                    ),
                    TextButton(
                      onPressed: () => context.push('/staff/login'),
                      child: const Text('Venue Staff Sign In'),
                    ),
                  ],
                ),
              ),
            )
          else
            Card(
              child: ListTile(
                leading: const CircleAvatar(child: Icon(Icons.person_rounded)),
                title: Text(user.username ?? 'Player'),
                subtitle: Text(
                  user.phoneE164 != null
                      ? PhoneValidator.mask(user.phoneE164!)
                      : user.email ?? '',
                ),
              ),
            ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(
              leading: const Icon(Icons.brightness_6_outlined),
              title: const Text('Appearance'),
              trailing: DropdownButton<ThemeMode>(
                value: themeMode,
                underline: const SizedBox.shrink(),
                items: const [
                  DropdownMenuItem(
                    value: ThemeMode.light,
                    child: Text('Light'),
                  ),
                  DropdownMenuItem(value: ThemeMode.dark, child: Text('Dark')),
                  DropdownMenuItem(
                    value: ThemeMode.system,
                    child: Text('System'),
                  ),
                ],
                onChanged: (m) {
                  if (m != null) {
                    ref.read(themeModeProvider.notifier).setMode(m);
                  }
                },
              ),
            ),
          ),
          if (config != null) ...[
            if (config.legal.privacyPolicyUrl.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.privacy_tip_outlined),
                title: const Text('Privacy Policy'),
                onTap: () => launchUrl(
                  Uri.parse(config.legal.privacyPolicyUrl),
                  mode: LaunchMode.externalApplication,
                ),
              ),
            if (config.legal.termsUrl.isNotEmpty)
              ListTile(
                leading: const Icon(Icons.description_outlined),
                title: const Text('Terms of Service'),
                onTap: () => launchUrl(
                  Uri.parse(config.legal.termsUrl),
                  mode: LaunchMode.externalApplication,
                ),
              ),
          ],
          if (user != null) ...[
            if (user.needsPhone || user.phoneE164 == null)
              ListTile(
                leading: const Icon(Icons.phone_android_rounded),
                title: const Text('Verify Mobile Number'),
                subtitle: const Text(
                  'Required for Cashfree UPI checkout & bookings',
                ),
                onTap: () => context.push('/login/phone?next=/profile'),
              ),
            const Divider(height: 24),
            ListTile(
              leading: const Icon(Icons.delete_outline_rounded),
              title: const Text('Delete Account'),
              onTap: () => context.push('/profile/delete-account'),
            ),
            ListTile(
              leading: const Icon(Icons.logout_rounded),
              title: const Text('Log Out'),
              onTap: () async {
                await ref.read(authControllerProvider.notifier).logout();
                if (context.mounted) context.go('/');
              },
            ),
          ],
        ],
      ),
    );
  }
}
