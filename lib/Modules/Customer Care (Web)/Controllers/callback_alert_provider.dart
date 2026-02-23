import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/utils/snackbar.dart';

class CallbackAlertProvider with ChangeNotifier {
  StreamSubscription<QuerySnapshot>? _listenerSubscription;
  final Set<String> _shownTaskIds = {}; // Track shown task IDs in memory

  // Function to start listening for documents with a specific SPECIFIED_ASSIGNED_ID
  void callbackAssignedListenAlert(String assignedId) {
    _listenerSubscription?.cancel();

    print("Starting callbackAssignedListenAlert with assignedId: $assignedId");

    _listenerSubscription = FirebaseFirestore.instance
        .collection('CUSTOMER_CARE_PENDING_TASKS')
        .where('SPECIFIED_ASSIGNED_ID', isEqualTo: assignedId)
        .where('seen', isNotEqualTo: true)
        .snapshots()
        .listen((QuerySnapshot snapshot) async {
      if (snapshot.docs.isNotEmpty) {
        print("data available: ${snapshot.docs.length}");

        for (var doc in snapshot.docs) {
          String taskId = doc.id;

          if (_shownTaskIds.contains(taskId)) {
            continue;
          }

          try {
            await doc.reference.update({'seen': true});
            _shownTaskIds.add(taskId);
          } catch (e) {
            print('Error updating seen status for task $taskId: $e');

            SnackBarService.show(
              message: 'Error marking task as seen: $e',
              backgroundColor: Colors.red,
              duration: const Duration(seconds: 3),
            );
          }
        }

        // 🔥 SHOW SUCCESS SNACKBAR
        SnackBarService.show(
          message:
              'New Call Back Assigned For You! Please Check Your Pending Tasks.',
          backgroundColor: blue3F9D,
          duration: const Duration(minutes: 1),
        );
      } else {
        print("No new tasks available");
      }
    }, onError: (error) {
      print(error);

      SnackBarService.show(
        message: 'Error listening for tasks: $error',
        backgroundColor: Colors.red,
        duration: const Duration(seconds: 3),
      );
    });
  }

  // Dispose of the listener to prevent memory leaks
  void disposeListener() {
    _listenerSubscription?.cancel();
    _listenerSubscription = null;
    _shownTaskIds.clear(); // Clear in-memory task IDs
  }

  @override
  void dispose() {
    disposeListener();
    super.dispose();
  }
}
