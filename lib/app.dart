import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'core/router/app_router.dart';
import 'core/storage/app_prefs.dart';
import 'core/theme/byt_theme.dart';

class BookyourplaceApp extends ConsumerWidget {
  const BookyourplaceApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final themeMode = ref.watch(themeModeProvider);

    return MaterialApp.router(
      title: 'Bookyourplace',
      debugShowCheckedModeBanner: false,
      theme: BytTheme.light(),
      darkTheme: BytTheme.dark(),
      themeMode: themeMode,
      routerConfig: router,
    );
  }
}
