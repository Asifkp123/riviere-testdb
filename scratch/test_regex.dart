void main() {
  final urls = [
    "https://www.google.com/maps/search/11.050951,+76.071296?entry=tts",
    "https://www.google.com/maps/place/9%C2%B035'04.6%22N+76%C2%B034'26.7%22E/@9.5846111,76.5740833,17z",
    "https://maps.google.com/?q=11.050951,76.071296",
    "https://maps.google.com/?ll=11.050951,76.071296",
    "https://www.google.com/maps/place/place/11.050951,76.071296",
  ];

  for (final url in urls) {
    final decodedUrl = Uri.decodeFull(url).replaceAll('+', ' ');
    final regExpCoords = RegExp(r'(-?\d+\.\d+),\s*(-?\d+\.\d+)');
    final matchCoords = regExpCoords.firstMatch(decodedUrl);
    if (matchCoords != null) {
      final lat = matchCoords.group(1);
      final lng = matchCoords.group(2);
      print("URL: $url -> Lat: $lat, Lng: $lng");
    } else {
      print("URL: $url -> FAILED");
    }
  }
}
