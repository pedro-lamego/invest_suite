import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'app_theme.dart';

class ThemeNotifier extends StateNotifier<AppTheme> {
  ThemeNotifier() : super(AppTheme.retail);

  void toggle(AppTheme next) {
    state = next;
  }

  ThemeMode get mode => state == AppTheme.retail ? ThemeMode.light : ThemeMode.dark;
}

final themeNotifierProvider = StateNotifierProvider<ThemeNotifier, AppTheme>(
  (ref) => ThemeNotifier(),
);
