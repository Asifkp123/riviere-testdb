import 'dart:developer' as developer;
import 'dart:io';

class MemoryMonitor {
  static void logMemoryUsage(String context) {
    if (Platform.isAndroid || Platform.isIOS) {
      // For mobile platforms, you can use platform channels to get memory info
      developer.log('Memory usage at: $context', name: 'MemoryMonitor');
    } else {
      // For web/desktop, log the context
      developer.log('Memory checkpoint: $context', name: 'MemoryMonitor');
    }
  }

  static void logWidgetLifecycle(String widgetName, String lifecycle) {
    developer.log('$widgetName: $lifecycle', name: 'WidgetLifecycle');
  }

  static void logProviderState(String providerName, String state) {
    developer.log('$providerName: $state', name: 'ProviderState');
  }
}

