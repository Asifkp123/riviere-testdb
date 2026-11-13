import 'dart:async';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/fleet_manager/checklist/models/fleet_checklist_model.dart';
import 'package:riviere/Modules/fleet_manager/checklist/services/fleet_manager_checklist_service.dart';

/// Provider managing checklist items state, listening to live Firestore updates,
/// and executing add, edit, and soft-delete operations for Fleet Manager.
class FleetManagerChecklistProvider with ChangeNotifier {
  final FleetManagerChecklistService _service;
  StreamSubscription<List<FleetChecklistModel>>? _subscription;

  FleetManagerChecklistProvider({FleetManagerChecklistService? service})
      : _service = service ?? FleetManagerChecklistService() {
    listenToChecklist();
  }

  List<FleetChecklistModel> _items = [];
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isReordering = false;
  String? _errorMessage;
  int _selectedItemIndex = 0;
  FleetChecklistModel? _viewingItem;

  List<FleetChecklistModel> get items => _items;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  bool get isReordering => _isReordering;
  String? get errorMessage => _errorMessage;
  int get selectedItemIndex => _selectedItemIndex;
  FleetChecklistModel? get viewingItem => _viewingItem;

  /// Starts listening to the real-time stream of checklist definitions.
  void listenToChecklist() {
    _isLoading = true;
    notifyListeners();

    _subscription?.cancel();
    _subscription = _service.streamChecklist().listen(
      (checklist) {
        // Skip updating _items while local drag reorder is in progress to avoid flicker
        if (_isReordering) return;

        _items = checklist;
        _isLoading = false;
        _errorMessage = null;

        // Keep viewingItem synced if an item was updated or deleted
        if (_viewingItem != null) {
          final idx = _items.indexWhere((e) => e.itemId == _viewingItem!.itemId);
          if (idx != -1) {
            _viewingItem = _items[idx];
            _selectedItemIndex = idx;
          } else {
            _viewingItem = null;
          }
        }

        notifyListeners();
      },
      onError: (error) {
        debugPrint("Error listening to FLEET_CHECKLIST stream: $error");
        _errorMessage = error.toString();
        _isLoading = false;
        notifyListeners();
      },
    );
  }

  /// Sets the currently inspected item in Detail View
  void setViewingItem(FleetChecklistModel? item) {
    _viewingItem = item;
    if (item != null) {
      final idx = _items.indexWhere((e) => e.itemId == item.itemId);
      if (idx != -1) {
        _selectedItemIndex = idx;
      }
    }
    notifyListeners();
  }

  /// Sets the active selected item index
  void setSelectedItemIndex(int index) {
    _selectedItemIndex = index;
    if (index >= 0 && index < _items.length) {
      _viewingItem = _items[index];
    }
    notifyListeners();
  }

  /// Adds a new checklist item with optional reference image
  Future<bool> addItem({
    required String title,
    required String description,
    PlatformFile? photoFile,
  }) async {
    _isSaving = true;
    notifyListeners();

    try {
      await _service.addChecklistItem(
        title: title,
        description: description,
        photoFile: photoFile,
      );
      return true;
    } catch (e) {
      debugPrint("Error adding checklist item in provider: $e");
      _errorMessage = e.toString();
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  /// Edits an existing checklist item
  Future<bool> editItem({
    required String itemId,
    required String title,
    required String description,
    PlatformFile? photoFile,
    String? existingPhotoUrl,
  }) async {
    _isSaving = true;
    notifyListeners();

    try {
      await _service.editChecklistItem(
        itemId: itemId,
        title: title,
        description: description,
        photoFile: photoFile,
        existingPhotoUrl: existingPhotoUrl,
      );
      return true;
    } catch (e) {
      debugPrint("Error editing checklist item in provider: $e");
      _errorMessage = e.toString();
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  /// Soft deletes a checklist item by setting IS_DELETE = true
  Future<bool> deleteItem(String itemId) async {
    _isSaving = true;
    notifyListeners();

    try {
      await _service.deleteChecklistItem(itemId: itemId);
      if (_viewingItem?.itemId == itemId) {
        _viewingItem = null;
      }
      return true;
    } catch (e) {
      debugPrint("Error deleting checklist item in provider: $e");
      _errorMessage = e.toString();
      return false;
    } finally {
      _isSaving = false;
      notifyListeners();
    }
  }

  /// Reorders items in the checklist locally and updates Firestore with new sequential SORT_ORDER.
  /// Assigns sequential SORT_ORDER values starting from 1.
  /// Updates UI immediately (optimistic UI update).
  /// Reverts to previous order on Firestore error and prevents conflicting reorder operations.
  Future<bool> reorderItems(int oldIndex, int newIndex) async {
    // Prevent conflicting concurrent reorder operations
    if (_isReordering) return false;
    if (oldIndex < 0 || oldIndex >= _items.length) return false;
    if (newIndex < 0 || newIndex > _items.length) return false;

    // Flutter ReorderableListView contract: when moving down, newIndex is 1 greater
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    if (oldIndex == newIndex) return true;

    // Snapshot previous state for rollback on error
    final previousItems = List<FleetChecklistModel>.from(_items);

    _isReordering = true;
    _errorMessage = null;

    try {
      // 1. Immediate optimistic UI update
      final item = _items.removeAt(oldIndex);
      _items.insert(newIndex, item);

      // Re-assign sequential SORT_ORDER starting from 1
      for (int i = 0; i < _items.length; i++) {
        _items[i] = _items[i].copyWith(sortOrder: i + 1);
      }

      // Keep viewingItem / selectedItemIndex in sync if an item is selected
      if (_viewingItem != null) {
        final idx = _items.indexWhere((e) => e.itemId == _viewingItem!.itemId);
        if (idx != -1) {
          _selectedItemIndex = idx;
          _viewingItem = _items[idx];
        }
      }

      // Notify UI immediately so the drag-drop feedback is instant
      notifyListeners();

      // 2. Determine affected items whose SORT_ORDER has changed in Firestore
      final Map<String, int> affectedItems = {};
      for (int i = 0; i < _items.length; i++) {
        final currentItem = _items[i];
        final previousItem = previousItems.firstWhere(
          (e) => e.itemId == currentItem.itemId,
          orElse: () => currentItem,
        );

        if (previousItem.sortOrder != currentItem.sortOrder) {
          affectedItems[currentItem.itemId] = currentItem.sortOrder;
        }
      }

      // If no document needs updating in Firestore, finish early
      if (affectedItems.isEmpty) {
        return true;
      }

      // 3. Persist affected items' new SORT_ORDER to Firestore using ITEM_ID
      await _service.updateItemsSortOrder(affectedItems);
      return true;
    } catch (e) {
      debugPrint("Error updating checklist sort order in provider: $e");
      // Rollback to previous order on error
      _items = previousItems;
      _errorMessage = "Failed to update item order: $e";

      if (_viewingItem != null) {
        final idx = _items.indexWhere((e) => e.itemId == _viewingItem!.itemId);
        if (idx != -1) {
          _selectedItemIndex = idx;
          _viewingItem = _items[idx];
        }
      }

      notifyListeners();
      return false;
    } finally {
      _isReordering = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

