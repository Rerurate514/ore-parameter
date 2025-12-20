import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ore_parameter/core/config/shared_prefs_keys.dart';
import 'package:ore_parameter/domain/repositories/theme_repository_interface.dart';
import 'package:ore_parameter/infrastructure/repositories/theme_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

@GenerateMocks([SharedPreferences])
import 'theme_repository_test.mocks.dart';

void main() {
  late SharedPreferences mockPrefs;
  late IThemeRepository themeRepository;

  setUp(() {
    mockPrefs = MockSharedPreferences();

    themeRepository = ThemeRepositoryImpl(prefs: mockPrefs);
  });

  group("保存系", () {
    test("渡されたThemeModeのindexを正しいキーで保存すること", () async {
      final key = SharedPrefsKeys.themeMode.name;
      when(
        mockPrefs.setInt(key, ThemeMode.dark.index)
      ).thenAnswer((_) async => true);
      when(mockPrefs.getInt(key)).thenReturn(ThemeMode.dark.index);

      await themeRepository.saveThemeMode(ThemeMode.dark);

      verify(mockPrefs.setInt(key, ThemeMode.dark.index)).called(1);

      final savedValue = mockPrefs.getInt(key);
      expect(savedValue, ThemeMode.dark.index);
    });
  });

  group("取得系", () {
    test("保存された値がある場合、対応するThemeModeを返すこと", () async {
      final key = SharedPrefsKeys.themeMode.name;
      when(mockPrefs.getInt(key)).thenReturn(ThemeMode.dark.index);

      final savedValue = await themeRepository.loadThemeMode();
      expect(savedValue, ThemeMode.dark);
    });

    test("保存された値がない場合、デフォルト値を返すこと", () async {
      final key = SharedPrefsKeys.themeMode.name;
      when(mockPrefs.getInt(key)).thenReturn(null);

      final savedValue = await themeRepository.loadThemeMode();
      expect(savedValue, ThemeMode.system);
    });
  });
}
