import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:file_picker/file_picker.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/foundation.dart';
import 'package:riviere/Modules/fleet_manager/checklist/models/fleet_checklist_model.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Service class handling Firestore & Firebase Storage operations
/// for the FLEET_CHECKLIST and FLEET_CHECKLIST_DELETED collections.
class FleetManagerChecklistService {
  final FirebaseFirestore _db;
  final FirebaseStorage _storage;

  FleetManagerChecklistService({
    FirebaseFirestore? firestore,
    FirebaseStorage? storage,
  })  : _db = firestore ?? FirebaseFirestore.instance,
        _storage = storage ?? FirebaseStorage.instance;

  static const String collectionName = 'FLEET_CHECKLIST';
  static const String deletedCollectionName = 'FLEET_CHECKLIST_DELETED';

  /// Returns a real-time stream of checklist items sorted by SORT_ORDER.
  Stream<List<FleetChecklistModel>> streamChecklist() {
    return _db.collection(collectionName).snapshots().map((snapshot) {
      final items = snapshot.docs.map((doc) {
        return FleetChecklistModel.fromMap(doc.data(), doc.id);
      }).toList();

      items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      return items;
    });
  }

  /// One-shot fetch for checklist items.
  Future<List<FleetChecklistModel>> fetchChecklist() async {
    try {
      final snapshot = await _db.collection(collectionName).get();
      final items = snapshot.docs.map((doc) {
        return FleetChecklistModel.fromMap(doc.data(), doc.id);
      }).toList();

      items.sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
      return items;
    } catch (e) {
      debugPrint("Error fetching fleet checklist items: $e");
      rethrow;
    }
  }

  /// Updates the SORT_ORDER field for multiple checklist items in Firestore using batch write.
  /// Identifies documents using their ITEM_ID (document ID).
  Future<void> updateItemsSortOrder(Map<String, int> itemSortOrders) async {
    if (itemSortOrders.isEmpty) return;

    try {
      WriteBatch batch = _db.batch();
      int opCount = 0;

      for (final entry in itemSortOrders.entries) {
        final docRef = _db.collection(collectionName).doc(entry.key);
        batch.update(docRef, {
          'SORT_ORDER': entry.value,
        });
        opCount++;

        if (opCount >= 400) {
          await batch.commit();
          batch = _db.batch();
          opCount = 0;
        }
      }

      if (opCount > 0) {
        await batch.commit();
      }
    } catch (e) {
      debugPrint("Error updating checklist items sort order: $e");
      rethrow;
    }
  }

  /// Uploads reference photo to Firebase Storage and returns download URL.
  Future<String> uploadPhoto(PlatformFile file, String itemId) async {
    try {
      final extension = (file.extension ?? 'jpg').toLowerCase();
      final ref = _storage.ref().child('fleet_checklist').child(
          '${itemId}_${DateTime.now().millisecondsSinceEpoch}.$extension');

      final metadata = SettableMetadata(
        contentType: extension == 'png' ? 'image/png' : 'image/jpeg',
      );

      Uint8List? fileBytes = file.bytes;
      if (fileBytes == null &&
          !kIsWeb &&
          file.path != null &&
          file.path!.isNotEmpty) {
        try {
          fileBytes = await File(file.path!).readAsBytes();
        } catch (e) {
          debugPrint("Error reading bytes from file path: $e");
        }
      }

      if (fileBytes != null) {
        final uploadTask = await ref.putData(fileBytes, metadata);
        final downloadUrl = await uploadTask.ref.getDownloadURL();
        debugPrint("Checklist photo uploaded successfully: $downloadUrl");
        return downloadUrl;
      } else if (!kIsWeb && file.path != null && file.path!.isNotEmpty) {
        final ioFile = File(file.path!);
        final uploadTask = await ref.putFile(ioFile, metadata);
        final downloadUrl = await uploadTask.ref.getDownloadURL();
        debugPrint("Checklist photo uploaded successfully: $downloadUrl");
        return downloadUrl;
      }
      debugPrint("Warning: No bytes or path available to upload photo");
      return '';
    } catch (e) {
      debugPrint("Error uploading checklist reference photo: $e");
      return '';
    }
  }

  /// Adds a new checklist item to FLEET_CHECKLIST.
  /// Generates ITEM_ID using DateTime.now().millisecondsSinceEpoch.toString()
  Future<void> addChecklistItem({
    required String title,
    required String description,
    PlatformFile? photoFile,
    int? sortOrder,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String jobRole = prefs.getString('job_role') ?? "";
      final String userName = prefs.getString('userName') ?? '';
      final String userId = prefs.getString('userId') ?? '';

      int finalSortOrder = sortOrder ?? 1;
      final existing = await fetchChecklist();
      if (existing.isNotEmpty) {
        final maxOrder = existing
            .map((e) => e.sortOrder)
            .fold(0, (max, current) => current > max ? current : max);
        finalSortOrder = sortOrder ?? (maxOrder + 1);
      }

      final String itemId = DateTime.now().millisecondsSinceEpoch.toString();

      String photoUrl = '';
      if (photoFile != null) {
        photoUrl = await uploadPhoto(photoFile, itemId);
      }

      final data = {
        'ITEM_ID': itemId,
        'TITLE': title.trim(),
        'DESCRIPTION': description.trim(),
        'SORT_ORDER': finalSortOrder,
        'PHOTO': photoUrl,
        'CREATED_TIME': FieldValue.serverTimestamp(),
        'ADDED_BY': jobRole,
        'ADDED_BY_NAME': userName,
        'ADDED_BY_ID': userId,
        'EDITED_BY': '',
        'EDITED_BY_NAME': '',
        'EDITED_BY_ID': '',
      };

      await _db.collection(collectionName).doc(itemId).set(data);
    } catch (e) {
      debugPrint("Error adding checklist item: $e");
      rethrow;
    }
  }

  /// Edits an existing checklist item.
  Future<void> editChecklistItem({
    required String itemId,
    required String title,
    required String description,
    PlatformFile? photoFile,
    String? existingPhotoUrl,
    int? sortOrder,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String jobRole = prefs.getString('job_role') ?? "";
      final String userName = prefs.getString('userName') ?? '';
      final String userId = prefs.getString('userId') ?? '';

      String photoUrl = existingPhotoUrl ?? '';
      if (photoFile != null) {
        final uploaded = await uploadPhoto(photoFile, itemId);
        if (uploaded.isNotEmpty) {
          photoUrl = uploaded;
        }
      }

      final Map<String, dynamic> updateData = {
        'TITLE': title.trim(),
        'DESCRIPTION': description.trim(),
        'PHOTO': photoUrl,
        'EDITED_BY': jobRole,
        'EDITED_BY_NAME': userName,
        'EDITED_BY_ID': userId,
        'EDITED_TIME': FieldValue.serverTimestamp(),
      };

      if (sortOrder != null) {
        updateData['SORT_ORDER'] = sortOrder;
      }

      await _db.collection(collectionName).doc(itemId).update(updateData);
    } catch (e) {
      debugPrint("Error editing checklist item $itemId: $e");
      rethrow;
    }
  }

  /// Deletes a checklist item:
  /// Copies the record to FLEET_CHECKLIST_DELETED with deletion metadata,
  /// and deletes the active document from FLEET_CHECKLIST.
  Future<void> deleteChecklistItem({required String itemId}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final String jobRole = prefs.getString('job_role') ?? "";
      final String userName = prefs.getString('userName') ?? '';
      final String userId = prefs.getString('userId') ?? '';

      final docRef = _db.collection(collectionName).doc(itemId);
      final docSnap = await docRef.get();

      if (docSnap.exists && docSnap.data() != null) {
        final data = Map<String, dynamic>.from(docSnap.data()!);
        data['DELETED_TIME'] = FieldValue.serverTimestamp();
        data['DELETED_BY'] = jobRole;
        data['DELETED_BY_NAME'] = userName;
        data['DELETED_BY_ID'] = userId;

        // Save into FLEET_CHECKLIST_DELETED
        await _db.collection(deletedCollectionName).doc(itemId).set(data);
      }

      // Delete from active FLEET_CHECKLIST
      await docRef.delete();
    } catch (e) {
      debugPrint("Error deleting checklist item $itemId: $e");
      rethrow;
    }
  }
}
