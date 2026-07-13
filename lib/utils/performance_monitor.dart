import 'dart:io' show Platform;
import 'dart:developer' as developer;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_performance/firebase_performance.dart';

class FirebasePerformanceMonitor {
  static final Map<String, Trace> _activeTraces = {};

  // Check if Firebase Performance is supported on the current platform
  static bool get isSupported {
    if (kIsWeb) return true;
    try {
      return Platform.isAndroid || Platform.isIOS;
    } catch (_) {
      return false; // Fallback if Platform is not available
    }
  }

  /// Starts a custom performance trace with the given name
  static Future<void> startTrace(String name) async {
    if (!isSupported) return;

    try {
      if (_activeTraces.containsKey(name)) {
        await _activeTraces[name]?.stop();
      }

      final trace = FirebasePerformance.instance.newTrace(name);
      await trace.start();
      _activeTraces[name] = trace;
    } catch (e) {
      // Avoid breaking app flow if performance monitoring fails
      developer.log('Error starting trace $name: $e', name: 'FirebasePerformance');
    }
  }

  /// Increments a metric inside an active trace
  static void incrementMetric(String traceName, String metricName, [int value = 1]) {
    if (!isSupported) return;

    try {
      final trace = _activeTraces[traceName];
      if (trace != null) {
        trace.incrementMetric(metricName, value);
      }
    } catch (e) {
      developer.log('Error incrementing metric $metricName in trace $traceName: $e', name: 'FirebasePerformance');
    }
  }

  /// Adds a custom attribute/metadata to an active trace
  static void putAttribute(String traceName, String attributeName, String value) {
    if (!isSupported) return;

    try {
      final trace = _activeTraces[traceName];
      if (trace != null) {
        trace.putAttribute(attributeName, value);
      }
    } catch (e) {
      developer.log('Error adding attribute $attributeName in trace $traceName: $e', name: 'FirebasePerformance');
    }
  }

  /// Stops an active trace and uploads it to Firebase
  static Future<void> stopTrace(String name) async {
    if (!isSupported) return;

    try {
      final trace = _activeTraces.remove(name);
      if (trace != null) {
        await trace.stop();
      }
    } catch (e) {
      developer.log('Error stopping trace $name: $e', name: 'FirebasePerformance');
    }
  }
}
