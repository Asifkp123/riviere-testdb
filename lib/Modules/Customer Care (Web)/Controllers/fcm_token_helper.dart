import 'dart:convert';

import 'package:dart_jsonwebtoken/dart_jsonwebtoken.dart';
import 'package:http/http.dart' as http;

/// Generates Google OAuth2 Access Token for FCM HTTP v1 API
/// Works on Web (Chrome), Android, iOS, Windows, macOS, and Linux
Future<String> getFcmAccessToken(Map<String, dynamic> serviceAccountMap) async {
  try {
    final clientEmail = serviceAccountMap["client_email"] as String?;
    final privateKeyPem = serviceAccountMap["private_key"] as String?;

    if (clientEmail == null || privateKeyPem == null) {
      print("❌ Missing client_email or private_key in service account JSON");
      return "";
    }

    final now = DateTime.now().toUtc();
    final iat = now.millisecondsSinceEpoch ~/ 1000;
    final exp = iat + 3600;

    final jwt = JWT(
      {
        'iss': clientEmail,
        'scope': 'https://www.googleapis.com/auth/firebase.messaging',
        'aud': 'https://oauth2.googleapis.com/token',
        'exp': exp,
        'iat': iat,
      },
    );

    final key = RSAPrivateKey(privateKeyPem);
    final assertion = jwt.sign(key, algorithm: JWTAlgorithm.RS256);

    final response = await http.post(
      Uri.parse('https://oauth2.googleapis.com/token'),
      headers: {
        'Content-Type': 'application/x-www-form-urlencoded',
      },
      body: {
        'grant_type': 'urn:ietf:params:oauth:grant-type:jwt-bearer',
        'assertion': assertion,
      },
    );

    if (response.statusCode == 200) {
      final jsonRes = json.decode(response.body);
      final String accessToken = jsonRes['access_token'] ?? '';
      print('🔑 Successfully generated FCM Access Token!');
      return accessToken;
    } else {
      print('❌ Google OAuth Token Error (${response.statusCode}): ${response.body}');
      return "";
    }
  } catch (e) {
    print("❌ Error in getFcmAccessToken: $e");
    return "";
  }
}
