Future<String> fetchFcmAccessToken(Map<String, dynamic> serviceAccountMap) async {
  print("⚠️ Direct FCM OAuth signing skipped on Web browser client.");
  return "";
}
