import 'package:flutter/widgets.dart';

class SalesExecutiveHomeScreenController with ChangeNotifier {
  int _depositCount = 0;
  int _saleCount = 0;
  int _facilityCount = 0;

  int get depositCount => _depositCount;
  int get saleCount => _saleCount;
  int get facilityCount => _facilityCount;

  void incrementDeposit() {
    _depositCount++;
    notifyListeners();
  }

  void decrementDeposit() {
    if (_depositCount > 0) {
      _depositCount--;
      notifyListeners();
    }
  }

  void incrementSale() {
    _saleCount++;
    notifyListeners();
  }

  void decrementSale() {
    if (_saleCount > 0) {
      _saleCount--;
      notifyListeners();
    }
  }

  void incrementFacility() {
    _facilityCount++;
    notifyListeners();
  }

  void decrementFacility() {
    if (_facilityCount > 0) {
      _facilityCount--;
      notifyListeners();
    }
  }


  ///transferscreen

  String? selectedRoute;

  void updateSelectedRoute(String route) {
    selectedRoute = route;
    notifyListeners();
  }

  bool _isDropdownVisible = false;
  bool _isDropdownVisible2 = false;



  bool get isDropdownVisible => _isDropdownVisible;
  bool get isDropdownVisible2 => _isDropdownVisible2;

  void toggleDropdown() {
    _isDropdownVisible = !_isDropdownVisible;
    notifyListeners();
  }

  void toggleDropdown2() {
    _isDropdownVisible2 = !_isDropdownVisible2;
    notifyListeners();
  }

  /// For vehicle status,product distribution Page dropdown
  bool _isPrimaryDropdownVisible = false;
  bool _isSecondaryDropdownVisible = false;

  bool get isPrimaryDropdownVisible => _isPrimaryDropdownVisible;
  bool get isSecondaryDropdownVisible => _isSecondaryDropdownVisible;

  void togglePrimaryDropdown() {
    _isPrimaryDropdownVisible = !_isPrimaryDropdownVisible;
    notifyListeners();
  }

  void toggleSecondaryDropdown() {
    _isSecondaryDropdownVisible = !_isSecondaryDropdownVisible;
    notifyListeners();
  }



  /// increment and Decrement For Transfer To Route 102
  // increment and decrement for Tranfer PetBottles To

  List<int> itemCountsPetBottlesTo = List.generate(4, (_) => 0); // Each item value store

  void incrementPetBottlesTo(int index) {
    itemCountsPetBottlesTo[index]++;
    notifyListeners();
  }

  void decrementPetBottlesTo(int index) {
    if (itemCountsPetBottlesTo[index] > 0) {
      itemCountsPetBottlesTo[index]--;
      notifyListeners();
    }
  }

// increment and decrement for Tranfer Accessories To

  List<int> itemCountsAccessoriesTo = List.generate(5, (_) => 0); // Each item value store

  void incrementAccessoriesTo(int index) {
    itemCountsAccessoriesTo[index]++;
    notifyListeners();
  }

  void decrementAccessoriesTo(int index) {
    if (itemCountsAccessoriesTo[index] > 0) {
      itemCountsAccessoriesTo[index]--;
      notifyListeners();
    }
  }

/// increment and Decrement For Transfer From Route 102
  // increment and decrement for Tranfer PetBottles From

  List<int> itemCountsPetBottlesFrom = List.generate(4, (_) => 0); // Each item value store

  void incrementPetBottlesFrom(int index) {
    itemCountsPetBottlesFrom[index]++;
    notifyListeners();
  }

  void decrementPetBottlesFrom(int index) {
    if (itemCountsPetBottlesFrom[index] > 0) {
      itemCountsPetBottlesFrom[index]--;
      notifyListeners();
    }
  }


// increment and decrement for Tranfer Accessories From

  List<int> itemCountsAccessoriesFrom = List.generate(5, (_) => 0); // Each item value store

  void incrementAccessoriesFrom(int index) {
    itemCountsAccessoriesFrom[index]++;
    notifyListeners();
  }

  void decrementAccessoriesFrom(int index) {
    if (itemCountsAccessoriesFrom[index] > 0) {
      itemCountsAccessoriesFrom[index]--;
      notifyListeners();
    }
  }

// container remove tranferList AproveClick time
  List<int> visibleIndexes = [0, 1];

  void hideContainer(int index) {
    visibleIndexes.remove(index);
    notifyListeners();
  }

  void showContainer(int index) {
    if (!visibleIndexes.contains(index)) {
      visibleIndexes.add(index);
      notifyListeners();
    }

  }

// container remove wareHouseList AproveClick time
  List<int> visibleIndexesWare = [0, 1];

  void hideContainerWare(int index) {
    visibleIndexesWare.remove(index);
    notifyListeners();
  }

  void showContainerWare(int index) {
    if (!visibleIndexesWare.contains(index)) {
      visibleIndexesWare.add(index);
      notifyListeners();
    }
  }

  ///for customer
  String _selectedCategory = "Customers";
  String _selectedContainer = "";
  TextEditingController _searchController = TextEditingController();

  String get selectedCategory => _selectedCategory;
  String get selectedContainer => _selectedContainer;
  TextEditingController get searchController => _searchController;
  bool get isSearching => _searchController.text.isNotEmpty;

  void onContainerSelected(String container) {
    _selectedContainer = container;
    notifyListeners();
  }

  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void clearContainer() {
    _selectedContainer = "";
    _searchController.clear();
    notifyListeners();
  }

}
