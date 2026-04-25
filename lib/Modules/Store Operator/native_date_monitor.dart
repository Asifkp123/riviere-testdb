import 'package:flutter/services.dart';
import 'dart:async';
import 'package:intl/intl.dart';

class NativeDateMonitor {
  static const MethodChannel _methodChannel = MethodChannel('com.riviere/date_monitor');
  static const EventChannel _eventChannel = EventChannel('com.riviere/date_events');

  static StreamSubscription? _subscription;
  static DateTime? _lastKnownDate;
  static Function(String type, DateTime oldDate, DateTime newDate)? _onDateChanged;

  static Future<void> startMonitoring({
    required Function(String type, DateTime oldDate, DateTime newDate) onDateChanged,
  }) async {
    try {
      _onDateChanged = onDateChanged;
      _lastKnownDate = DateTime.now();

      await _methodChannel.invokeMethod('startMonitoring');

      _subscription = _eventChannel.receiveBroadcastStream().listen(
            (dynamic event) {
          if (event is Map) {
            _handleDateChangeEvent(event);
          }
        },
        onError: (error) {
          print('❌ Date monitoring error: $error');
        },
      );

      print('✅ Native date monitoring started');
    } catch (e) {
      print('❌ Failed to start monitoring: $e');
    }
  }

  static void _handleDateChangeEvent(Map event) {
    String type = event['type'] ?? 'UNKNOWN';
    int timestamp = event['timestamp'] ?? DateTime.now().millisecondsSinceEpoch;
    DateTime newDate = DateTime.fromMillisecondsSinceEpoch(timestamp);

    print('🚨 Date Change Detected!');
    print('📅 Type: $type');
    print('⏰ Old: ${DateFormat('dd-MM-yyyy HH:mm:ss').format(_lastKnownDate!)}');
    print('⏰ New: ${DateFormat('dd-MM-yyyy HH:mm:ss').format(newDate)}');

    if (_lastKnownDate != null && _onDateChanged != null) {
      _onDateChanged!(type, _lastKnownDate!, newDate);
    }

    _lastKnownDate = newDate;
  }

  static Future<bool> setSystemDate(DateTime newDate) async {
    try {
      final bool result = await _methodChannel.invokeMethod(
        'setSystemDate',
        {
          'year': newDate.year,
          'month': newDate.month,
          'day': newDate.day,
          'hour': newDate.hour,
          'minute': newDate.minute,
        },
      );

      if (result) {
        _lastKnownDate = newDate;
        print('✅ System date set successfully');
      }

      return result;
    } catch (e) {
      print('❌ Failed to set system date: $e');
      return false;
    }
  }

  // ✅ Check if device is rooted
  static Future<bool> isDeviceRooted() async {
    try {
      final bool result = await _methodChannel.invokeMethod('isDeviceRooted');
      return result;
    } catch (e) {
      print('❌ Failed to check root: $e');
      return false;
    }
  }

  // ✅ Open date settings
  static Future<void> openDateSettings() async {
    try {
      await _methodChannel.invokeMethod('openDateSettings');
    } catch (e) {
      print('❌ Failed to open settings: $e');
    }
  }

  static Future<void> stopMonitoring() async {
    try {
      await _subscription?.cancel();
      await _methodChannel.invokeMethod('stopMonitoring');
      _subscription = null;
      _onDateChanged = null;
      print('🛑 Native date monitoring stopped');
    } catch (e) {
      print('❌ Failed to stop monitoring: $e');
    }
  }

  static Future<DateTime> getSystemTime() async {
    try {
      final int timestamp = await _methodChannel.invokeMethod('getSystemTime');
      return DateTime.fromMillisecondsSinceEpoch(timestamp);
    } catch (e) {
      print('❌ Failed to get system time: $e');
      return DateTime.now();
    }
  }
}
