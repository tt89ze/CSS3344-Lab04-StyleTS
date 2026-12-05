
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Manages the persistent Light/Dark theme preference
/// using Android Keystore-backed secure storage.
class ThemePrefs {
  static const FlutterSecureStorage _storage =
  FlutterSecureStorage();

  static const String _themeKey = 'app_theme_mode';

  /// Loads the saved theme preference.
  /// Dark mode is the default for first-time users.
  static Future<bool> loadThemeMode() async {
    final String? savedTheme =
    await _storage.read(key: _themeKey);

    return savedTheme != 'light';
  }

  /// Saves the selected theme preference.
  static Future<void> saveThemeMode(bool isDarkMode) async {
    await _storage.write(
      key: _themeKey,
      value: isDarkMode ? 'dark' : 'light',
    );
  }
}
