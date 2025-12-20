import 'package:ore_parameter/application/state/setting_state.dart';
import 'package:ore_parameter/infrastructure/repositories/theme_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter/material.dart';

part 'setting_notifier.g.dart';

@riverpod
class SettingNotifier extends _$SettingNotifier {
  @override
  FutureOr<SettingState> build() async {
    final repository = ref.watch(themeRepositoryProvider);
    final themeMode = await repository.loadThemeMode();
    return SettingState(themeMode: themeMode);
  }

  Future<void> updateThemeMode(ThemeMode mode) async {
    final repository = ref.read(themeRepositoryProvider);
    
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() async {
      await repository.saveThemeMode(mode);
      return state.value!.copyWith(themeMode: mode);
    });
  }
}
