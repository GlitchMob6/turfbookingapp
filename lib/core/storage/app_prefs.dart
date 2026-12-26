import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppPrefs {
  static const _kThemeMode = 'byt_theme_mode';
  static const _kManualCity = 'byt_manual_city';

  Future<ThemeMode> readThemeMode() async {
    final prefs = await SharedPreferences.getInstance();
    return switch (prefs.getString(_kThemeMode)) {
      'dark' => ThemeMode.dark,
      'light' => ThemeMode.light,
      _ => ThemeMode.system,
    };
  }

  Future<void> writeThemeMode(ThemeMode mode) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_kThemeMode, mode.name);
  }

  Future<String?> readManualCity() async {
    final prefs = await SharedPreferences.getInstance();
    final v = prefs.getString(_kManualCity);
    return (v == null || v.trim().isEmpty) ? null : v.trim();
  }

  Future<void> writeManualCity(String? city) async {
    final prefs = await SharedPreferences.getInstance();
    if (city == null || city.trim().isEmpty) {
      await prefs.remove(_kManualCity);
    } else {
      await prefs.setString(_kManualCity, city.trim());
    }
  }
}

final appPrefsProvider = Provider<AppPrefs>((ref) => AppPrefs());

class ThemeModeController extends Notifier<ThemeMode> {
  @override
  ThemeMode build() {
    _load();
    return ThemeMode.light; // Light-first default per DESIGN_SYSTEM.md
  }

  Future<void> _load() async {
    final mode = await ref.read(appPrefsProvider).readThemeMode();
    state = mode;
  }

  Future<void> setMode(ThemeMode mode) async {
    state = mode;
    await ref.read(appPrefsProvider).writeThemeMode(mode);
  }
}

final themeModeProvider = NotifierProvider<ThemeModeController, ThemeMode>(
  ThemeModeController.new,
);
