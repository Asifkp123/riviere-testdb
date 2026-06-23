import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class MobileNumberProvider extends ChangeNotifier {
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController mobile1Controller = TextEditingController();
  final TextEditingController mobile2Controller = TextEditingController();
  final TextEditingController mobile3Controller = TextEditingController();
  final List<String> _mobileNumbers = [];
  final Set<int> _selectedWhatsAppIndexes = {};
  String? _manualWhatsappNumber;
  String? _lastSelectedWhatsappNumber;
  bool mobilenumer1 = false;
  bool mobilenumer2 = false;
  bool mobilenumer3 = false;
  bool mobilenumer4 = false;
  List<String> get mobileNumbers => List.unmodifiable(_mobileNumbers);
  // List<String> _mobileNumbers =[];
  void addMobileNumberOnlyOne(String number) {
    if (_mobileNumbers.isEmpty) {
      _mobileNumbers.add(number); // first time -> add
    }
    // else {
    //   _mobileNumbers[0] = number; // later -> update
    // }
    print("_mobileNumbers ${_mobileNumbers.length}");
    notifyListeners();
  }

  Set<int> get selectedWhatsAppIndexes =>
      Set.unmodifiable(_selectedWhatsAppIndexes);
  String? get manualWhatsappNumber => _manualWhatsappNumber;
  String? get lastSelectedWhatsappNumber => _lastSelectedWhatsappNumber;

  // void addMobileNumber(String number) {
  //   print("enter add mobile number $number");
  //   print("_mobileNumbers $_mobileNumbers");
  //   if(_mobileNumbers.contains(number) && _mobileNumbers.length ==1 && !mobilenumer1){
  //     print("removing mobile");
  //     _mobileNumbers.remove(number);
  //   }
  //   if (number.length == 10 && !_mobileNumbers.contains(number) && _mobileNumbers.length < 4) {
  //     _mobileNumbers.add(number);

  //     // Update corresponding bool based on count
  //     switch (_mobileNumbers.length) {
  //       case 1:
  //         mobilenumer1 = true;
  //         mobile1Controller.text = number;
  //         break;
  //       case 2:
  //         mobilenumer2 = true;
  //         mobile2Controller.text = number;
  //         break;
  //       case 3:
  //         mobilenumer3 = true;
  //         mobile3Controller.text = number;
  //         break;
  //       case 4:
  //         mobilenumer4 = true;
  //         break;
  //     }

  //     notifyListeners();
  //   }
  // }

  void addMobileNumber(String number) {
    print("enter add mobile number $number");
    print("_mobileNumbers $_mobileNumbers");

    if (_mobileNumbers.contains(number) &&
        _mobileNumbers.length == 1 &&
        !mobilenumer1) {
      print("removing mobile");
      _mobileNumbers.remove(number);
    }

    // ✅ FIX: changed 10 to 13
    if (number.length <= 13 &&
        number.isNotEmpty &&
        !_mobileNumbers.contains(number) &&
        _mobileNumbers.length < 4) {
      _mobileNumbers.add(number);
      _showSecondaryInput = false;

      switch (_mobileNumbers.length) {
        case 1:
          mobilenumer1 = true;
          mobile1Controller.text = number;
          break;
        case 2:
          mobilenumer2 = true;
          mobile2Controller.text = number;
          break;
        case 3:
          mobilenumer3 = true;
          mobile3Controller.text = number;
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
      mobilenumer1 = _mobileNumbers.isNotEmpty;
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
  bool _isPrimaryWhatsapp = false;
  bool get isPrimaryWhatsapp => _isPrimaryWhatsapp;

  void selectPrimaryAsWhatsapp(String primaryNumber) {
    _isPrimaryWhatsapp = true;
    _selectedIndex = null; // clear secondary selection
    _lastSelectedWhatsappNumber = primaryNumber;
    notifyListeners();
  }

  void setIsPrimaryWhatsapp(bool value) {
    _isPrimaryWhatsapp = value;
    notifyListeners();
  }

  void unselectPrimaryAsWhatsapp() {
    _isPrimaryWhatsapp = false;
    _lastSelectedWhatsappNumber = null;
    notifyListeners();
  }

  void selectWhatsAppIndex(int index) {
    print("oooooooooooooooooop $_selectedWhatsAppIndexes");

    // if (_selectedWhatsAppIndexes.isEmpty) {
    _selectedIndex = index;
    _manualWhatsappNumber = null;
    _isPrimaryWhatsapp = true;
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
    _isPrimaryWhatsapp = false;
    _selectedWhatsAppIndexes.remove(index);
    _lastSelectedWhatsappNumber = null;
    notifyListeners();
  }

  // void setManualWhatsApp(String number) {
  //   print("fdfdfdfdddddfddff $number");
  //   if (!_mobileNumbers.contains(number) && number.length == 10) {
  //     _selectedWhatsAppIndexes.clear();
  //     _manualWhatsappNumber = number;
  //     print("fdfdfdfdddddfddff $_manualWhatsappNumber");
  //     _lastSelectedWhatsappNumber = null;
  //     notifyListeners();
  //   }
  // }

  void setManualWhatsApp(String number) {
    if (!_mobileNumbers.contains(number) &&
        number.length <= 13 &&
        number.isNotEmpty) {
      // ✅ <= 13
      _selectedWhatsAppIndexes.clear();
      _manualWhatsappNumber = number;
      _lastSelectedWhatsappNumber = null;
      notifyListeners();
    }
  }

  setSingleWhatsappNo(String number) {
    _manualWhatsappNumber = number;
    notifyListeners();
  }

  void removeManualWhatsApp() {
    _manualWhatsappNumber = null;
    notifyListeners();
  }

  bool _showSecondaryInput = false;
  bool get showSecondaryInput => _showSecondaryInput;
  void setShowSecondaryInput(bool value) {
    _showSecondaryInput = value;
    notifyListeners();
  }

  void clearAll() {
    _showSecondaryInput = false;
    _isPrimaryWhatsapp = false;
    mobilenumer1 = false;
    mobilenumer2 = false;
    mobilenumer3 = false;
    mobilenumer4 = false;
    _mobileNumbers.clear();
    mobileController.clear();
    mobile1Controller.clear();
    mobile2Controller.clear();
    mobile3Controller.clear();
    _selectedWhatsAppIndexes.clear();
    _manualWhatsappNumber = null;
    _lastSelectedWhatsappNumber = null;
    _selectedIndex = null;
    notifyListeners();
  }

  // void changeMobileNumber(String index, String number){
  //   switch(index){
  //     case '0' : _mobileNumbers[0] == number;
  //     break;
  //     case '1' : _mobileNumbers[1] == number;
  //     break;
  //     case '2' : _mobileNumbers[2] == number;
  //     break;
  //   }
  //   notifyListeners();
  // }

  void changeMobileNumber(String index, String number) {
    switch (index) {
      case '0':
        _mobileNumbers[0] = number;
        break; // ✅ = not ==
      case '1':
        _mobileNumbers[1] = number;
        break;
      case '2':
        _mobileNumbers[2] = number;
        break;
    }
    notifyListeners();
  }
}
