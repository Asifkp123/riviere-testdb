import 'dart:async';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Constants/myColors.dart';

class CallbackAlertProvider with ChangeNotifier {
  StreamSubscription<QuerySnapshot>? _listenerSubscription;
  final Set<String> _shownTaskIds = {}; // Track shown task IDs in memory

  // Function to start listening for documents with a specific SPECIFIED_ASSIGNED_ID
  void callbackAssignedListenAlert(String assignedId, BuildContext context) {
    // Cancel any existing subscription to prevent multiple listeners
    _listenerSubscription?.cancel();
print("Starting callbackAssignedListenAlert with assignedId: $assignedId");
    // Set up the Firestore query to only fetch documents where seen is false or not set
    _listenerSubscription = FirebaseFirestore.instance
        .collection('CUSTOMER_CARE_PENDING_TASKS')
        .where('SPECIFIED_ASSIGNED_ID', isEqualTo: assignedId)
        .where('seen', isNotEqualTo: true)
        .snapshots()
        .listen((QuerySnapshot snapshot) async {

      // Check if any documents match the query
      if (snapshot.docs.isNotEmpty) {
        print("data available: ${snapshot.docs.length}");
        for (var doc in snapshot.docs) {
          String taskId = doc.id;

          // Skip if this task ID was already shown in this session
          if (_shownTaskIds.contains(taskId)) {
            continue;
          }



          // Mark the task as seen in Firestore
          try {
            await doc.reference.update({'seen': true});
            // Add task ID to in-memory set
            _shownTaskIds.add(taskId);
          } catch (e) {
            print('Error updating seen status for task $taskId: $e');
            // Optionally show an error SnackBar
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                backgroundColor: Colors.red,
                content: Text('Error marking task as seen: $e'),
                duration: const Duration(seconds: 3),
              ),
            );
          }
        }
        // Show alert
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            backgroundColor: blue3F9D,
            content: const Text(
                'New Call Back Assigned For You! Please Check Your Pending Tasks.',
              style: TextStyle(color: whiteFFFF, fontWeight: FontWeight.w500),
            ),
            duration: const Duration(minutes: 1),
            action: SnackBarAction(
              label: 'Dismiss',
              textColor: Colors.white,
              onPressed: () {
                ScaffoldMessenger.of(context).hideCurrentSnackBar();
              },
            ),
          ),
        );

      }
      else{

        print("No new tasks available");
      }
    }, onError: (error) {
          print(error);
      // Handle errors (e.g., Firestore permission issues)
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.red,
          content: Text('Error listening for tasks: $error'),
          duration: const Duration(seconds: 3),
        ),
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