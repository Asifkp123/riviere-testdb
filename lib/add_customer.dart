import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:fl_country_code_picker/fl_country_code_picker.dart';
import 'package:intl_phone_field/countries.dart' as intl;

class MobileNumberProvider extends ChangeNotifier {
  final TextEditingController mobileController = TextEditingController();
  final TextEditingController mobile1Controller = TextEditingController();
  final TextEditingController mobile2Controller = TextEditingController();
  final TextEditingController mobile3Controller = TextEditingController();
  final TextEditingController mobile4Controller = TextEditingController();
  final List<String> _mobileNumbers = ['', '', '', ''];
  final Set<int> _selectedWhatsAppIndexes = {};
  String? _manualWhatsappNumber;
  String? _lastSelectedWhatsappNumber;
  bool mobilenumer1 = false;
  bool mobilenumer2 = false;
  bool mobilenumer3 = false;
  bool mobilenumer4 = false;

  CountryCode _inputCountryCode = const CountryCode(
    name: 'United Arab Emirates',
    code: 'AE',
    dialCode: '+971',
  );

  CountryCode _whatsappCountryCode = const CountryCode(
    name: 'United Arab Emirates',
    code: 'AE',
    dialCode: '+971',
  );

  CountryCode get inputCountryCode => _inputCountryCode;
  CountryCode get whatsappCountryCode => _whatsappCountryCode;

  int getMaxLength(dynamic country) {
    if (country == null) return 10;
    String? iso;
    String? dial;
    if (country is CountryCode) {
      iso = country.code;
      dial = country.dialCode.replaceAll('+', '').trim();
    } else if (country is String) {
      if (country.startsWith('+')) {
        dial = country.replaceAll('+', '').trim();
      } else if (country.length == 2) {
        iso = country;
      } else {
        dial = country.trim();
      }
    }

    if (iso != null && iso.isNotEmpty) {
      try {
        final match = intl.countries.firstWhere(
          (c) => c.code.toUpperCase() == iso!.toUpperCase(),
        );
        return match.maxLength;
      } catch (_) {}
    }

    if (dial != null && dial.isNotEmpty) {
      try {
        final match = intl.countries.firstWhere(
          (c) => c.dialCode == dial,
        );
        return match.maxLength;
      } catch (_) {}
    }

    return 10;
  }

  CountryCode get primaryCountryCode {
    if (_mobileNumbers.isNotEmpty) {
      return getCountryCodeFromNumber(_mobileNumbers[0]);
    }
    return _inputCountryCode;
  }

  void setInputCountryCode(CountryCode code) {
    _inputCountryCode = code;
    int maxLen = getMaxLength(code);
    if (mobileController.text.length > maxLen) {
      mobileController.text = mobileController.text.substring(0, maxLen);
    }
    notifyListeners();
  }

  void setPrimaryCountryCode(CountryCode code) {
    if (_mobileNumbers.isEmpty) {
      _inputCountryCode = code;
    } else {
      changeCountryCode(0, code);
    }
    notifyListeners();
  }

  void changeCountryCode(int index, CountryCode code) {
    if (index >= 0 && index < _mobileNumbers.length) {
      String oldDialCode = getCountryCodeFromNumber(_mobileNumbers[index]).dialCode;
      String localPart = formatToShow(_mobileNumbers[index], oldDialCode);
      int maxLen = getMaxLength(code);
      if (localPart.length > maxLen) {
        localPart = localPart.substring(0, maxLen);
      }
      _mobileNumbers[index] = localPart.isEmpty ? '' : formatToSave(localPart, code.dialCode);
      
      if (index == 0 && _isPrimaryWhatsapp) {
        _whatsappCountryCode = code;
        _manualWhatsappNumber = _mobileNumbers[0];
      }
      
      switch (index) {
        case 0:
          mobile1Controller.text = localPart;
          break;
        case 1:
          mobile2Controller.text = localPart;
          break;
        case 2:
          mobile3Controller.text = localPart;
          break;
        case 3:
          mobile4Controller.text = localPart;
          break;
      }
      notifyListeners();
    }
  }

  void setWhatsappCountryCode(CountryCode code) {
    _whatsappCountryCode = code;
    if (_manualWhatsappNumber != null && _manualWhatsappNumber!.isNotEmpty) {
      String localPart = formatToShow(_manualWhatsappNumber!, code.dialCode);
      int maxLen = getMaxLength(code);
      if (localPart.length > maxLen) {
        localPart = localPart.substring(0, maxLen);
      }
      _manualWhatsappNumber = formatToSave(localPart, code.dialCode);
    }
    notifyListeners();
  }

  String formatToSave(String number, String dialCode) {
    if (number.isEmpty) return '';
    
    // Remove all non-digits
    String cleaned = number.replaceAll(RegExp(r'\D'), '');
    String rawDial = dialCode.replaceAll('+', '');
    
    // If it starts with '00' followed by rawDial, strip '00'
    if (cleaned.startsWith('00$rawDial')) {
      cleaned = cleaned.substring(2);
    }
    // If it starts with rawDial, return '+' + cleaned
    if (cleaned.startsWith(rawDial)) {
      // Check if there is an extra '0' after the dial code (e.g. 971050...)
      String suffix = cleaned.substring(rawDial.length);
      if (suffix.startsWith('0')) {
        suffix = suffix.substring(1);
      }
      return '+$rawDial$suffix';
    }
    
    // If it starts with '0' (local prefix), strip it
    if (cleaned.startsWith('0')) {
      cleaned = cleaned.substring(1);
    }
    
    return dialCode + cleaned;
  }

  String formatToShow(String number, String dialCode) {
    if (number.isEmpty) return '';
    String rawDial = dialCode.replaceAll('+', '');
    if (number.startsWith(dialCode)) {
      return number.substring(dialCode.length);
    } else if (number.startsWith('+$rawDial')) {
      return number.substring(('+$rawDial').length);
    } else if (number.startsWith(rawDial)) {
      return number.substring(rawDial.length);
    }
    return number;
  }

  CountryCode getCountryCodeFromNumber(String number) {
    if (number.startsWith('+')) {
      for (var element in codes) {
        String dialCode = element['dial_code'] ?? '';
        if (dialCode.isNotEmpty && number.startsWith(dialCode)) {
          return CountryCode(
            name: element['name'] ?? '',
            code: element['code'] ?? '',
            dialCode: dialCode,
          );
        }
      }
    }
    return const CountryCode(
      name: 'United Arab Emirates',
      code: 'AE',
      dialCode: '+971',
    );
  }

  List<String> get mobileNumbers => List.unmodifiable(
      _mobileNumbers.where((n) => n.trim().isNotEmpty).toList());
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

  void _updateControllers() {
    mobile1Controller.clear();
    mobile2Controller.clear();
    mobile3Controller.clear();
    mobile4Controller.clear();

    for (int i = 0; i < _mobileNumbers.length; i++) {
      if (_mobileNumbers[i].isEmpty) continue;
      String dialCode = getCountryCodeFromNumber(_mobileNumbers[i]).dialCode;
      String localPart = formatToShow(_mobileNumbers[i], dialCode);
      switch (i) {
        case 0:
          mobile1Controller.text = localPart;
          break;
        case 1:
          mobile2Controller.text = localPart;
          break;
        case 2:
          mobile3Controller.text = localPart;
          break;
        case 3:
          mobile4Controller.text = localPart;
          break;
      }
    }
  }

  void addMobileNumber(String number) {
    print("enter add mobile number $number");
    print("_mobileNumbers $_mobileNumbers");
    int maxLen = getMaxLength(_inputCountryCode);

    if (!mobilenumer1) {
      if (number.isNotEmpty) {
        String numToSave = number.length > maxLen ? number.substring(0, maxLen) : number;
        String finalNumber = formatToSave(numToSave, _inputCountryCode.dialCode);
        _mobileNumbers.clear();
        _mobileNumbers.add(finalNumber);
        mobilenumer1 = true;
        _updateControllers();
      }
      notifyListeners();
      return;
    }

    if (number.length <= maxLen && number.isNotEmpty) {
      String finalNumber = formatToSave(number, _inputCountryCode.dialCode);
      if (!_mobileNumbers.contains(finalNumber) && _mobileNumbers.length < 4) {
        _mobileNumbers.add(finalNumber);
        _showSecondaryInput = false;

        switch (_mobileNumbers.length) {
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
        _updateControllers();
        _inputCountryCode = const CountryCode(
          name: 'United Arab Emirates',
          code: 'AE',
          dialCode: '+971',
        );
        notifyListeners();
      }
    }
  }

  void restoreNumbersFromDraft(
    List<String> numbers, {
    Set<int> whatsAppIndexes = const {},
    String? manualWhatsapp,
    bool isPrimaryWhatsapp = false,
  }) {
    clearAll();
    final validNumbers = numbers
        .map((n) => n.trim())
        .where((n) => n.isNotEmpty)
        .take(4)
        .toList();

    _mobileNumbers
      ..clear()
      ..addAll(validNumbers);

    mobilenumer1 = _mobileNumbers.isNotEmpty;
    mobilenumer2 = _mobileNumbers.length >= 2;
    mobilenumer3 = _mobileNumbers.length >= 3;
    mobilenumer4 = _mobileNumbers.length >= 4;

    for (final idx in whatsAppIndexes) {
      if (idx >= 0 && idx < _mobileNumbers.length) {
        _selectedWhatsAppIndexes.add(idx);
        _lastSelectedWhatsappNumber = _mobileNumbers[idx];
      }
    }

    if (manualWhatsapp != null && manualWhatsapp.trim().isNotEmpty) {
      _manualWhatsappNumber = manualWhatsapp.trim();
    }
    _isPrimaryWhatsapp = isPrimaryWhatsapp;

    _updateControllers();
    notifyListeners();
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

      _updateControllers();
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
    _whatsappCountryCode = primaryCountryCode; // copy country code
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
    int maxLen = getMaxLength(_whatsappCountryCode);
    if (!_mobileNumbers.contains(number) &&
        number.length <= maxLen &&
        number.isNotEmpty) {
      _selectedWhatsAppIndexes.clear();
      _manualWhatsappNumber = formatToSave(number, _whatsappCountryCode.dialCode);
      _lastSelectedWhatsappNumber = null;
      notifyListeners();
    }
  }

  setSingleWhatsappNo(String number) {
    _manualWhatsappNumber = formatToSave(number, _whatsappCountryCode.dialCode);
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
    for (int i = 0; i < 4; i++) {
      _mobileNumbers.add('');
    }
    mobileController.clear();
    mobile1Controller.clear();
    mobile2Controller.clear();
    mobile3Controller.clear();
    mobile4Controller.clear();
    _selectedWhatsAppIndexes.clear();
    _manualWhatsappNumber = null;
    _lastSelectedWhatsappNumber = null;
    _selectedIndex = null;
    _inputCountryCode = const CountryCode(
      name: 'United Arab Emirates',
      code: 'AE',
      dialCode: '+971',
    );
    _whatsappCountryCode = const CountryCode(
      name: 'United Arab Emirates',
      code: 'AE',
      dialCode: '+971',
    );
    notifyListeners();
  }

  void changeMobileNumber(String index, String number) {
    int idx = int.tryParse(index) ?? -1;
    if (idx >= 0 && idx < 4) {
      while (_mobileNumbers.length <= idx) {
        _mobileNumbers.add('');
      }
      CountryCode cc = getCountryCodeFromNumber(_mobileNumbers[idx]);
      int maxLen = getMaxLength(cc);
      String trimmedNumber = number.length > maxLen ? number.substring(0, maxLen) : number;
      _mobileNumbers[idx] = trimmedNumber.isEmpty ? '' : formatToSave(trimmedNumber, cc.dialCode);
      
      switch (idx) {
        case 0:
          mobilenumer1 = trimmedNumber.isNotEmpty;
          break;
        case 1:
          mobilenumer2 = trimmedNumber.isNotEmpty;
          break;
        case 2:
          mobilenumer3 = trimmedNumber.isNotEmpty;
          break;
        case 3:
          mobilenumer4 = trimmedNumber.isNotEmpty;
          break;
      }
      notifyListeners();
    }
  }

  String getRawNumberAt(int index) {
    if (index >= 0 && index < _mobileNumbers.length) {
      return _mobileNumbers[index];
    }
    return '';
  }

  void setMobileNumbers(List<String> numbers) {
    clearAll();
    for (int i = 0; i < numbers.length && i < 4; i++) {
      String rawNum = numbers[i].trim();
      if (rawNum.isNotEmpty) {
        _mobileNumbers[i] = rawNum;
        String dialCode = getCountryCodeFromNumber(rawNum).dialCode;
        String localPart = formatToShow(rawNum, dialCode);
        switch (i) {
          case 0:
            mobilenumer1 = true;
            mobile1Controller.text = localPart;
            mobileController.text = localPart;
            break;
          case 1:
            mobilenumer2 = true;
            mobile2Controller.text = localPart;
            break;
          case 2:
            mobilenumer3 = true;
            mobile3Controller.text = localPart;
            break;
          case 3:
            mobilenumer4 = true;
            mobile4Controller.text = localPart;
            break;
        }
      }
    }
    notifyListeners();
  }
}
