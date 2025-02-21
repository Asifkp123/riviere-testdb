import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';

import '../../../Constants/myColors.dart';

class AdminWebProvider with ChangeNotifier {
  String _selectedCategoryyy = "Inventory In";

  String get selectedCategoryy => _selectedCategoryyy;

  void setSelectedCategory(String category) {
    _selectedCategoryyy = category;
    notifyListeners();
  }

  ///tabbar
  String _selectedCategory = "Inventory In";
  String get selectedCategory => _selectedCategory;

  int _selectedPageIndex = 0;
  int get selectedPageIndex => _selectedPageIndex;

  // Update the selected category
  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void setPageIndex(int index) {
    _selectedPageIndex = index;
    notifyListeners();
  }

  ///store manager web

  String _selectedtab = "Pending";
  String get selectedTab => _selectedtab;

  int _selectedtabIndex = 0;
  int get selectedTabIndex => _selectedtabIndex;

  void setTab(String category) {
    _selectedtab = category;
    notifyListeners();
  }

  void setTabIndex(int index) {
    _selectedtabIndex = index;
    notifyListeners();
  }

  /// Inventory Management
  String? _selectedUnit;
  final Map<String, TextEditingController> _controllers = {};

  String? get selectedUnit => _selectedUnit;

  final List<String> productionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Purchase",
  ];

  final Map<String, List<Map<String, dynamic>>> inventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleFilled_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon',
      },
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Bottle Manufacturing Unit': [
      {
        'bgColor': greenFFBA,
        'bottleImgPath': 'assets/bottleEmpty_Img.png',
        'insideContainerColor': greenFFD9,
        'bottleText': 'Empty Two Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon',
      },
    ],
    'Purchase': [],
  };

  /// Inventory Out Management
  String? _selectedOutUnit;
  final Map<String, TextEditingController> _outControllers = {};

  String? get selectedOutUnit => _selectedOutUnit;

  final List<String> outProductionUnits = [
    "Production Unit DXB",
    "Production Unit AUH",
    "Bottle Manufacturing Unit",
    "Scrap",
  ];

  final Map<String, List<Map<String, dynamic>>> outInventoryItems = {
    'Production Unit DXB': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_five_gallon_out',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'dxb_two_gallon_out',
      },
    ],
    'Production Unit AUH': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/filledGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Filled Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_five_gallon_out',
      },
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
    'Bottle Manufacturing Unit': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
    'Scrap': [
      {
        'bgColor': redD0CA,
        'bottleImgPath': 'assets/icons/emptyGallonBottle.png',
        'insideContainerColor': redDFDB,
        'bottleText': 'Empty Five Gallon Bottle',
        'packageImg': 'assets/icons/package-received.png',
        'controllerId': 'auh_two_gallon_out',
      },
    ],
  };

  StoreManagerWebController() {
    _initControllers();
  }

  void _initControllers() {
    inventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _controllers[item['controllerId']] = TextEditingController();
        }
      }
    });

    outInventoryItems.forEach((unit, items) {
      for (var item in items) {
        if (item['controllerId'] != null) {
          _outControllers[item['controllerId']] = TextEditingController();
        }
      }
    });
  }

  TextEditingController? getController(String controllerId) {
    return _controllers[controllerId];
  }

  TextEditingController? getOutController(String controllerId) {
    return _outControllers[controllerId];
  }

  void setSelectedUnit(String? unit) {
    _selectedUnit = unit;
    _controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  void setSelectedOutUnit(String? unit) {
    _selectedOutUnit = unit;
    _outControllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  @override
  void dispose() {
    _controllers.forEach((_, controller) => controller.dispose());
    _outControllers.forEach((_, controller) => controller.dispose());
    super.dispose();
  }

  /// filter chip for store manager
  String _selectedFilter = 'All';

  String get selectedFilter => _selectedFilter;

  void setSelectedFilter(String filter) {
    _selectedFilter = filter;
    notifyListeners();
  }

  String _selectedAccessoriesFilter = 'Hot & Cool Dispenser';

  String get selectedAccessoriesFilter => _selectedAccessoriesFilter;

  void setSelectedAccessoriesFilter(String filter) {
    _selectedAccessoriesFilter = filter;
    notifyListeners();
  }

  String _selectedServiceAgreementFilter = 'New';

  String get selectedServiceAgreementFilter => _selectedServiceAgreementFilter;

  void setSelectedServiceAgreementFilter(String filter) {
    _selectedServiceAgreementFilter = filter;
    notifyListeners();
  }

  String _selectedCompanyAdjustmentFilter = 'Missing Adjustment';

  String get selectedCompanyAdjustmentFilter =>
      _selectedCompanyAdjustmentFilter;

  void setSelectedCompanyAdjustmentFilter(String filter) {
    _selectedCompanyAdjustmentFilter = filter;
    notifyListeners();
  }

  ///from date to date inventory report

  DateTime? _fromDate;
  DateTime? _toDate;

  DateTime? get fromDate => _fromDate;
  DateTime? get toDate => _toDate;

  void setFromDate(DateTime date) {
    _fromDate = date;
    notifyListeners();
  }

  void setToDate(DateTime date) {
    _toDate = date;
    notifyListeners();
  }

  ///toggle on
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

  final Map<String, TextEditingController> controllers = {};
  // String? _selectedUnit;
  //
  // String? get selectedUnit => _selectedUnit;

  void selectUnit(String? unit) {
    _selectedUnit = unit;
    notifyListeners();
  }

  void clearControllers() {
    controllers.forEach((_, controller) => controller.clear());
    notifyListeners();
  }

  int depositQuantity = 0;
  int facilityQuantity = 0;
  int saleCount = 0;
  int paidBottlesFOC = 0;
  bool isclicked = false;
  int visibleContainerCount = 0;

  void incrementPaidBottlesFOC() {
    paidBottlesFOC++;
    notifyListeners();
  }

  void decrementPaidBottlesFOC() {
    if (paidBottlesFOC > 0) {
      paidBottlesFOC--;
      notifyListeners();
    }
  }

  bool showConsumption = false;
  void setLowConsumptionButtonClicked() {
    showConsumption = !showConsumption;
    notifyListeners();
  }
}

class AdminProviderTwo with ChangeNotifier {
  String selectedStatus = 'Active'; // Initial selected value

  List<String> statusItems = ['Active', 'Inactive', 'Pending'];

  void updateSelectedStatus(String newStatus) {
    selectedStatus = newStatus;
    notifyListeners();
  }

  List<String> options; // List of options for the dropdown
  String selectedValue;

  AdminProviderTwo({
    List<String>? options,
    String? initialValue,
  })  : options =
            options ?? ['Option 1', 'Option 2', 'Option 3'], // Default options
        selectedValue = initialValue ?? 'Option 1'; // Default initia

  // Method to update the selected value
  void updateSelectedValue(String value) {
    selectedValue = value;
    notifyListeners(); // Notify listeners about the change
  }

  DateTime? _followUpDate;
  DateTime? _selectedMonth;
  DateTime? _selectedWeek;
  DateTime? _selectedDay;

  // Getters for formatted dates
  String get formattedFollowUpDate => _followUpDate != null
      ? "${_followUpDate!.day}/${_followUpDate!.month}/${_followUpDate!.year}"
      : "Select Follow Up Date";

  String get formattedSelectedMonth => _selectedMonth != null
      ? "${_selectedMonth!.month}/${_selectedMonth!.year}"
      : "Select Month";

  String get formattedSelectedWeek => _selectedWeek != null
      ? "Week ${(_selectedWeek!.day / 7).ceil()} of ${_selectedWeek!.year}"
      : "Select Week";

  String get formattedSelectedDay => _selectedDay != null
      ? "${_selectedDay!.day}/${_selectedDay!.month}/${_selectedDay!.year}"
      : "Select Day";

  // Method to select follow-up date
  Future<void> selectFollowUpDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _followUpDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _followUpDate = pickedDate;
      notifyListeners();
    }
  }

  // Method to select month
  Future<void> selectMonth(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: _selectedMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedMonth = pickedDate;
      notifyListeners();
    }
  }

  // Method to select week (you can customize this as needed)
  Future<void> selectWeek(BuildContext context) async {
    // For simplicity, we'll just use a date picker to select a day
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedWeek ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedWeek = pickedDate; // This could be the start of the week
      notifyListeners();
    }
  }

  DateTime? _selectedFromDate;
  DateTime? _selectedToDate;

  DateTime? get selectedFromDate => _selectedFromDate;
  DateTime? get selectedToDate => _selectedToDate;

  String get formattedSelectedFromDate => _selectedFromDate != null
      ? "${_selectedFromDate!.day}/${_selectedFromDate!.month}/${_selectedFromDate!.year}"
      : "From Date";

  String get formattedSelectedToDate => _selectedToDate != null
      ? "${_selectedToDate!.day}/${_selectedToDate!.month}/${_selectedToDate!.year}"
      : "To Date";

  Future<void> selectFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedFromDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> selectToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedToDate = pickedDate;
      notifyListeners();
    }
  }

  // Method to select day
  Future<void> selectDay(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: _selectedDay ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      _selectedDay = pickedDate;
      notifyListeners();
    }
  }

  String _selectedRole = "Both";

  String get selectedRole => _selectedRole;

  void selectRole(String role) {
    _selectedRole = role;
    notifyListeners();
  }

  String _selectedCategory = "New";

  String get selectedCategory => _selectedCategory;

  void selectCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  String _selectedCallLoggTabCategory = "Incoming";

  String get selectedCallLoggTabCategory => _selectedCallLoggTabCategory;

  void selectCallLoggTabCategory(String category) {
    _selectedCallLoggTabCategory = category;
    notifyListeners();
  }
}
