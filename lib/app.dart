import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/storage/app_prefs.dart';
import 'core/theme/byt_theme.dart';
import 'core/widgets/byp_logo.dart';
import 'features/auth/data/auth_repository.dart';
import 'features/auth/domain/auth_models.dart';

class BookyourplaceApp extends ConsumerWidget {
  const BookyourplaceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);
    final isHydrating = ref.watch(authControllerProvider) is AuthHydrating;

    return MaterialApp.router(
      title: 'BookYourPlay',
      debugShowCheckedModeBanner: false,
      theme: BytTheme.light(),
      darkTheme: BytTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
      builder: (context, child) => BypSplashGate(
        isHydrating: isHydrating,
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}
