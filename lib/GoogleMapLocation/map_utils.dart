import 'package:flutter/foundation.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:url_launcher/url_launcher.dart';

/// Checks if the provided text is a Google Maps link.
bool isGoogleMapsUrl(String? text) {
  if (text == null || text.trim().isEmpty) return false;
  final clean = text.trim().toLowerCase();
  return clean.contains("maps.app.goo.gl") ||
      clean.contains("goo.gl/maps") ||
      clean.contains("google.com/maps") ||
      clean.contains("maps.google.com");
}

/// Formats a URL string to ensure it has a valid protocol.
String formatMapsUrl(String url) {
  String clean = url.trim();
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

/// Extracts LatLng from a URL string or text containing coordinates.
LatLng? parseLatLngFromUrlOrText(String? text) {
  if (text == null || text.trim().isEmpty) return null;
  final raw = text.trim();
  final decoded = Uri.decodeFull(raw).replaceAll('+', ' ');

  // 1. Check !3d<lat>!4d<lng> format (most common in Google Maps place URLs)
  final regExp3d4d = RegExp(r'!3d(-?\d+(?:\.\d+)?).*?!4d(-?\d+(?:\.\d+)?)');
  final match3d4d = regExp3d4d.firstMatch(raw) ?? regExp3d4d.firstMatch(decoded);
  if (match3d4d != null) {
    final lat = double.tryParse(match3d4d.group(1) ?? '');
    final lng = double.tryParse(match3d4d.group(2) ?? '');
    if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
      return LatLng(lat, lng);
    }
  }

  // 2. Check @<lat>,<lng> format
  final regExpAt = RegExp(r'@(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)');
  final matchAt = regExpAt.firstMatch(raw) ?? regExpAt.firstMatch(decoded);
  if (matchAt != null) {
    final lat = double.tryParse(matchAt.group(1) ?? '');
    final lng = double.tryParse(matchAt.group(2) ?? '');
    if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
      return LatLng(lat, lng);
    }
  }

  // 3. Check q=<lat>,<lng> or ll=<lat>,<lng> or center=<lat>,<lng> or destination=<lat>,<lng>
  final regExpQuery = RegExp(r'(?:q|ll|center|destination|query)=(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)');
  final matchQuery = regExpQuery.firstMatch(raw) ?? regExpQuery.firstMatch(decoded);
  if (matchQuery != null) {
    final lat = double.tryParse(matchQuery.group(1) ?? '');
    final lng = double.tryParse(matchQuery.group(2) ?? '');
    if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
      return LatLng(lat, lng);
    }
  }

  // 4. Standard comma-separated coordinates (lat, lng)
  final regExpComma = RegExp(r'(-?\d+(?:\.\d+)?)\s*,\s*(-?\d+(?:\.\d+)?)');
  final matchComma = regExpComma.firstMatch(raw) ?? regExpComma.firstMatch(decoded);
  if (matchComma != null) {
    final lat = double.tryParse(matchComma.group(1) ?? '');
    final lng = double.tryParse(matchComma.group(2) ?? '');
    if (lat != null && lng != null && lat >= -90 && lat <= 90 && lng >= -180 && lng <= 180) {
      return LatLng(lat, lng);
    }
  }

  return null;
}
