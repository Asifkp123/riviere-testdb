import 'package:shared_preferences/shared_preferences.dart';

class PrefsHelper {
  // Get Selected ID Based on Job Role
  static Future<String> getSelectedId() async {
    final prefs = await SharedPreferences.getInstance();

    final jobRole = prefs.getStringList('job_role')?.first ?? "";
    final routeId = prefs.getStringList('routeId')?.first ?? "";
    final staffId = prefs.getStringList('staffId')?.first ?? "";

    return jobRole == "Sales Executive" ? staffId : routeId;
  }
}
