import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:url_launcher/url_launcher.dart';

class SalesExecutiveScreenProvider with ChangeNotifier {
  String _selectedTab = 'Dashboard';

  String get selectedTab => _selectedTab;

  void selectTab(String tab) {
    _selectedTab = tab;
    notifyListeners();
  }

  String _driverScreenSelectedTab = 'Active';

  String get driverScreenSelectedTab => _driverScreenSelectedTab;
  void driverScreenSelectTab(String tab) {
    if (_driverScreenSelectedTab == tab) return;
    _driverScreenSelectedTab = tab;
    notifyListeners();
  }

  String _selectedCategory = "Enquiries";

  String get selectedCategory => _selectedCategory;

  void onCategorySelected(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedPhoneOrderCategory = "Pending";
  String get selectedPhoneOrderCategory => _selectedPhoneOrderCategory;

  int _selectedPhoneOrderCategoryPageIndex = 0;
  int get selectedPhoneOrderCategoryIndex =>
      _selectedPhoneOrderCategoryPageIndex;

  void setPhoneOrderCategory(String category) {
    _selectedPhoneOrderCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedPhoneOrderCategoryPageIndex = index;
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

  bool _isDateVisible = true;

  bool get isDateVisible => _isDateVisible;

  void toggleDateVisibility(bool value) {
    _isDateVisible = value;
    notifyListeners();
  }

  String _selectedCategoryy = "Enquiries";

  String get selectedCategoryy => _selectedCategoryy;

  void setSelectedCategory(String category) {
    _selectedCategoryy = category;
    notifyListeners();
  }
// search filtter salseExecutive

  // TextEditingController for search
  TextEditingController searchController = TextEditingController();

  // String to store the selected container
  String selectedContainer = "";

  // Method to clear the selected container and the search field
  void clearContainer() {
    selectedContainer = "";
    searchController.clear();
    notifyListeners(); // Notify listeners to update UI
  }

  // Method to handle container selection
  void onContainerSelected(String containerName) {
    selectedContainer = containerName;
    notifyListeners(); // Notify listeners to update UI
  }

  // StockTranfer bar function
  String currentStockTransferTab = "Pending";

  void updateStockTransferTab(String item) {
    currentStockTransferTab = item;
    notifyListeners();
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

  int _selectedIndex = 0;

  int get selectedIndex => _selectedIndex;
  void onItemTapped(int index) {
    _selectedIndex = index;
    notifyListeners();
  }
}
