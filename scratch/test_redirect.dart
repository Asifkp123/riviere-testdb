import 'package:http/http.dart' as http;

void main() async {
  final url = "https://maps.app.goo.gl/ocyYHmsoQD6enEp48";
  try {
    print("Fetching URL: $url");
    final response = await http.get(Uri.parse(url));
    print("Final request URL: ${response.request?.url}");
  } catch (e) {
    print("Error: $e");
  }
}
