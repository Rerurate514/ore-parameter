import 'package:ore_parameter/core/config/shared_prefs_keys.dart';

abstract class ISharedPrefsRepository {
  void save(SharedPrefsKeys key, String value);
  String load(SharedPrefsKeys key);
}