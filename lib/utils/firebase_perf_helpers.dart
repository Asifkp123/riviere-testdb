import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:firebase_performance/firebase_performance.dart';

/// Checks if Firebase Performance is supported on the current platform.
bool _isPerfSupported() {
  if (kIsWeb) return true;
  try {
    return Platform.isAndroid || Platform.isIOS;
  } catch (_) {
    return false;
  }
}

/// Wraps any Future operation (e.g., Firestore reads, PDF generation, complex calculations)
/// with a Firebase Performance Trace.
///
/// **Usage:**
/// ```dart
/// final customers = await traceFuture(
///   name: 'fetch_customers_list',
///   operation: () => Firestore.instance.collection('CUSTOMERS').get(),
/// );
/// ```
Future<T> traceFuture<T>({
  required String name,
  required Future<T> Function() operation,
  Map<String, String>? initialAttributes,
  Map<String, int>? initialMetrics,
}) async {
  if (!_isPerfSupported()) {
    return await operation();
  }

  final Trace trace = FirebasePerformance.instance.newTrace(name);
  await trace.start();

  // Add initial attributes
  if (initialAttributes != null) {
    initialAttributes.forEach((key, val) => trace.putAttribute(key, val));
  }

  // Add initial metrics
  if (initialMetrics != null) {
    initialMetrics.forEach((key, val) => trace.setMetric(key, val));
  }

  try {
    final T result = await operation();
    trace.putAttribute('outcome', 'success');
    return result;
  } catch (e) {
    trace.putAttribute('outcome', 'error');
    // Save a snippet of the error message for debugging
    final errStr = e.toString();
    trace.putAttribute('error_type', errStr.substring(0, errStr.length > 90 ? 90 : errStr.length));
    rethrow;
  } finally {
    await trace.stop();
  }
}

/// Helper extension to easily chain performance tracing onto any Future.
///
/// **Usage:**
/// ```dart
/// final pdf = await generatePdf().withTrace('generate_agreement_pdf');
/// ```
extension FirebasePerfFutureExtension<T> on Future<T> {
  Future<T> withTrace(String name, {Map<String, String>? attributes}) async {
    if (!_isPerfSupported()) {
      return await this;
    }

    final Trace trace = FirebasePerformance.instance.newTrace(name);
    await trace.start();
    
    if (attributes != null) {
      attributes.forEach((key, val) => trace.putAttribute(key, val));
    }

    try {
      final T result = await this;
      trace.putAttribute('outcome', 'success');
      return result;
    } catch (e) {
      trace.putAttribute('outcome', 'error');
      rethrow;
    } finally {
      await trace.stop();
    }
  }
}
