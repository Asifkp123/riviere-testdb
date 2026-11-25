import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';

/// Model representing a fleet checklist definition item in Firestore.
/// Collection: FLEET_CHECKLIST_ITEMS
/// Document ID: ITEM_ID
class FleetChecklistModel {
  final String itemId;
  final String title;
  final String description;
  final String inspectionFrequency;
  final int sortOrder;
  final String photo;
  final DateTime? createdTime;
  final String addedBy;
  final String addedByName;
  final String addedById;
  final String editedBy;
  final String editedByName;
  final String editedById;

  const FleetChecklistModel({
    required this.itemId,
    required this.title,
    required this.description,
    this.inspectionFrequency = 'not found plz edit',
    required this.sortOrder,
    required this.photo,
    this.createdTime,
    required this.addedBy,
    required this.addedByName,
    required this.addedById,
    required this.editedBy,
    required this.editedByName,
    required this.editedById,
  });

  static String normalizeFrequency(String? raw) {
    final lower = (raw ?? '').trim().toLowerCase();
    switch (lower) {
      case 'weekly':
        return 'Weekly';
      case 'monthly':
        return 'Monthly';
      case 'daily':
      default:
        return 'Daily';
    }
  }

  /// Provides an icon based on title or default icon for UI display
  IconData get icon {
    final lower = title.toLowerCase();
    if (lower.contains('tyre') ||
        lower.contains('wheel') ||
        lower.contains('pressure')) {
      return Icons.radio_button_checked_outlined;
    } else if (lower.contains('fuel') ||
        lower.contains('oil') ||
        lower.contains('fluid')) {
      return Icons.local_gas_station_outlined;
    } else if (lower.contains('safety') ||
        lower.contains('first aid') ||
        lower.contains('extinguisher')) {
      return Icons.shield_outlined;
    } else if (lower.contains('light') ||
        lower.contains('signal') ||
        lower.contains('indicator')) {
      return Icons.highlight_outlined;
    } else if (lower.contains('vehicle') ||
        lower.contains('exterior') ||
        lower.contains('damage')) {
      return Icons.local_shipping_outlined;
    }
    return Icons.description_outlined;
  }

  factory FleetChecklistModel.fromMap(
    Map<String, dynamic> map, [
    String? docId,
  ]) {
    DateTime? parsedCreatedTime;
    final rawCreatedTime = map['CREATED_TIME'];
    if (rawCreatedTime is Timestamp) {
      parsedCreatedTime = rawCreatedTime.toDate();
    } else if (rawCreatedTime is DateTime) {
      parsedCreatedTime = rawCreatedTime;
    } else if (rawCreatedTime is String && rawCreatedTime.isNotEmpty) {
      parsedCreatedTime = DateTime.tryParse(rawCreatedTime);
    }

    int parsedSortOrder = 0;
    final rawSortOrder = map['SORT_ORDER'];
    if (rawSortOrder is int) {
      parsedSortOrder = rawSortOrder;
    } else if (rawSortOrder is num) {
      parsedSortOrder = rawSortOrder.toInt();
    } else if (rawSortOrder is String) {
      parsedSortOrder = int.tryParse(rawSortOrder) ?? 0;
    }

    return FleetChecklistModel(
      itemId: (map['ITEM_ID'] ?? docId ?? '').toString().trim(),
      title: (map['TITLE'] ?? '').toString().trim(),
      description: (map['DESCRIPTION'] ?? '').toString().trim(),
      inspectionFrequency: normalizeFrequency(
        map['INSPECTION_FREQUENCY']?.toString(),
      ),
      sortOrder: parsedSortOrder,
      photo: (map['PHOTO'] ?? '').toString().trim(),
      createdTime: parsedCreatedTime,
      addedBy: (map['ADDED_BY'] ?? '').toString().trim(),
      addedByName: (map['ADDED_BY_NAME'] ?? '').toString().trim(),
      addedById: (map['ADDED_BY_ID'] ?? '').toString().trim(),
      editedBy: (map['EDITED_BY'] ?? '').toString().trim(),
      editedByName: (map['EDITED_BY_NAME'] ?? '').toString().trim(),
      editedById: (map['EDITED_BY_ID'] ?? '').toString().trim(),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'ITEM_ID': itemId,
      'TITLE': title,
      'DESCRIPTION': description,
      'INSPECTION_FREQUENCY': inspectionFrequency,
      'SORT_ORDER': sortOrder,
      'PHOTO': photo,
      'CREATED_TIME': createdTime != null
          ? Timestamp.fromDate(createdTime!)
          : FieldValue.serverTimestamp(),
      'ADDED_BY': addedBy,
      'ADDED_BY_NAME': addedByName,
      'ADDED_BY_ID': addedById,
      'EDITED_BY': editedBy,
      'EDITED_BY_NAME': editedByName,
      'EDITED_BY_ID': editedById,
    };
  }

  FleetChecklistModel copyWith({
    String? itemId,
    String? title,
    String? description,
    String? inspectionFrequency,
    int? sortOrder,
    String? photo,
    DateTime? createdTime,
    String? addedBy,
    String? addedByName,
    String? addedById,
    String? editedBy,
    String? editedByName,
    String? editedById,
  }) {
    return FleetChecklistModel(
      itemId: itemId ?? this.itemId,
      title: title ?? this.title,
      description: description ?? this.description,
      inspectionFrequency: inspectionFrequency ?? this.inspectionFrequency,
      sortOrder: sortOrder ?? this.sortOrder,
      photo: photo ?? this.photo,
      createdTime: createdTime ?? this.createdTime,
      addedBy: addedBy ?? this.addedBy,
      addedByName: addedByName ?? this.addedByName,
      addedById: addedById ?? this.addedById,
      editedBy: editedBy ?? this.editedBy,
      editedByName: editedByName ?? this.editedByName,
      editedById: editedById ?? this.editedById,
    );
  }
}
