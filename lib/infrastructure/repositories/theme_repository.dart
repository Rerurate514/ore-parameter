import 'package:flutter/material.dart';
import 'package:ore_parameter/core/config/shared_prefs_keys.dart';
import 'package:ore_parameter/domain/repositories/theme_repository_interface.dart';
import 'package:ore_parameter/infrastructure/core/providers/shared_prefs_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

part 'theme_repository.g.dart';

@riverpod
IThemeRepository themeRepository (Ref ref) {
  return ThemeRepositoryImpl(
    prefs: ref.watch(sharedPreferencesProvider).requireValue
  );
}

class ThemeRepositoryImpl implements IThemeRepository {
  late final SharedPreferences prefs;

  ThemeRepositoryImpl({
    required this.prefs
  });

  @override
  Future<ThemeMode> loadThemeMode() async {
    final mode = prefs.getInt(SharedPrefsKeys.themeMode.name);
    return mode != null ? ThemeMode.values[mode] : ThemeMode.system;
  }

  @override
  Future<void> saveThemeMode(ThemeMode mode) async {
    prefs.setInt(SharedPrefsKeys.themeMode.name, mode.index);
  }
}
