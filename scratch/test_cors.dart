import 'package:http/http.dart' as http;
import 'dart:convert';

void main() async {
  final shortUrl = "https://maps.app.goo.gl/ocyYHmsoQD6enEp48";
  final proxyUrl = "https://api.allorigins.win/get?url=${Uri.encodeComponent(shortUrl)}";
  
  try {
    print("Fetching via CORS proxy: $proxyUrl");
    final response = await http.get(Uri.parse(proxyUrl));
    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);
      final finalUrl = data['status']?['url'];
      print("Resolved Final URL: $finalUrl");
    } else {
      print("Request failed: ${response.statusCode}");
    }
  } catch (e) {
    print("Error: $e");
  }
}
