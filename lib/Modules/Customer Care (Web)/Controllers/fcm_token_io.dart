import 'package:googleapis_auth/auth_io.dart' as auth;

Future<String> fetchFcmAccessToken(Map<String, dynamic> serviceAccountMap) async {
  try {
    final credentials = auth.ServiceAccountCredentials.fromJson(serviceAccountMap);
    const scopes = ["https://www.googleapis.com/auth/firebase.messaging"];
    final client = await auth.clientViaServiceAccount(credentials, scopes);
    final accessToken = client.credentials.accessToken.data;
    client.close();
    return accessToken;
  } catch (e) {
    print("❌ Error fetching FCM access token: $e");
    return "";
  }
}
