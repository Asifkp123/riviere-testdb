import 'package:shared_preferences/shared_preferences.dart';

class PrefsHelper {
  /// Public API: returns selected id (staffId when job_role == "Sales Executive",
  /// otherwise routeId). Handles values stored as String or List<String>.
  static Future<String> getSelectedId() async {
    final prefs = await SharedPreferences.getInstance();

    final jobRole = await _firstStringFromPref(prefs, 'job_role');
    final routeId = await _firstStringFromPref(prefs, 'routeId');
    final staffId = await _firstStringFromPref(prefs, 'executiveStaffID');
print(jobRole);
print(routeId);
print(staffId);
    return jobRole == "Sales Executive" ? staffId : routeId;
  }

  /// Reads the raw value for [key] and returns a single String safely.
  /// If stored as List<String>, returns the first item and (optionally) migrates it
  /// to a String for future simplicity.
  static Future<String> _firstStringFromPref(
      SharedPreferences prefs, String key) async {
    final dynamic raw = prefs.get(key);

    if (raw == null) return "";

    // If value is already a String
    if (raw is String) {
      return raw;
    }

    // If value is stored as List (List<String>)
    if (raw is List) {
      try {
        final List<String> list = raw.cast<String>();
        if (list.isNotEmpty) {
          final first = list.first ?? "";
          // Optional: migrate list -> single string for consistency
          // This makes future reads simpler and avoids mixed-type crashes.
          try {
            await prefs.setString(key, first);
          } catch (_) {
            // ignore migration failures (not critical)
          }
          return first;
        }
        return "";
      } catch (_) {
        // If cast fails, fallthrough to toString below
      }
    }

    // Last resort: convert to string
    return raw.toString();
  }

  /// Optional helper: run once on app startup to normalize multiple keys.
  static Future<void> normalizeKeysToString(List<String> keys) async {
    final prefs = await SharedPreferences.getInstance();
    for (final key in keys) {
      final dynamic raw = prefs.get(key);
      if (raw is List && raw.cast<String>().isNotEmpty) {
        final first = raw.cast<String>().first;
        await prefs.setString(key, first);
      }
    }
  }
}
