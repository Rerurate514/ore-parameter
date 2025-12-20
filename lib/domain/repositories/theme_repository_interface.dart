import 'package:flutter/material.dart';

abstract class IThemeRepository {
  Future<void> saveThemeMode(ThemeMode mode);
  Future<ThemeMode> loadThemeMode();
}
