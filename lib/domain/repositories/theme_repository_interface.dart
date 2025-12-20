import 'package:ore_parameter/core/config/theme_mode.dart';

abstract class IThemeRepository {
  Future<void> saveThemeMode(ThemeMode mode);
  Future<ThemeMode> loadThemeMode();
}
