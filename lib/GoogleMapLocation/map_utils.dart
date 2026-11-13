import 'dart:async';
import 'dart:convert';
import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:geocoding/geocoding.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

/// Checks if the provided text is a Google Maps link.
bool isGoogleMapsUrl(String? text) {
  if (text == null || text.trim().isEmpty) return false;
  final clean = text.trim().toLowerCase();
  return clean.contains("maps.app.goo.gl") ||
      clean.contains("goo.gl/maps") ||
      clean.contains("goo.gl") ||
      clean.contains("google.com/maps") ||
      clean.contains("maps.google.com");
}

/// Formats a URL string to ensure it has a valid protocol and extracts the clean URL from text.
String formatMapsUrl(String url) {
  String clean = url.trim();
  final match = RegExp(r'https?://[^\s<>"{}|\\^`]+').firstMatch(clean);
  if (match != null) {
    clean = match.group(0)!;
  }
  if (!clean.startsWith('http://') && !clean.startsWith('https://')) {
    clean = 'https://$clean';
  }
  return clean;
}

/// Opens the given Google Maps URL or location string in external application/browser.
Future<bool> openGoogleMapsLocation(String locationString) async {
  try {
    final clean = locationString.trim();
    if (clean.isEmpty) return false;

    String formatted;
    if (isGoogleMapsUrl(clean)) {
      formatted = formatMapsUrl(clean);
    } else {
      final encoded = Uri.encodeComponent(clean);
      formatted = 'https://www.google.com/maps/search/?api=1&query=$encoded';
    }
    final uri = Uri.parse(formatted);
    return await launchUrl(uri, mode: LaunchMode.externalApplication);
  } catch (e) {
    debugPrint("Error opening Google Maps location: $e");
    return false;
  }
}

/// Opens the given location in 2GIS native app if installed, or falls back to web browser.
Future<bool> openDgisLocation(
  String locationString, {
  double? latitude,
  double? longitude,
}) async {
  try {
    final clean = locationString.trim();
    double? lat = latitude;
    double? lng = longitude;

    // If coordinates are not provided directly, try to parse from the text / URL
    if ((lat == null || lng == null || lat == 0 || lng == 0) && clean.isNotEmpty) {
      final parsed = parseLatLngFromUrlOrText(clean);
      if (parsed != null) {
        lat = parsed.latitude;
        lng = parsed.longitude;
      }
    }

    Uri? appUri;
    Uri webUri;

    if (lat != null && lng != null && lat != 0 && lng != 0) {
      // 2GIS uses lon,lat ordering for deep-links and geo URLs
      // 1. Native app custom scheme: dgis://2gis.ru/geo/<lon>,<lat>
      appUri = Uri.parse('dgis://2gis.ru/geo/$lng,$lat');
      // 2. Browser web URL: https://2gis.ae/dubai/geo/<lon>,<lat>
      webUri = Uri.parse('https://2gis.ae/dubai/geo/$lng,$lat');
    } else if (clean.isNotEmpty) {
      final encoded = Uri.encodeComponent(clean);
      // Native app search query
      appUri = Uri.parse('dgis://2gis.ru/search/$encoded');
      // Web search query
      webUri = Uri.parse('https://2gis.ae/dubai/search/$encoded');
    } else {
      return false;
    }

    bool launched = false;
    // Attempt to launch the 2GIS native app first
    if (appUri != null) {
      try {
        if (await canLaunchUrl(appUri)) {
          launched = await launchUrl(appUri, mode: LaunchMode.externalApplication);
        }
      } catch (e) {
        debugPrint("2GIS native app launch failed: $e");
        launched = false;
      }
    }

    // If app wasn't launched (not installed or failed), open in browser
    if (!launched) {
      try {
        launched = await launchUrl(webUri, mode: LaunchMode.externalApplication);
      } catch (e) {
        debugPrint("2GIS web browser launch failed: $e");
      }
    }

    return launched;
  } catch (e) {
    debugPrint("Error in openDgisLocation: $e");
    return false;
  }
}

/// Extracts LatLng from a URL string or text containing coordinates.
/// Returns null if no valid coordinates are found or if the coordinates are (0, 0).
LatLng? parseLatLngFromUrlOrText(String? text) {
  if (text == null || text.trim().isEmpty) return null;
  final raw = text.trim();
  String decoded = raw;
  try {
    decoded = Uri.decodeFull(raw);
  } catch (_) {
    try {
      decoded = Uri.decodeComponent(raw);
    } catch (_) {
      decoded = raw;
    }
  }
  decoded = decoded.replaceAll('+', ' ');

  // 0. Check DMS (Degrees, Minutes, Seconds) e.g. 25°11'49.9"N 55°16'27.8"E
  final regExpDms = RegExp(
    r'(\d+)[°\s]+(\d+)[\x27\s]+(\d+(?:\.\d+)?)["]?\s*([NSns])[\s,+/]+(\d+)[°\s]+(\d+)[\x27\s]+(\d+(?:\.\d+)?)["]?\s*([EWew])',
  );
  final matchDms = regExpDms.firstMatch(raw) ?? regExpDms.firstMatch(decoded);
  if (matchDms != null) {
    try {
      double lat = double.parse(matchDms.group(1)!) +
          double.parse(matchDms.group(2)!) / 60.0 +
          double.parse(matchDms.group(3)!) / 3600.0;
      if (matchDms.group(4)!.toUpperCase() == 'S') lat = -lat;

      double lng = double.parse(matchDms.group(5)!) +
          double.parse(matchDms.group(6)!) / 60.0 +
          double.parse(matchDms.group(7)!) / 3600.0;
      if (matchDms.group(8)!.toUpperCase() == 'W') lng = -lng;

      if (_isValidCoordinate(lat, lng)) {
        return LatLng(lat, lng);
      }
    } catch (_) {}
  }

  // 1. Check !3d<lat>!4d<lng> format (most common in Google Maps place URLs)
  final regExp3d4d = RegExp(r'!3d(-?\d+(?:\.\d+)?).*?!4d(-?\d+(?:\.\d+)?)');
  final match3d4d = regExp3d4d.firstMatch(raw) ?? regExp3d4d.firstMatch(decoded);
  if (match3d4d != null) {
    final lat = double.tryParse(match3d4d.group(1) ?? '');
    final lng = double.tryParse(match3d4d.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 2. Check @<lat>,<lng> format
  final regExpAt = RegExp(r'@(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)');
  final matchAt = regExpAt.firstMatch(raw) ?? regExpAt.firstMatch(decoded);
  if (matchAt != null) {
    final lat = double.tryParse(matchAt.group(1) ?? '');
    final lng = double.tryParse(matchAt.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 3. Check q=<lat>,<lng> or ll=<lat>,<lng> or center=<lat>,<lng> or destination=<lat>,<lng>
  final regExpQuery = RegExp(
      r'(?:q|ll|center|destination|query|loc|daddr|saddr|markers)=(?:loc:)?(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)');
  final matchQuery = regExpQuery.firstMatch(raw) ?? regExpQuery.firstMatch(decoded);
  if (matchQuery != null) {
    final lat = double.tryParse(matchQuery.group(1) ?? '');
    final lng = double.tryParse(matchQuery.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 4. Check path-based coordinates: /search/<lat>,<lng> or /place/<lat>,<lng> or /dir//<lat>,<lng>
  final regExpPath = RegExp(r'/(?:search|place|dir)/(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)');
  final matchPath = regExpPath.firstMatch(raw) ?? regExpPath.firstMatch(decoded);
  if (matchPath != null) {
    final lat = double.tryParse(matchPath.group(1) ?? '');
    final lng = double.tryParse(matchPath.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 5. Standard comma-separated coordinates (lat, lng) with decimals or explicit number format
  final regExpComma = RegExp(r'(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)');
  final matchComma = regExpComma.firstMatch(raw) ?? regExpComma.firstMatch(decoded);
  if (matchComma != null) {
    final lat = double.tryParse(matchComma.group(1) ?? '');
    final lng = double.tryParse(matchComma.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  return null;
}

bool _isValidCoordinate(double? lat, double? lng) {
  if (lat == null || lng == null) return false;
  if (lat < -90 || lat > 90 || lng < -180 || lng > 180) return false;
  // Exclude Null Island (0, 0)
  if (lat.abs() < 0.0001 && lng.abs() < 0.0001) return false;
  return true;
}

/// Resolves a Google Maps link (including short links like maps.app.goo.gl and goo.gl)
/// to concrete geographic LatLng coordinates.
Future<LatLng?> resolveGoogleMapsCoordinates(String urlOrText) async {
  final clean = urlOrText.trim();
  if (clean.isEmpty) return null;

  // Step 1: Immediate check without any network calls on raw text
  final direct = parseLatLngFromUrlOrText(clean);
  if (direct != null) {
    return direct;
  }

  // Extract clean URL if embedded in text
  final match = RegExp(r'https?://[^\s<>"{}|\\^`]+').firstMatch(clean);
  final target = match != null ? match.group(0)! : clean;

  final directTarget = parseLatLngFromUrlOrText(target);
  if (directTarget != null) {
    return directTarget;
  }

  // If not a URL, there's no network request to make
  if (!isGoogleMapsUrl(target) && !target.startsWith('http://') && !target.startsWith('https://')) {
    return null;
  }

  final formattedUrl = formatMapsUrl(target);

  try {
    return await Future.any([
      _resolveUrlInternal(formattedUrl),
      Future.delayed(const Duration(seconds: 10), () => null),
    ]);
  } catch (e) {
    debugPrint("resolveGoogleMapsCoordinates error: $e");
    return null;
  }
}

Future<LatLng?> _resolveUrlInternal(String startUrl) async {
  String currentUrl = startUrl;

  // Step 2: Handle short links (maps.app.goo.gl, goo.gl)
  final isShortUrl = currentUrl.contains("maps.app.goo.gl") || currentUrl.contains("goo.gl");
  if (isShortUrl) {
    // Try fast direct HttpClient first (works in ~150ms on mobile devices)
    String? directExpanded;
    try {
      final fastClient = HttpClient();
      fastClient.connectionTimeout = const Duration(milliseconds: 2500);
      final req = await fastClient.getUrl(Uri.parse(currentUrl)).timeout(const Duration(milliseconds: 2500));
      req.followRedirects = false;
      req.headers.set('User-Agent',
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36');
      final res = await req.close().timeout(const Duration(milliseconds: 2500));
      final loc = res.headers.value('location');
      if (loc != null && loc.isNotEmpty) {
        directExpanded = Uri.parse(currentUrl).resolve(loc).toString();
      }
      fastClient.close();
    } catch (_) {}

    if (directExpanded != null && directExpanded.isNotEmpty) {
      final coords = parseLatLngFromUrlOrText(directExpanded);
      if (coords != null) {
        return coords;
      }
      currentUrl = directExpanded;
    } else {
      // If direct connection failed or timed out (e.g. ISP DNS block/sinkhole), use parallel DoH
      final expandedFromDoH = await _resolveShortUrlWithDoH(currentUrl);
      if (expandedFromDoH != null && expandedFromDoH.isNotEmpty) {
        final coords = parseLatLngFromUrlOrText(expandedFromDoH);
        if (coords != null) {
          return coords;
        }
        currentUrl = expandedFromDoH;
      }
    }
  }

  // Step 3: Multi-hop redirect traversal using HttpClient
  final client = HttpClient();
  client.connectionTimeout = const Duration(seconds: 4);

  try {
    Uri uri = Uri.parse(currentUrl);
    for (int hop = 0; hop < 4; hop++) {
      final req = await client.getUrl(uri).timeout(const Duration(seconds: 4));
      req.followRedirects = false;
      req.headers.set('User-Agent',
          'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36');
      final res = await req.close().timeout(const Duration(seconds: 4));

      final locationHeader = res.headers.value('location');
      if (locationHeader != null && locationHeader.isNotEmpty) {
        final redirectedUri = uri.resolve(locationHeader);
        final coordsFromHeader = parseLatLngFromUrlOrText(redirectedUri.toString());
        if (coordsFromHeader != null) {
          return coordsFromHeader;
        }
        uri = redirectedUri;
        currentUrl = redirectedUri.toString();
      } else {
        // Reached 200 OK or end of redirects
        final body = await utf8.decoder.bind(res).join();
        final coordsFromBody = _parseCoordinatesFromHtmlBody(body);
        if (coordsFromBody != null) {
          return coordsFromBody;
        }
        break;
      }
    }
  } catch (e) {
    debugPrint("HttpClient redirect error: $e");
  } finally {
    client.close();
  }

  // Step 4: Fallback to place name search if query present in URL
  return await _fallbackPlaceSearch(currentUrl);
}

/// Resolves short Google Maps URLs by fetching the real IP via Google DNS-over-HTTPS (DoH)
/// or Cloudflare DNS-over-HTTPS in parallel, bypassing ISP DNS sinkholes.
Future<String?> _resolveShortUrlWithDoH(String urlString) async {
  try {
    final uri = Uri.parse(urlString);
    final client = HttpClient();
    client.connectionTimeout = const Duration(seconds: 3);

    // Query Google and Cloudflare DoH concurrently for fastest response
    Future<String?> fetchIpFromGoogle() async {
      try {
        final dohUri = Uri.parse('https://dns.google/resolve?name=${uri.host}&type=A');
        final dohReq = await client.getUrl(dohUri).timeout(const Duration(seconds: 3));
        final dohRes = await dohReq.close().timeout(const Duration(seconds: 3));
        final dohBody = await utf8.decoder.bind(dohRes).join();
        final data = jsonDecode(dohBody);
        final answers = data['Answer'] as List?;
        if (answers != null && answers.isNotEmpty) {
          for (final ans in answers) {
            final ip = ans['data']?.toString();
            if (ip != null && !ip.startsWith('49.44.') && !ip.contains(':') && !ip.startsWith('127.')) {
              return ip;
            }
          }
        }
      } catch (_) {}
      return null;
    }

    Future<String?> fetchIpFromCloudflare() async {
      try {
        final cfUri = Uri.parse('https://cloudflare-dns.com/dns-query?name=${uri.host}&type=A');
        final cfReq = await client.getUrl(cfUri).timeout(const Duration(seconds: 3));
        cfReq.headers.set('accept', 'application/dns-json');
        final cfRes = await cfReq.close().timeout(const Duration(seconds: 3));
        final cfBody = await utf8.decoder.bind(cfRes).join();
        final data = jsonDecode(cfBody);
        final answers = data['Answer'] as List?;
        if (answers != null && answers.isNotEmpty) {
          for (final ans in answers) {
            final ip = ans['data']?.toString();
            if (ip != null && !ip.startsWith('49.44.') && !ip.contains(':') && !ip.startsWith('127.')) {
              return ip;
            }
          }
        }
      } catch (_) {}
      return null;
    }

    final realIp = await Future.wait([fetchIpFromGoogle(), fetchIpFromCloudflare()]).then((results) {
      for (final ip in results) {
        if (ip != null && ip.isNotEmpty) return ip;
      }
      return null;
    }).timeout(const Duration(seconds: 3), onTimeout: () => null);

    client.close();

    if (realIp == null) return null;

    final socket = await SecureSocket.connect(
      realIp,
      443,
      supportedProtocols: ['http/1.1'],
      timeout: const Duration(seconds: 3),
      onBadCertificate: (_) => true,
    );

    final path = uri.hasQuery ? '${uri.path}?${uri.query}' : uri.path;
    final reqStr =
        'GET $path HTTP/1.1\r\nHost: ${uri.host}\r\nUser-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36 (KHTML, like Gecko) Chrome/120.0.0.0 Safari/537.36\r\nAccept: text/html,*/*\r\nConnection: close\r\n\r\n';
    socket.write(reqStr);
    await socket.flush();

    final resLines = await utf8.decoder.bind(socket).transform(const LineSplitter()).toList();
    socket.destroy();

    for (final line in resLines) {
      if (line.toLowerCase().startsWith('location:')) {
        String loc = line.substring(9).trim();
        if (loc.startsWith('/')) {
          loc = 'https://${uri.host}$loc';
        }
        return loc;
      }
    }
  } catch (e) {
    debugPrint("DoH short link resolution error: $e");
  }
  return null;
}

/// Specifically inspects HTML body for Google Maps coordinate markers.
LatLng? _parseCoordinatesFromHtmlBody(String body) {
  if (body.isEmpty) return null;

  // 1. !3d<lat>!4d<lng>
  final match3d4d = RegExp(r'!3d(-?\d+(?:\.\d+)?).*?!4d(-?\d+(?:\.\d+)?)').firstMatch(body);
  if (match3d4d != null) {
    final lat = double.tryParse(match3d4d.group(1) ?? '');
    final lng = double.tryParse(match3d4d.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 2. staticmap?center=<lat>,<lng>
  final matchCenter =
      RegExp(r'staticmap\?center=(-?\d+(?:\.\d+)?)(?:%2C|,)(-?\d+(?:\.\d+)?)').firstMatch(body);
  if (matchCenter != null) {
    final lat = double.tryParse(matchCenter.group(1) ?? '');
    final lng = double.tryParse(matchCenter.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 3. @<lat>,<lng> with at least 4 decimals
  final matchAt = RegExp(r'@(-?\d+\.\d{4,})\s*,\s*(-?\d+\.\d{4,})').firstMatch(body);
  if (matchAt != null) {
    final lat = double.tryParse(matchAt.group(1) ?? '');
    final lng = double.tryParse(matchAt.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 4. Meta geo.position / item tags e.g. content="25.2048;55.2708" or "25.2048, 55.2708"
  final matchMeta = RegExp(r'geo\.position["\x27]\s+content=["\x27](-?\d+(?:\.\d+)?)[;,]\s*(-?\d+(?:\.\d+)?)["\x27]').firstMatch(body);
  if (matchMeta != null) {
    final lat = double.tryParse(matchMeta.group(1) ?? '');
    final lng = double.tryParse(matchMeta.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 5. Schema.org latitude and longitude
  final matchSchema = RegExp(r'"latitude":\s*(-?\d+(?:\.\d+)?).*?"longitude":\s*(-?\d+(?:\.\d+)?)', dotAll: true).firstMatch(body);
  if (matchSchema != null) {
    final lat = double.tryParse(matchSchema.group(1) ?? '');
    final lng = double.tryParse(matchSchema.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  // 6. APP_INITIALIZATION_STATE coordinates
  final matchAppInit = RegExp(
          r'APP_INITIALIZATION_STATE=\[\[\[.*?,\s*\[(-?\d+\.\d{4,})\s*,\s*(-?\d+\.\d{4,})\]')
      .firstMatch(body);
  if (matchAppInit != null) {
    final lat = double.tryParse(matchAppInit.group(1) ?? '');
    final lng = double.tryParse(matchAppInit.group(2) ?? '');
    if (_isValidCoordinate(lat, lng)) {
      return LatLng(lat!, lng!);
    }
  }

  return null;
}

/// Fallback geocoding if URL contains a place query string.
Future<LatLng?> _fallbackPlaceSearch(String url) async {
  try {
    final placeMatch = RegExp(r'/place/([^/@?]+)').firstMatch(url);
    String? query = placeMatch?.group(1);
    if (query == null) {
      final qMatch = RegExp(r'[?&]q=([^&]+)').firstMatch(url);
      query = qMatch?.group(1);
    }
    if (query != null && query.isNotEmpty) {
      final decodedQuery = Uri.decodeComponent(query).replaceAll('+', ' ').trim();
      if (decodedQuery.isNotEmpty && !decodedQuery.startsWith('http')) {
        final locs = await locationFromAddress(decodedQuery).timeout(const Duration(seconds: 3));
        if (locs.isNotEmpty) {
          final lat = locs.first.latitude;
          final lng = locs.first.longitude;
          if (_isValidCoordinate(lat, lng)) {
            return LatLng(lat, lng);
          }
        }
      }
    }
  } catch (e) {
    debugPrint("Fallback place search error: $e");
  }
  return null;
}
