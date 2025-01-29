import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

class SalesmanController_SalesManager with ChangeNotifier {
  //salesmen homescreen

  /// customer home screen tabs
  String _selectedSalesMenCategory = "Pending";
  String get selectedSalesMenCategory => _selectedSalesMenCategory;

  final int _selectedSalesMenPageIndex = 0;
  int get selectedSalesMenPageIndex => _selectedSalesMenPageIndex;

  void setSalesMenCategory(String categoryn) {
    _selectedSalesMenCategory = categoryn;
    notifyListeners();
  }

  //pending List Card dropdown
  bool _isFloorListVisible1 = false;
  bool _isOrderListVisible2 = false;
  void _toggleOrderList() {
    _isOrderListVisible = !_isOrderListVisible;
  }

  void _toggleFloorList() {
    (_isFloorListVisible = !_isFloorListVisible);
  }

/********************* next ****************/
  String selectedCategory3 = "Customers";

  void onCategorySelected3(String category) {
    selectedCategory2 = category;
  }

  String selectedCategory2 = "Pending";

  void onCategorySelected(String category) {
    selectedCategory2 = category;
  }

  String _selectedCategory = "Dashboard"; // Default value

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners(); // Notify the UI of the change
  }
  String _selectedForsalesExeCustCategory = "All Customers"; // Default value

  String get selectedForsalesExeCustCategory => _selectedForsalesExeCustCategory;

  void selectForsalesExeCustCategory(String category) {
    _selectedForsalesExeCustCategory = category;
    notifyListeners(); // Notify the UI of the change
  }

  List<bool> _isExpandedList = List.filled(10, false); // Assuming 5 items

  bool isExpanded(int index) => _isExpandedList[index];

  void toggle(int index) {
    _isExpandedList[index] = !_isExpandedList[index];
    notifyListeners();
  }

  bool? isUpdateDeliveryTime;
  bool? is220mlselected;
  bool? is300mlselected;
  bool? is500mlselected;
  bool? showServiveAgreementUpdate;
  bool? isShowSearchList;
  void showSearchList() {
    isShowSearchList = true;
    notifyListeners();
  }

  void showEditButton() {
    isUpdateDeliveryTime = true;
    notifyListeners();
  }

  void showServiceAgreementUpdate() {
    showServiveAgreementUpdate = true;
    notifyListeners();
  }

  void select200ml() {
    is220mlselected = true;
    notifyListeners();
  }

  void unSelect200ml() {
    is220mlselected = false;
    notifyListeners();
  }

  void unSelect300ml() {
    is300mlselected = false;
    notifyListeners();
  }

  void unSelect500ml() {
    is500mlselected = false;
    notifyListeners();
  }

  void unSelect1L() {
    is1Lselected = false;
    notifyListeners();
  }

  void select300ml() {
    is300mlselected = true;
    notifyListeners();
  }

  void select500ml() {
    is500mlselected = true;
    notifyListeners();
  }

  void select1L() {
    is1Lselected = true;
    notifyListeners();
  }

  bool? is1Lselected;

  int _sale500mlCount = 1;

  int get sales500mlCount => _sale500mlCount;
  void increment500mlSale() {
    _sale500mlCount++;
    notifyListeners();
  }

  void decrement500mlSale() {
    if (_sale500mlCount > 0) {
      _sale500mlCount--;
      notifyListeners();
    }
  }

  int _sale220mlCount = 1;

  int get sales220mlCount => _sale220mlCount;
  void increment220mlSale() {
    _sale220mlCount++;
    notifyListeners();
  }

  void decrement220mlSale() {
    if (_sale220mlCount > 0) {
      _sale220mlCount--;
      notifyListeners();
    }
  }

  int _sale300mlCount = 1;

  int get sales300mlCount => _sale300mlCount;
  void increment300mlSale() {
    _sale300mlCount++;
    notifyListeners();
  }

  void decrement300mlSale() {
    if (_sale300mlCount > 0) {
      _sale300mlCount--;
      notifyListeners();
    }
  }

  int _sale1LCount = 1;

  int get sales1LCount => _sale1LCount;
  void increment1LSale() {
    _sale1LCount++;
    notifyListeners();
  }

  void decrement1LSale() {
    if (_sale1LCount > 0) {
      _sale1LCount--;
      notifyListeners();
    }
  }

  //linear progress

  bool _isFloorListVisible = false;
  bool _isOrderListVisible = false;

  bool get isFloorListVisible => _isFloorListVisible;
  bool get isOrderListVisible => _isOrderListVisible;

  void toggleFloorListVisibility() {
    _isFloorListVisible = !_isFloorListVisible;
    notifyListeners();
  }

  void toggleOrderListVisibility() {
    _isOrderListVisible = !_isOrderListVisible;
    notifyListeners();
  }

  // void toggleMode() {
  //   _selectedMode = _selectedMode == "Expand" ? "Compact" : "Expand";
  //   notifyListeners();
  // }

  int _saleCount = 5;

  int get saleCount => _saleCount;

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

  int _facilityCount = 0;

  int get facilityCount => _facilityCount;

  void incrementfacility() {
    _facilityCount++;
    notifyListeners();
  }

  void decrementfacility() {
    if (_facilityCount > 0) {
      _facilityCount--;
      notifyListeners();
    }
  }

  DateTime _selectedDate = DateTime.now(); // Default to current date

  // Getter
  DateTime get selectedDate => _selectedDate;

  // Method to update the date
  void updateDate(DateTime date) {
    _selectedDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesReportFromDate; // Default to current date
  DateTime? _selectedSalesReportToDate;
  // Getter
  DateTime? get selectedSalesReportFromDate => _selectedSalesReportFromDate;
  DateTime? get selectedSalesReportToDate => _selectedSalesReportToDate;

  // Method to update the date
  void salesReportFromDate(DateTime? date) {
    _selectedSalesReportFromDate = date;
    notifyListeners();
  }

  void salesReportToDate(DateTime date) {
    _selectedSalesReportToDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsFromDate; // Default to current date

  // Getter
  DateTime? get selectedSalesDetailsFromDate => _selectedSalesDetailsFromDate;

  // Method to update the date
  void salesDetailsFromDate(DateTime? date) {
    _selectedSalesDetailsFromDate = date;
    notifyListeners();
  }

  DateTime? _selectedSalesDetailsToDate; // Default to current date

  DateTime? _selectedfromDate; // Default to current date

  // Getter
  DateTime? get selectedfromDate => _selectedfromDate;

  // Method to update the date
  void fromDate(DateTime? date) {
    _selectedfromDate = date;
    notifyListeners();
  }

  DateTime? _selectedToDate; // Default to current date

  // Getter
  DateTime? get selectedToDate => _selectedToDate;

  // Method to update the date
  void toDate(DateTime? date) {
    _selectedToDate = date;
    notifyListeners();
  }

  // Progress bars
  List<ProgressBarItem> _progressBars = [
    ProgressBarItem(percentage1: 50, percentage2: 30, percentage3: 20),
    ProgressBarItem(percentage1: 40, percentage2: 35, percentage3: 25),
    ProgressBarItem(percentage1: 60, percentage2: 20, percentage3: 20),
    ProgressBarItem(percentage1: 70, percentage2: 15, percentage3: 15),
    // ProgressBarItem(percentage1: 80, percentage2: 10, percentage3: 10),
  ];

  List<ProgressBarItem> get progressBars => _progressBars;

  void updateProgressBar(int index, ProgressBarItem item) {
    if (index >= 0 && index < _progressBars.length) {
      _progressBars[index] = item;
      notifyListeners();
    }
  }

  void addProgressBar(ProgressBarItem item) {
    _progressBars.add(item);
    notifyListeners();
  }

  void removeProgressBar(int index) {
    if (index >= 0 && index < _progressBars.length) {
      _progressBars.removeAt(index);
      notifyListeners();
    }
  }



  DateTime? selectedFromDateSalesManager;
  DateTime? selectedToDateSalesManager;

  Future<void> selectFromDate(BuildContext context) async {
    final dateProvider = Provider.of<SalesmanController_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedFromDateSalesManager,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedFromDateSalesManager) {
      dateProvider.salesManagerFromDate(picked); // Update the date via provider
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    final dateProvider = Provider.of<SalesmanController_SalesManager>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateSalesManager,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDateSalesManager) {
      dateProvider.salesManagerToDate(picked); // Update the date via provider
    }
  }

  void salesManagerFromDate(DateTime? date) {
    selectedFromDateSalesManager = date;
    notifyListeners();
  }

  void salesManagerToDate(DateTime? date) {
    selectedToDateSalesManager = date;
    notifyListeners();
  }

  ///for route
  // int _openDropdownIndex = -1;
  //
  // int get openDropdownIndex => _openDropdownIndex;
  //
  // void toggleDropdown(int index) {
  //   // If the clicked dropdown is already open, close it by setting -1
  //   if (_openDropdownIndex == index) {
  //     _openDropdownIndex = -1;
  //   } else {
  //     _openDropdownIndex = index;
  //   }
  //   notifyListeners();
  // }
  // Use a Set to track open dropdown indices
  final Set<int> _openDropdownIndices = {};

  Set<int> get openDropdownIndices => _openDropdownIndices;

  // Toggle the state of a specific dropdown
  void toggleDropdown(int index) {
    if (_openDropdownIndices.contains(index)) {
      // If the dropdown is already open, remove it from the Set (close it)
      _openDropdownIndices.remove(index);
    } else {
      // Otherwise, add it to the Set (open it)
      _openDropdownIndices.add(index);
    }
    notifyListeners();
  }

  // Check if a dropdown is open
  bool isDropdownOpen(int index) {
    return _openDropdownIndices.contains(index);
  }
///main dropdown
  // Store the location that has the expanded floor list
  String? openLocation;

  // Method to toggle visibility of the floor list
  void toggleLocationFloorVisibility(String locationName) {
    // If the same location is clicked again, close it
    if (openLocation == locationName) {
      openLocation = null;
    } else {
      openLocation = locationName;
    }
    notifyListeners(); // Notify listeners to rebuild the UI
  }

  // Method to check visibility for a specific location
  bool isLocationFloorVisible(String locationName) {
    return openLocation == locationName;
  }
  /// whatsApp Navigation Function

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

  /// phone Navigation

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

  /// Method to launch Google

  Future<void> launchGoogleMaps() async {
    const String googleMapsUrl = "https://www.google.com/maps";

    if (await canLaunch(googleMapsUrl)) {
      await launch(googleMapsUrl);
    } else {
      throw "Could not open the map.";
    }
  }

}



// Progress bar item class
class ProgressBarItem {
  final double percentage1;
  final double percentage2;
  final double percentage3;

  ProgressBarItem({
    required this.percentage1,
    required this.percentage2,
    required this.percentage3,
  });



}
