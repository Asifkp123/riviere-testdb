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
  String? _errorMessage;
  int _selectedItemIndex = 0;
  FleetChecklistModel? _viewingItem;

  List<FleetChecklistModel> get items => _items;
  bool get isLoading => _isLoading;
  bool get isSaving => _isSaving;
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

  @override
  void dispose() {
    _subscription?.cancel();
    super.dispose();
  }
}

