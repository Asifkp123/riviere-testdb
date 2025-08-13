import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MobileNumberProvider extends ChangeNotifier {
  final TextEditingController mobileController = TextEditingController();
  final List<String> _mobileNumbers = [];
  final Set<int> _selectedWhatsAppIndexes = {};
  String? _manualWhatsappNumber;
  String? _lastSelectedWhatsappNumber;
  bool mobilenumer1 = false;
  bool mobilenumer2 = false;
  bool mobilenumer3 = false;
  bool mobilenumer4 = false;
  List<String> get mobileNumbers => List.unmodifiable(_mobileNumbers);
  Set<int> get selectedWhatsAppIndexes =>
      Set.unmodifiable(_selectedWhatsAppIndexes);
  String? get manualWhatsappNumber => _manualWhatsappNumber;
  String? get lastSelectedWhatsappNumber => _lastSelectedWhatsappNumber;

  void addMobileNumber(String number) {
    if (number.length == 10 &&
        !_mobileNumbers.contains(number) &&
        _mobileNumbers.length < 4) {
      _mobileNumbers.add(number);

      // Update corresponding bool based on count
      switch (_mobileNumbers.length) {
        case 1:
          mobilenumer1 = true;
          break;
        case 2:
          mobilenumer2 = true;
          break;
        case 3:
          mobilenumer3 = true;
          break;
        case 4:
          mobilenumer4 = true;
          break;
      }

      notifyListeners();
    }
  }

  void removeMobileNumber(int index) {
    if (index >= 0 && index < _mobileNumbers.length) {
      final removed = _mobileNumbers.removeAt(index);
      _selectedWhatsAppIndexes.remove(index);
      _selectedWhatsAppIndexes.removeWhere((i) => i >= _mobileNumbers.length);

      if (_lastSelectedWhatsappNumber == removed) {
        _lastSelectedWhatsappNumber = null;
      }

      // Recalculate bools
      mobilenumer1 = _mobileNumbers.length >= 1;
      mobilenumer2 = _mobileNumbers.length >= 2;
      mobilenumer3 = _mobileNumbers.length >= 3;
      mobilenumer4 = _mobileNumbers.length >= 4;

      notifyListeners();
    }
  }

  // void removeMobileNumber(int index) {
  //   if (index >= 0 && index < _mobileNumbers.length) {
  //     final removed = _mobileNumbers.removeAt(index);
  //     _selectedWhatsAppIndexes.remove(index);
  //     _selectedWhatsAppIndexes.removeWhere((i) => i >= _mobileNumbers.length);

  //     if (_lastSelectedWhatsappNumber == removed) {
  //       _lastSelectedWhatsappNumber = null;
  //     }
  //     notifyListeners();
  //   }
  // }

  int? _selectedIndex;

  int? get selectedIndex => _selectedIndex;

  void selectWhatsAppIndex(int index) {
    print("oooooooooooooooooop $_selectedWhatsAppIndexes");

    // if (_selectedWhatsAppIndexes.isEmpty) {
      _selectedIndex = index;
      _manualWhatsappNumber = null;
      _selectedWhatsAppIndexes.clear();
      _selectedWhatsAppIndexes.add(index);
      _lastSelectedWhatsappNumber = _mobileNumbers[index];
      notifyListeners();
    // }

  }

  void unselectWhatsAppIndex(int index) {
    if (_selectedIndex == index) {
      _selectedIndex = null;
      notifyListeners();
    }
    _selectedWhatsAppIndexes.remove(index);
    _lastSelectedWhatsappNumber = null;
    notifyListeners();
  }

  void setManualWhatsApp(String number) {
    print("fdfdfdfdddddfddff $number");
    if (!_mobileNumbers.contains(number) &&
        number.length == 10) {
      _selectedWhatsAppIndexes.clear();
      _manualWhatsappNumber = number;
      _lastSelectedWhatsappNumber = null;
      notifyListeners();
    }
  }

  void removeManualWhatsApp() {
    _manualWhatsappNumber = null;
    notifyListeners();
  }

  void clearAll() {
     mobilenumer1 = false;
     mobilenumer2 = false;
     mobilenumer3 = false;
     mobilenumer4 = false;
    _mobileNumbers.clear();
     mobileController.clear();
    _selectedWhatsAppIndexes.clear();
    _manualWhatsappNumber = null;
    _lastSelectedWhatsappNumber = null;
     _selectedIndex = null;
    notifyListeners();
  }
}
