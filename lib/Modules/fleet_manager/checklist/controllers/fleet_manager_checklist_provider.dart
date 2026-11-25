import 'dart:async';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:riviere/Modules/fleet_manager/checklist/models/fleet_checklist_model.dart';
import 'package:riviere/Modules/fleet_manager/checklist/services/fleet_manager_checklist_service.dart';

/// Provider managing checklist items state, listening to live Firestore updates,
/// and executing add, edit, and delete operations for Fleet Manager.
class FleetManagerChecklistProvider with ChangeNotifier {
  final FleetManagerChecklistService _service;
  StreamSubscription<List<FleetChecklistModel>>? _subscription;

  FleetManagerChecklistProvider({FleetManagerChecklistService? service})
      : _service = service ?? FleetManagerChecklistService() {
    listenToChecklist();
  }

  List<FleetChecklistModel> _items = [];
  List<FleetChecklistModel> _originalItems = [];
  bool _isLoading = true;
  bool _isSaving = false;
  bool _isSavingOrder = false;
  bool _hasOrderChanged = false;
  String? _errorMessage;
  int _selectedItemIndex = 0;
  FleetChecklistModel? _viewingItem;

  List<FleetChecklistModel> get items => _items;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
  bool get isSavingOrder => _isSavingOrder;
  bool get isReordering => _isSavingOrder;
  bool get hasOrderChanged => _hasOrderChanged;
  String? get errorMessage => _errorMessage;
  int get selectedItemIndex => _selectedItemIndex;
  FleetChecklistModel? get viewingItem => _viewingItem;
  bool get isListening => _subscription != null;

  /// Cancels live stream subscriptions and clears all loaded checklist items and viewing state.
  void clearData() {
    _subscription?.cancel();
    _subscription = null;
    _items = [];
    _originalItems = [];
    _isLoading = false;
    _isSaving = false;
    _isSavingOrder = false;
    _hasOrderChanged = false;
    _errorMessage = null;
    _selectedItemIndex = 0;
    _viewingItem = null;
    notifyListeners();
  }

  /// Starts listening to the real-time stream of checklist definitions.
  void listenToChecklist() {
    _isLoading = true;
    notifyListeners();

    _subscription?.cancel();
    _subscription = _service.streamChecklist().listen(
      (checklist) {
        // Do not overwrite local drag changes if user has unsaved order changes or is saving
        if (_hasOrderChanged || _isSavingOrder) return;

        _items = List<FleetChecklistModel>.from(checklist);
        _originalItems = List<FleetChecklistModel>.from(checklist);
        _hasOrderChanged = false;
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
        debugPrint("Error listening to FLEET_CHECKLIST_ITEMS stream: $error");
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
    String inspectionFrequency = 'not found plz edit',
    PlatformFile? photoFile,
  }) async {
    _isSaving = true;
    notifyListeners();

    try {
      await _service.addChecklistItem(
        title: title,
        description: description,
        inspectionFrequency: inspectionFrequency,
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
    String? inspectionFrequency,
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
        inspectionFrequency: inspectionFrequency,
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

  /// Deletes a checklist item from Firestore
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

  /// Reorders items in the checklist locally in memory.
  /// Assigns sequential SORT_ORDER values starting from 1.
  /// Does not write to Firestore until [saveOrder] is explicitly called.
  void reorderItems(int oldIndex, int newIndex) {
    if (_isSavingOrder) return;
    if (oldIndex < 0 || oldIndex >= _items.length) return;
    if (newIndex < 0 || newIndex > _items.length) return;

    // Flutter ReorderableListView contract: when moving down, newIndex is 1 greater
    if (oldIndex < newIndex) {
      newIndex -= 1;
    }
    if (oldIndex == newIndex) return;

    // Immediate local UI update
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

    _hasOrderChanged = _checkIfOrderChanged();
    notifyListeners();
  }

  /// Cancels pending order changes and reverts back to the original order from Firestore.
  void cancelOrderChanges() {
    if (_isSavingOrder) return;
    _items = List<FleetChecklistModel>.from(_originalItems);
    _hasOrderChanged = false;

    if (_viewingItem != null) {
      final idx = _items.indexWhere((e) => e.itemId == _viewingItem!.itemId);
      if (idx != -1) {
        _selectedItemIndex = idx;
        _viewingItem = _items[idx];
      }
    }

    notifyListeners();
  }

  /// Saves the current checklist order to Firestore.
  /// Updates only the affected items whose SORT_ORDER has changed.
  Future<bool> saveOrder() async {
    if (_isSavingOrder || !_hasOrderChanged) return false;

    _isSavingOrder = true;
    _errorMessage = null;
    notifyListeners();

    try {
      // Determine affected items whose SORT_ORDER has changed compared to _originalItems
      final Map<String, int> affectedItems = {};
      for (int i = 0; i < _items.length; i++) {
        final currentItem = _items[i];
        final origItem = _originalItems.firstWhere(
          (e) => e.itemId == currentItem.itemId,
          orElse: () => currentItem,
        );

        if (origItem.sortOrder != currentItem.sortOrder) {
          affectedItems[currentItem.itemId] = currentItem.sortOrder;
        }
      }

      if (affectedItems.isNotEmpty) {
        await _service.updateItemsSortOrder(affectedItems);
      }

      // Update baseline to match saved state
      _originalItems = List<FleetChecklistModel>.from(_items);
      _hasOrderChanged = false;
      return true;
    } catch (e) {
      debugPrint("Error saving checklist order in provider: $e");
      _errorMessage = e.toString();
      return false;
    } finally {
      _isSavingOrder = false;
      notifyListeners();
    }
  }

  bool _checkIfOrderChanged() {
    if (_items.length != _originalItems.length) return true;
    for (int i = 0; i < _items.length; i++) {
      if (_items[i].itemId != _originalItems[i].itemId) {
        return true;
      }
    }
    return false;
  }

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

