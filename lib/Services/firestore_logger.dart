// ignore_for_file: avoid_print
import 'dart:async';
import 'dart:collection';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_database/firebase_database.dart';
import 'package:flutter/foundation.dart';

/// A single log entry tracking one function's Firestore operations.
class FirestoreLogEntry {
  final String id;
  final String functionName;
  final String? moduleName;
  final DateTime startTime;
  DateTime? endTime;
  String? userId;
  String? userName;
  String? userRole;
  String? route;
  String? location;
  String? building;
  String? jobRole;
  String? region;
  String platform;
  String? appVersion;
  String? deviceInfo;
  String? screenName;
  String? customTag;

  int reads = 0;
  int writes = 0;
  int updates = 0;
  int deletes = 0;
  int queries = 0;
  int batchWrites = 0;
  int listens = 0;

  /// Collections accessed during this operation
  final Set<String> collectionsAccessed = {};

  /// Detailed operation log
  final List<Map<String, dynamic>> operations = [];

  bool hasError = false;
  String? errorMessage;
  String? errorStackTrace;

  String status; // 'running', 'completed', 'error'

  FirestoreLogEntry({
    required this.id,
    required this.functionName,
    this.moduleName,
    required this.startTime,
    this.userId,
    this.userName,
    this.userRole,
    this.route,
    this.location,
    this.building,
    this.jobRole,
    this.region,
    required this.platform,
    this.appVersion,
    this.deviceInfo,
    this.screenName,
    this.customTag,
    this.status = 'running',
  });

  int get durationMs =>
      (endTime ?? DateTime.now()).difference(startTime).inMilliseconds;

  int get totalOperations =>
      reads + writes + updates + deletes + queries + batchWrites + listens;

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'functionName': functionName,
      'moduleName': moduleName,
      'startTime': Timestamp.fromDate(startTime),
      'endTime': endTime != null ? Timestamp.fromDate(endTime!) : null,
      'durationMs': durationMs,
      'userId': userId,
      'userName': userName,
      'userRole': userRole,
      'route': route,
      'location': location,
      'building': building,
      'jobRole': jobRole,
      'region': region,
      'platform': platform,
      'appVersion': appVersion,
      'deviceInfo': deviceInfo,
      'screenName': screenName,
      'customTag': customTag,
      'reads': reads,
      'writes': writes,
      'updates': updates,
      'deletes': deletes,
      'queries': queries,
      'batchWrites': batchWrites,
      'listens': listens,
      'totalOperations': totalOperations,
      'collectionsAccessed': collectionsAccessed.toList(),
      'operations': operations,
      'hasError': hasError,
      'errorMessage': errorMessage,
      'errorStackTrace': errorStackTrace,
      'status': status,
      'loggedAt': FieldValue.serverTimestamp(),
    };
  }
}

/// A session tracker to wrap around any function.
class LogSession {
  final FirestoreLogEntry _entry;
  final FirestoreLogger _logger;
  bool _ended = false;

  LogSession(this._entry, this._logger);

  String get id => _entry.id;

  /// Track a Firestore document read (.get())
  void trackRead(String collection, [String? docId, int count = 1]) {
    if (_ended) return;
    _entry.reads += count;
    _entry.collectionsAccessed.add(collection);
    _entry.operations.add({
      'type': 'read',
      'collection': collection,
      'docId': docId,
      'count': count,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track a Firestore query (.where().get())
  void trackQuery(String collection, [String? queryDescription, int count = 1]) {
    if (_ended) return;
    _entry.queries += count;
    _entry.collectionsAccessed.add(collection);
    _entry.operations.add({
      'type': 'query',
      'collection': collection,
      'queryDescription': queryDescription,
      'count': count,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track a Firestore document write (.set())
  void trackWrite(String collection, [String? docId, int count = 1]) {
    if (_ended) return;
    _entry.writes += count;
    _entry.collectionsAccessed.add(collection);
    _entry.operations.add({
      'type': 'write',
      'collection': collection,
      'docId': docId,
      'count': count,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track a Firestore document update (.update())
  void trackUpdate(String collection, [String? docId, int count = 1]) {
    if (_ended) return;
    _entry.updates += count;
    _entry.collectionsAccessed.add(collection);
    _entry.operations.add({
      'type': 'update',
      'collection': collection,
      'docId': docId,
      'count': count,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track a Firestore document delete (.delete())
  void trackDelete(String collection, [String? docId, int count = 1]) {
    if (_ended) return;
    _entry.deletes += count;
    _entry.collectionsAccessed.add(collection);
    _entry.operations.add({
      'type': 'delete',
      'collection': collection,
      'docId': docId,
      'count': count,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track a batch write
  void trackBatchWrite(String collection, [int count = 1]) {
    if (_ended) return;
    _entry.batchWrites += count;
    _entry.collectionsAccessed.add(collection);
    _entry.operations.add({
      'type': 'batchWrite',
      'collection': collection,
      'count': count,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track a Firestore listener/snapshot subscription
  void trackListen(String collection, [String? queryDescription]) {
    if (_ended) return;
    _entry.listens++;
    _entry.collectionsAccessed.add(collection);
    _entry.operations.add({
      'type': 'listen',
      'collection': collection,
      'queryDescription': queryDescription,
      'timestamp': DateTime.now().toIso8601String(),
    });
  }

  /// Track an error that occurred
  void trackError(String message, [StackTrace? stackTrace]) {
    if (_ended) return;
    _entry.hasError = true;
    _entry.errorMessage = message;
    _entry.errorStackTrace = stackTrace?.toString();
  }

  /// End the session and flush to Firestore (non-blocking)
  void end() {
    if (_ended) return;
    _ended = true;

    // If logging is disabled via remote config node "0", exit immediately
    if (!_logger.enabled) return;
    // print('function called 11111111111');
    _entry.endTime = DateTime.now();
    _entry.status = _entry.hasError ? 'error' : 'completed';
    final String readLevel = _entry.reads >= 500
        ? 'HIGH'
        : (_entry.reads >= 50 ? 'MEDIUM' : 'LOW');
    print(
      '📊 ${_entry.functionName} - '
          'READ: ${_entry.reads} ($readLevel) - '
          'WRITE: ${_entry.writes}',
    );

// 🔴 Red Alert: 1000+
    if (_entry.reads >= 1000 || _entry.writes >= 1000) {
      print(
        '🚨 RED ALERT: ${_entry.functionName} '
            'has HIGH Firestore usage! '
            'READ: ${_entry.reads}, '
            'WRITE: ${_entry.writes}',
      );
    }
// ⚠️ Warning: 500–999
    else if (_entry.reads >= 500 || _entry.writes >= 500) {
      print(
        '⚠️ WARNING: ${_entry.functionName} '
            'has HIGH Firestore usage! '
            'READ: ${_entry.reads}, '
            'WRITE: ${_entry.writes}',
      );
    }



    _logger._flushEntry(_entry);
  }
}

/// Singleton service that manages Firestore operation logging.
class FirestoreLogger {
  FirestoreLogger._() {
    _listenToRemoteConfig();
  }
  static final FirestoreLogger I = FirestoreLogger._();

  /// Whether logging is enabled. Managed remotely via Realtime Database node "0".
  /// Defaults to false so NO logs are written unless explicitly enabled.
  bool enabled = false;

  /// The field key under node "0" in Firebase Realtime Database
  static const String remoteConfigField = 'FIRESTORE_LOGGER_ENABLED';

  StreamSubscription<DatabaseEvent>? _remoteConfigSub;

  /// Live listener to Firebase Realtime Database node "0"
  void _listenToRemoteConfig() {
    try {
      _remoteConfigSub?.cancel();
      _remoteConfigSub = FirebaseDatabase.instance
          .ref()
          .child("0")
          .child(remoteConfigField)
          .onValue
          .listen(
        (event) {
          if (event.snapshot.exists && event.snapshot.value != null) {
            final val = event.snapshot.value;
            enabled = (val == true ||
                val.toString().toLowerCase() == 'true' ||
                val.toString() == '1');
          } else {
            enabled = false;
          }

          if (kDebugMode) {
            print('[FirestoreLogger] Remote config (0/$remoteConfigField) -> enabled: $enabled');
          }

          // If turned off, cancel timer and clear queue immediately
          if (!enabled) {
            _queue.clear();
            _flushTimer?.cancel();
            _flushTimer = null;
          }
        },
        onError: (err) {
          if (kDebugMode) {
            print('[FirestoreLogger] Error listening to node "0": $err');
          }
        },
      );
    } catch (e) {
      if (kDebugMode) {
        print('[FirestoreLogger] Failed to setup node "0" listener: $e');
      }
    }
  }

  /// The Firestore collection where logs are stored
  String collectionName = 'FIRESTORE_LOGS';

  /// Platform automatically resolved inside the service
  String get platform => kIsWeb ? 'web' : 'mobile';

  /// Global user/app context (set once in main or on login)
  String? globalUserId;
  String? globalUserName;
  String? globalUserRole;
  String? globalRoute;
  String? globalJobRole;
  String? globalRegion;
  String? globalAppVersion;
  String? globalDeviceInfo;

  /// Local context (set per module/screen/provider)
  String? localModuleName;
  String? localScreenName;
  String? localLocation;
  String? localBuilding;

  /// Batch queue
  final Queue<FirestoreLogEntry> _queue = Queue();
  Timer? _flushTimer;
  bool _isFlushing = false;

  /// How often to flush (in seconds)
  int flushIntervalSeconds = 5;

  /// Max batch size per flush
  int maxBatchSize = 20;

  /// Set Global Context (call once in main.dart or after user login)
  void setGlobalContext({
    String? userId,
    String? userName,
    String? userRole,
    String? route,
    String? jobRole,
    String? region,
    String? appVersion,
    String? deviceInfo,
  }) {
    globalUserId = userId ?? globalUserId;
    globalUserName = userName ?? globalUserName;
    globalUserRole = userRole ?? globalUserRole;
    globalRoute = route ?? globalRoute;
    globalJobRole = jobRole ?? globalJobRole;
    globalRegion = region ?? globalRegion;
    globalAppVersion = appVersion ?? globalAppVersion;
    globalDeviceInfo = deviceInfo ?? globalDeviceInfo;
  }

  /// Clears global context tracking metadata on logout.
  void clearGlobalContext() {
    globalUserId = null;
    globalUserName = null;
    globalUserRole = null;
    globalRoute = null;
    globalJobRole = null;
    globalRegion = null;
    globalAppVersion = null;
    globalDeviceInfo = null;
  }

  /// Clears local context tracking metadata.
  void clearLocalContext() {
    localModuleName = null;
    localScreenName = null;
    localLocation = null;
    localBuilding = null;
  }

  /// Set Local Context (call in providers, controllers, or screens)
  void setLocalContext({
    String? moduleName,
    String? screenName,
    String? location,
    String? building,
  }) {
    localModuleName = moduleName ?? localModuleName;
    localScreenName = screenName ?? localScreenName;
    localLocation = location ?? localLocation;
    localBuilding = building ?? localBuilding;
  }

  /// Set Active Screen Name (call in initState of pages/views)
  void setScreenName(String screenName) {
    localScreenName = screenName;
  }

  /// Start a new logging session for a function.
  /// Standard invocation: `final session = FirestoreLogger.I.startSession(functionName: 'xyz');`
  LogSession startSession({
    required String functionName,
    String? customTag,
  }) {
    final entry = FirestoreLogEntry(
      id: '${DateTime.now().millisecondsSinceEpoch}_${functionName.hashCode.abs()}',
      functionName: functionName,
      moduleName: localModuleName,
      screenName: localScreenName,
      startTime: DateTime.now(),
      userId: globalUserId,
      userName: globalUserName,
      userRole: globalUserRole,
      route: globalRoute,
      location: localLocation,
      building: localBuilding,
      jobRole: globalJobRole,
      region: globalRegion,
      platform: platform,
      appVersion: globalAppVersion,
      deviceInfo: globalDeviceInfo,
      customTag: customTag,
    );

    return LogSession(entry, this);
  }

  /// Internal: add entry to queue and schedule flush
  void _flushEntry(FirestoreLogEntry entry) {
    if (!enabled) return;

    _queue.add(entry);

    // Start periodic flush timer if not already running
    _flushTimer ??= Timer.periodic(
      Duration(seconds: flushIntervalSeconds),
      (_) => _processQueue(),
    );

    // If queue is getting large, flush immediately
    if (_queue.length >= maxBatchSize) {
      _processQueue();
    }
  }

  /// Process the queue and write to Firestore in batches
  void _processQueue() {
    if (_isFlushing || _queue.isEmpty) return;
    _isFlushing = true;

    // Take up to maxBatchSize entries
    final batch = <FirestoreLogEntry>[];
    while (batch.length < maxBatchSize && _queue.isNotEmpty) {
      batch.add(_queue.removeFirst());
    }

    // Fire and forget - explicitly not awaited
    _writeBatch(batch);
  }

  Future<void> _writeBatch(List<FirestoreLogEntry> entries) async {
    try {
      final firestore = FirebaseFirestore.instance;
      final writeBatch = firestore.batch();

      for (final entry in entries) {
        final docRef = firestore.collection(collectionName).doc(entry.id);
        writeBatch.set(docRef, entry.toMap());
      }

      await writeBatch.commit();
      if (kDebugMode) {
        print(
            '[FirestoreLogger] Flushed ${entries.length} log entries');
      }
    } catch (e) {
      if (kDebugMode) {
        print('[FirestoreLogger] Error flushing logs: $e');
      }
      // Re-queue failed entries (put them back at front)
      for (final entry in entries.reversed) {
        _queue.addFirst(entry);
      }
    } finally {
      _isFlushing = false;
    }
  }

  /// Force flush all pending logs immediately
  void forceFlush() {
    _processQueue();
  }

  /// Dispose and flush remaining logs
  void dispose() {
    _remoteConfigSub?.cancel();
    _remoteConfigSub = null;
    _flushTimer?.cancel();
    _flushTimer = null;
    if (_queue.isNotEmpty && enabled) {
      _processQueue();
    } else {
      _queue.clear();
    }
  }
}
