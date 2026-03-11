import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../modalClass/Focrequest.dart';

class RouteProvider with ChangeNotifier {
  //Add Salesmen
  int _selectedIndex = -1;
  int _selectedCustomerIndex = -1;
  int _selectedExecutiveIndex = -1;
  int get selectedExecutiveIndex => _selectedExecutiveIndex;
  int get selectedIndex => _selectedIndex;
  int get selectedCustomerIndex => _selectedCustomerIndex;
  bool? selectedCustomer;
  bool? selectedExecutive;

  void setSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
  void removeValueAtIndex(int index) {
    if (index >= 0 && index < valuesMissingCountFoc.length) {
      valuesMissingCountFoc.removeAt(index);
      notifyListeners();
    }
  }
  void setSelectedCustomerIndex(int index) {
    _selectedCustomerIndex = index;
    selectedCustomer = true;
    notifyListeners();
  }


  List<int> _selectedCustomerIndexes = [];
  List<int> get selectedCustomerIndexes => _selectedCustomerIndexes;

  void toggleSelectedCustomerIndex(int index) {
    if (_selectedCustomerIndexes.contains(index)) {
      _selectedCustomerIndexes.remove(index);
    } else {
      _selectedCustomerIndexes.add(index);
    }
    notifyListeners();
  }


  void setSelectedExecutiveIndex(int index) {
    _selectedExecutiveIndex = index;
    selectedExecutive = true;
    notifyListeners();
  }
  //next

  final List<String> _selectedItemsRoute1 = [];
  bool _isDropdownOpenRoute1 = false;

  final List<String> _selectedItemsRoute2 = [];
  bool _isDropdownOpenRoute2 = false;

  // RouteProvider();

  List<String> get selectedItemsRoute1 => _selectedItemsRoute1;
  bool get isDropdownOpenRoute1 => _isDropdownOpenRoute1;

  List<String> get selectedItemsRoute2 => _selectedItemsRoute2;
  bool get isDropdownOpenRoute2 => _isDropdownOpenRoute2;

  void toggleDropdownRoute1() {
    _isDropdownOpenRoute1 = !_isDropdownOpenRoute1;
    notifyListeners();
  }

  void toggleDropdownRoute2() {
    _isDropdownOpenRoute2 = !_isDropdownOpenRoute2;
    notifyListeners();
  }

  void toggleItemSelectionRoute1(String item) {
    if (_selectedItemsRoute1.contains(item)) {
      _selectedItemsRoute1.remove(item);
    } else {
      _selectedItemsRoute1.add(item);
    }
    notifyListeners();
  }

  void toggleItemSelectionRoute2(String item) {
    if (_selectedItemsRoute2.contains(item)) {
      _selectedItemsRoute2.remove(item);
    } else {
      _selectedItemsRoute2.add(item);
    }
    notifyListeners();
  }

  String getDisplayTextRoute1(String title) {
    if (_selectedItemsRoute1.isEmpty) {
      return title;
    } else {
      return _selectedItemsRoute1.join(', ');
    }
  }

  String getDisplayTextRoute2(String title) {
    if (_selectedItemsRoute2.isEmpty) {
      return title;
    } else {
      return _selectedItemsRoute2.join(', ');
    }
  }

  String _selectedCategory = "Customers";

  String get selectedCategory => _selectedCategory;

  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  ///show more button

  int _itemCount = 4;
  final List<String> _customers = [
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
    'Muhammed Al Waris P Khamarudheen',
  ];

  int get itemCount => _itemCount;
  List<String> get customers => _customers;

  void loadMoreItems() {
    _itemCount = _customers.length;
    notifyListeners();
  }

  ///request for create route tabs

  String _selectedRouteCategory = "Requests";
  String get selectedRouteCategory => _selectedRouteCategory;

  int _selectedRouteCategoryPageIndex = 0;
  int get selectedRouteCategoryPageIndex => _selectedRouteCategoryPageIndex;

  void setRouteCategory(String category) {
    _selectedRouteCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedRouteCategoryPageIndex = index;
    notifyListeners();
  }


  // whatsApp Navigation Function

  Future<void> launchWhatsApp() async {
    try {
      final Uri whatsappUri = Uri.parse("whatsapp://send?phone=917034756547");

      if (!await launchUrl(whatsappUri,
          mode: LaunchMode.externalNonBrowserApplication)) {
        // If WhatsApp app fails, try web version
        final Uri webWhatsappUri = Uri.parse('https://wa.me/917034756547');
        if (!await launchUrl(webWhatsappUri,
            mode: LaunchMode.externalApplication)) {
          throw 'Erorr';
        }
      }
    } catch (e) {
      print('Error: $e');
    }
  }

  // phone Navigation

  Future<void> launchPhoneDialer() async {
    try {
      final Uri phoneUri = Uri.parse("tel:+917994152461");
      if (!await launchUrl(phoneUri, mode: LaunchMode.externalApplication)) {
        throw 'Error launching phone dialer';
      }
    } catch (e) {
      print('Error:$e');
    }
  }

  // Method to launch Google

  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }


  // increment and decre... function for Missing Adjustment page
  List<int> valuesMissingCount = List.generate(
      5, (index) => 0);


  void incrementMissing(int index) {
    valuesMissingCount[index]++;
    notifyListeners();
  }


  void decrementMissing(int index) {
    if (valuesMissingCount[index] > 0) {
      valuesMissingCount[index]--;
    }
    notifyListeners();
  }

  // increment and decre... function for Foc page
  List<int> valuesMissingCountFoc = List.generate(
      4, (index) => 0);


  void incrementMissingFoc(int index) {
    valuesMissingCountFoc[index]++;
    notifyListeners();
  }
  void initializeMissingCountFromFOC(List<FOCCombinedModel> focList) {
    valuesMissingCountFoc.clear();
    for (int i = 0; i < focList.length; i++) {
      int initialValue = focList[i].numberOfBottles ?? 0;
      valuesMissingCountFoc.add(initialValue);
    }
    notifyListeners();
  }

  void decrementMissingFoc(int index) {
    if (valuesMissingCountFoc[index] > 0) {
      valuesMissingCountFoc[index]--;
    }
    notifyListeners();
  }
  void resetIncrementValue(int index) {
    if (index >= 0 && index < valuesMissingCountFoc.length) {
      valuesMissingCountFoc[index] = 0;
      notifyListeners();
    }
  }

  List<bool> isSelected = List.generate(5, (_) => false);

  void toggleSelectedCustomerIndexx(int index) {
    isSelected[index] = !isSelected[index];
    notifyListeners();
  }

  bool getSelectedState(int index) {
    return isSelected[index];
  }

  // Pet Bottle FOC Adjustment
  Map<int, Map<String, int>> petBottleFocCounts = {};

  void initializePetBottleCounts(List<FOCCombinedModel> focList) {
    petBottleFocCounts.clear();
    for (int i = 0; i < focList.length; i++) {
      if (focList[i].petBottleProducts != null) {
        Map<String, int> products = {};
        focList[i].petBottleProducts!.forEach((key, value) {
          final data = value as Map<String, dynamic>;
          products[key] = (data['FOC_QUANTITY'] as num?)?.toInt() ?? 0;
        });
        petBottleFocCounts[i] = products;
      }
    }
    notifyListeners();
  }

  void incrementPetBottleFoc(int index, String productKey) {
    if (petBottleFocCounts.containsKey(index) &&
        petBottleFocCounts[index]!.containsKey(productKey)) {
      petBottleFocCounts[index]![productKey] =
          petBottleFocCounts[index]![productKey]! + 1;
      notifyListeners();
    }
  }

  void decrementPetBottleFoc(int index, String productKey) {
    if (petBottleFocCounts.containsKey(index) &&
        petBottleFocCounts[index]!.containsKey(productKey) &&
        petBottleFocCounts[index]![productKey]! > 0) {
      petBottleFocCounts[index]![productKey] =
          petBottleFocCounts[index]![productKey]! - 1;
      notifyListeners();
    }
  }
}
