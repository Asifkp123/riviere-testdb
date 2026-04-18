import 'package:shared_preferences/shared_preferences.dart';

class PrefsHelper {

  /// ------------------------------------------------------------
  ///  PUBLIC API
  /// ------------------------------------------------------------
  /// Returns:
  ///  - executiveStaffID  → if job_role == "Sales Executive"
  ///  - routeId           → otherwise
  ///
  /// Always safe. Never crashes. Handles String OR List<String>.
  /// ------------------------------------------------------------
  static Future<String> getSelectedId() async {
    final prefs = await SharedPreferences.getInstance();

    final jobRole = _readPrefValue(prefs, 'job_role');
    final routeId = _readPrefValue(prefs, 'routeId');
    final staffId = _readPrefValue(prefs, 'executiveStaffID');

    // print("JOB ROLE  → $jobRole");
    // print("ROUTE ID  → $routeId");
    // print("STAFF ID  → $staffId");

    // Sales Executive should use staff ID
    if (jobRole == "Sales Executive") {
      return staffId;
    }

    // Others use routeId
    return routeId;
  }

  static Future<String> getSelectedIdForCoupon() async {
    final prefs = await SharedPreferences.getInstance();

    final jobRole = _readPrefValue(prefs, 'job_role');
    final staffId = _readPrefValue(prefs, 'userId');

    return staffId;
  }



  /// ------------------------------------------------------------
  /// SAFE READER (core helper method)
  /// ------------------------------------------------------------
  ///  Handles:
  ///    - String
  ///    - List<String>
  ///    - unexpected types
  ///
  ///  Always returns a single String.
  /// ------------------------------------------------------------
  static String _readPrefValue(SharedPreferences prefs, String key) {
    final dynamic raw = prefs.get(key);

    if (raw == null) return "";

    // Case 1: Simple String
    if (raw is String) return raw;

    // Case 2: List<String>
    if (raw is List) {
      try {
        final list = raw.cast<String>();
        if (list.isNotEmpty) return list.first;
      } catch (_) {
        // Failed to cast → ignore and fallback to toString()
      }
      return "";
    }

    // Case 3: Unknown type → convert to string
    return raw.toString();
  }

  /// ------------------------------------------------------------
  /// OPTIONAL: Use this to clean older devices storing List<String>
  /// ------------------------------------------------------------
  static Future<void> normalizeKeysToString(List<String> keys) async {
    final prefs = await SharedPreferences.getInstance();

    for (final key in keys) {
      final dynamic raw = prefs.get(key);

      if (raw is List) {
        final list = raw.cast<String>();
        if (list.isNotEmpty) {
          await prefs.setString(key, list.first);
        }
      }
    }
  }
}
