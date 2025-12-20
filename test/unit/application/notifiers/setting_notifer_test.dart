import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mockito/annotations.dart';
import 'package:mockito/mockito.dart';
import 'package:ore_parameter/application/notifiers/setting_notifier.dart';
import 'package:ore_parameter/application/state/setting_state.dart';
import 'package:ore_parameter/domain/repositories/theme_repository_interface.dart';
import 'package:ore_parameter/infrastructure/repositories/theme_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import 'setting_notifer_test.mocks.dart';

@GenerateMocks([IThemeRepository])

void main() {
  late MockIThemeRepository mockThemeRepository;
  late ProviderContainer container;

  setUp(() {
    mockThemeRepository = MockIThemeRepository();
    container = ProviderContainer(
      overrides: [
        themeRepositoryProvider.overrideWithValue(mockThemeRepository)
      ]
    );
  });

  tearDown(() {
    container.dispose();
  });

  group('初期化 (build)', () {
    test('リポジトリから取得したThemeModeがStateに正しく反映されること', () async {
      when(mockThemeRepository.loadThemeMode()).thenAnswer((_) async => ThemeMode.dark);

      container.read(settingProvider.notifier);
      await container.read(settingProvider.future);

      expect(container.read(settingProvider).value?.themeMode, ThemeMode.dark);
      verify(mockThemeRepository.loadThemeMode()).called(1);
    });

    test('データの読み込み中はAsyncLoading状態であること', () {
      final state = container.read(settingProvider);
      expect(state, isA<AsyncLoading<SettingState>>());
    });
  });

group('テーマ更新 (updateThemeMode)', () {
  test('新しいThemeModeがリポジトリの保存メソッドに正しく渡されること', () async {
    when(mockThemeRepository.loadThemeMode()).thenAnswer((_) async => ThemeMode.light);
    when(mockThemeRepository.saveThemeMode(any)).thenAnswer((_) async => Future.value());

    await container.read(settingProvider.future);
    await container.read(settingProvider.notifier).updateThemeMode(ThemeMode.dark);

    verify(mockThemeRepository.saveThemeMode(ThemeMode.dark)).called(1);
  });

  test('保存成功後、StateのthemeModeが更新後の値に変更されていること', () async {
    when(mockThemeRepository.loadThemeMode()).thenAnswer((_) async => ThemeMode.light);
    when(mockThemeRepository.saveThemeMode(any)).thenAnswer((_) async => Future.value());

    await container.read(settingProvider.future);
    
    final initialState = container.read(settingProvider);
    expect(initialState.value?.themeMode, ThemeMode.light);

    await container.read(settingProvider.notifier).updateThemeMode(ThemeMode.dark);

    final updatedState = container.read(settingProvider);
    expect(updatedState.value?.themeMode, ThemeMode.dark);
    verify(mockThemeRepository.saveThemeMode(ThemeMode.dark)).called(1);
  });

  test('保存に失敗した場合、エラー状態が適切にハンドルされること', () async {
    final exception = Exception('Failed to save theme mode');
    when(mockThemeRepository.loadThemeMode()).thenAnswer((_) async => ThemeMode.light);
    when(mockThemeRepository.saveThemeMode(any)).thenThrow(exception);

    await container.read(settingProvider.future);
    await container.read(settingProvider.notifier).updateThemeMode(ThemeMode.dark);

    final state = container.read(settingProvider);
    expect(state, isA<AsyncError<SettingState>>());
    expect(state.hasError, true);
    expect(state.error, exception);
    expect(state.stackTrace, isNotNull);
    verify(mockThemeRepository.saveThemeMode(ThemeMode.dark)).called(1);
  });
});
}
