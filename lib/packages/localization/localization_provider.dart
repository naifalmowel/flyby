import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'app_strings.dart';

final localeProvider = StateNotifierProvider<LocaleNotifier, Locale>((ref) {
  return LocaleNotifier();
});

class LocaleNotifier extends StateNotifier<Locale> {
  static const String _localeKey = 'flyby_user_locale';

  LocaleNotifier() : super(const Locale('en')) {
    _loadSavedLocale();
  }

  Future<void> _loadSavedLocale() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final savedCode = prefs.getString(_localeKey);
      if (savedCode != null && (savedCode == 'ar' || savedCode == 'en')) {
        state = Locale(savedCode);
      }
    } catch (_) {}
  }

  Future<void> toggleLanguage() async {
    final nextCode = state.languageCode == 'ar' ? 'en' : 'ar';
    state = Locale(nextCode);
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_localeKey, nextCode);
    } catch (_) {}
  }

  Future<void> setLanguage(String code) async {
    if (code == 'ar' || code == 'en') {
      state = Locale(code);
      try {
        final prefs = await SharedPreferences.getInstance();
        await prefs.setString(_localeKey, code);
      } catch (_) {}
    }
  }
}

final stringsProvider = Provider<AppStrings>((ref) {
  final locale = ref.watch(localeProvider);
  return AppStrings(locale.languageCode);
});
