import 'package:shared_preferences/shared_preferences.dart';

class StorageService {
  static const String _keyUserId = 'user_id';
  static const String _keyUserEmail = 'user_email';
  static const String _keyUserDisplayName = 'user_display_name';
  static const String _keyPreferredUnits = 'preferred_units';
  static const String _keyNotificationsEnabled = 'notifications_enabled';
  static const String _keyAutoSaveEnabled = 'auto_save_enabled';
  static const String _keyThemeMode = 'theme_mode';

  late SharedPreferences _prefs;

  // Initialize the service
  Future<void> init() async {
    _prefs = await SharedPreferences.getInstance();
  }

  // User preferences
  Future<void> saveUserInfo({
    required String userId,
    required String email,
    required String displayName,
  }) async {
    await _prefs.setString(_keyUserId, userId);
    await _prefs.setString(_keyUserEmail, email);
    await _prefs.setString(_keyUserDisplayName, displayName);
  }

  String? getUserId() => _prefs.getString(_keyUserId);
  String? getUserEmail() => _prefs.getString(_keyUserEmail);
  String? getUserDisplayName() => _prefs.getString(_keyUserDisplayName);

  Future<void> clearUserInfo() async {
    await _prefs.remove(_keyUserId);
    await _prefs.remove(_keyUserEmail);
    await _prefs.remove(_keyUserDisplayName);
  }

  // App preferences
  Future<void> setPreferredUnits(String units) async {
    await _prefs.setString(_keyPreferredUnits, units);
  }

  String getPreferredUnits() => _prefs.getString(_keyPreferredUnits) ?? 'meters';

  Future<void> setNotificationsEnabled(bool enabled) async {
    await _prefs.setBool(_keyNotificationsEnabled, enabled);
  }

  bool getNotificationsEnabled() => _prefs.getBool(_keyNotificationsEnabled) ?? true;

  Future<void> setAutoSaveEnabled(bool enabled) async {
    await _prefs.setBool(_keyAutoSaveEnabled, enabled);
  }

  bool getAutoSaveEnabled() => _prefs.getBool(_keyAutoSaveEnabled) ?? true;

  Future<void> setThemeMode(String themeMode) async {
    await _prefs.setString(_keyThemeMode, themeMode);
  }

  String getThemeMode() => _prefs.getString(_keyThemeMode) ?? 'system';

  // Clear all data
  Future<void> clearAll() async {
    await _prefs.clear();
  }

  // Check if user is logged in locally
  bool get isLoggedIn => getUserId() != null;
}
