import 'dart:developer';

import '../utils/api_urls.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
Future<bool> checkBackendConnection() async {
  try {
    final url = Uri.parse("$backendUrl/api/health");
    final response = await http.get(url).timeout(const Duration(seconds: 5));
    return response.statusCode == 200;
  } catch (e) {
    log("Backend unreachable: $e");
    return false;
  }
}