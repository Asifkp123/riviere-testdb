import 'dart:typed_data';
import 'package:flutter/foundation.dart';
import 'package:http/http.dart' as http;
import 'package:universal_html/html.dart' as html;
import 'package:riviere/utils/api_urls.dart';
import 'package:riviere/Services/firestore_logger.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:month_picker_dialog/month_picker_dialog.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Models/WaterPriceRequestModel.dart';
import 'package:riviere/Modules/SalesManager/modalClass/Focrequest.dart';

class GeneralProvider extends ChangeNotifier {
  String selectedcreditsettlementdate = '';

  void selectCreditSettlementDate(String date) {
    selectedcreditsettlementdate = date;
    notifyListeners();
  }

  TextEditingController fromDateControllerForBrachHome =
      TextEditingController();
  TextEditingController toDateControllerForBrachHome = TextEditingController();

  DateTime? selectedFromDateBranchHome;
  DateTime? selectedToDateBranchHome;

  Future<void> fromeDatepickerForBranchHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateBranchHome) {
      selectedFromDateBranchHome = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForBranchHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateBranchHome) {
      selectedToDateBranchHome = picked;
      notifyListeners();
    }
  }

  // Toggle for sales exicutive active,vacation,leave  GM.........
  int _selectedSalesIndex = 0;

  int get selectedSalesIndex => _selectedSalesIndex;

  void updateSelectedSalesIndex(int index) {
    _selectedSalesIndex = index;
    notifyListeners();
  }

  // toggle vacation leave..........
  int _selectedDriverGMIndex = 0;

  int get selectedDriverGMIndex => _selectedDriverGMIndex;

  void updateSelectedDriverGMIndex(int index) {
    _selectedDriverGMIndex = index;
    notifyListeners();
  }

// sales men gm vacation leave............
  int _selectedSalesMenGMIndex = 0;

  int get selectedSalesMenGMIndex => _selectedSalesMenGMIndex;

  void updateSelectedSalesMenGMIndex(int index) {
    _selectedSalesMenGMIndex = index;
    notifyListeners();
  }

  // Region selection
  void updateSelection(int index) {
    notifyListeners();
  }

  //Rigio selection index salesExicutive
  int selectedIndex = 0;
  void setSelectedIndex(int index) {
    selectedIndex = index;
    notifyListeners();
  }

  // Salesmen selection index
  int selectedSalesMenIndex = 0;

  void setSelectedSalesMenIndex(int index) {
    selectedSalesMenIndex = index;
    notifyListeners();
  }

  // Driver selection index Gm
  int selectedDriverIndex = 0; // Default selected driver index

  void setSelectedDriverIndex(int index) {
    selectedDriverIndex = index;
    notifyListeners();
  }

  // Toggle For SalesExicutive view Gm

  int _selectedToggleIndex = 0;
  int get selectedToggleIndex => _selectedToggleIndex;

  void updateToggleIndex(int index) {
    _selectedToggleIndex = index;
    notifyListeners();
  }

  //Customer Toggle

  String _currentCustomerTab = 'Active Customers';
  String get currentCustomerTab => _currentCustomerTab;

  void updateCustomerTab(String item) {
    _currentCustomerTab = item;
    notifyListeners();
  }

  String _selectedEmp = 'All';

  String get selectedEmp => _selectedEmp;

  void setSelectedEmp(String employee) {
    _selectedEmp = employee;
    notifyListeners();
  }

  String selectedcreditsettlementdatee = '';

  void selectCreditSettlementDatee(String date) {
    selectedcreditsettlementdate = date;
    notifyListeners();
  }

  String selectedFilter = "All";

  void updateFilter(String filter) {
    selectedFilter = filter;
    notifyListeners();
  }

  String selectedcredit = "All";

  void updateCreditfilt(String filter) {
    selectedcredit = filter;
    notifyListeners();
  }

  String selectedcustfilt = "All";

  void updateCustfilt(String filter) {
    selectedcustfilt = filter;
    notifyListeners();
  }

  String selectedsettlementdate = '';

  void selectSettlementDate(String date) {
    selectedsettlementdate = date;
    notifyListeners();
  }

  bool _isExpanded = false;

  bool get isExpanded => _isExpanded;

  void toggleExpansion() {
    _isExpanded = !_isExpanded;
    notifyListeners();
  }

  int _selectedIndex = -1;

  int get selectedIndexx => _selectedIndex;

  void updateSelectedIndex(int index) {
    _selectedIndex = index;
    notifyListeners();
  }

  bool isSelected(int index) {
    return _selectedIndex == index;
  }

  // Date picker for Branch home page

  Future<void> fromeDatepickerForGeneralHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateBranchHome) {
      selectedFromDateBranchHome = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForGeneralHome(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateBranchHome ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateBranchHome) {
      selectedToDateBranchHome = picked;
      notifyListeners();
    }
  }

  DateTime? selectedFromDateInSalesRout;
  DateTime? selectedToDateInSalesRout;

  Future<void> fromeDatepickerForSalesRoute(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateInSalesRout ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateInSalesRout) {
      selectedFromDateInSalesRout = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForSalesRoute(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateInSalesRout ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateInSalesRout) {
      selectedToDateInSalesRout = picked;
      notifyListeners();
    }
  }
  // for  product wise  sales report

  DateTime? selectedFromDateProductPage;
  DateTime? selectedToDateProductPage;

  Future<void> fromeDatepickerForProductPage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateProductPage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateProductPage) {
      selectedFromDateProductPage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForProductPage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateProductPage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateProductPage) {
      selectedToDateProductPage = picked;
      notifyListeners();
    }
  }

  /// filterbutton for homescreen

  String selectedFilterBtn = "All";

  void updateFilterBtn(String filter) {
    selectedFilterBtn = filter;
    notifyListeners();
  }

  DateTime? selectedStatusFromDate;
  void fromDateCurrentStatus(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStatusFromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStatusFromDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  DateTime? selectedStatusToDate;

  void toDateCurrentStatus(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: selectedStatusToDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (pickedDate != null) {
      selectedStatusToDate = pickedDate;
      notifyListeners(); // Notify widgets of the change
    }
  }

  String selectedFiltersts = "ALL";

  void updateFilterStatus(String filter) {
    selectedFiltersts = filter;
    notifyListeners();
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

  // Tab bar for Missing And ExcessPage
  String _selectedCategoryForMissingExcess = "Missing";
  int _pageIndex = 0;

  String get selectedCategoryForMissingExcessPage =>
      _selectedCategoryForMissingExcess;

  void setSelectedCattegory(String category) {
    if (_selectedCategoryForMissingExcess != category) {
      _selectedCategoryForMissingExcess = category;
      notifyListeners();
    }
  }

  int get pageIndex => _pageIndex;

  void setPageIndexForMissingExcess(int index) {
    if (_pageIndex != index) {
      _pageIndex = index;
      notifyListeners();
    }
  }

  DateTime? selectedFromDateMissingpage;
  DateTime? selectedToDateMissingpage;

  Future<void> fromeDatepickerForMissingpage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateMissingpage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateMissingpage) {
      selectedFromDateMissingpage = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForMissingpage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateMissingpage ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateMissingpage) {
      selectedToDateMissingpage = picked;
      notifyListeners();
    }
  }

  // increment and decre... function for Missing Adjustment page
  List<int> values =
      List.generate(5, (index) => 0); // Initial values set to 0 for 5 items

  // Increment function for a specific index
  void increment(int index) {
    values[index]++;
    notifyListeners(); // Notify widgets to rebuild
  }

  // Decrement function for a specific index
  void decrement(int index) {
    if (values[index] > 0) {
      values[index]--;
    }
    notifyListeners();
  }

  List<bool> isAdjusted = List.generate(5, (index) => false);

  void markAsAdjusted(int index) {
    isAdjusted[index] = true; // Mark this index as adjusted
    notifyListeners(); // Notify widgets to rebuild
  }

  //for missing adjustment

  // int _count = 1; // Initial count value
  //
  // int get count => _count;
  //
  // void incrementMA() {
  //   _count++;
  //   notifyListeners(); // Notify listeners about state changes
  // }
  //
  // void decrementMA() {
  //   if (_count > 0) {
  //     _count--;
  //     notifyListeners(); // Notify listeners about state changes
  //   }
  // }
  final Map<int, int> _itemCounts = {}; // Map to store counts for each item

  int getCount(int index) => _itemCounts[index] ?? 1; // Default count is 1

  void incrementMA(int index) {
    _itemCounts[index] = (_itemCounts[index] ?? 1) + 1;
    notifyListeners();
  }

  void decrementMA(int index) {
    if ((_itemCounts[index] ?? 1) > 0) {
      _itemCounts[index] =
          ((_itemCounts[index]! - 1).clamp(0, double.infinity)).toInt();
      notifyListeners();
    }
  }

  ///for sales route

  TextEditingController fromDateController = TextEditingController();
  TextEditingController toDateController = TextEditingController();

  DateTime? selectedFromDateMA;
  DateTime? selectedToDateMA;

  Future<void> selectFromDateMA(BuildContext context) async {
    final dateProvider = Provider.of<GeneralProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedFromDateMA,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedFromDateMA) {
      dateProvider.adminFromDateMA(picked);
    }
  }

  Future<void> selectToDateMA(BuildContext context) async {
    final dateProvider = Provider.of<GeneralProvider>(context, listen: false);
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: dateProvider.selectedToDateMA,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != dateProvider.selectedToDateMA) {
      dateProvider.adminToDateMA(picked);
    }
  }

  void adminFromDateMA(DateTime? date) {
    selectedFromDateMA = date;
    notifyListeners();
  }

  void adminToDateMA(DateTime? date) {
    selectedToDateMA = date;
    notifyListeners();
  }

  int _selectedIndexsales = 0;

  int get selectedIndexsales => _selectedIndexsales;

  void setSelectedIndexSales(int index) {
    _selectedIndexsales = index;
    notifyListeners(); //
  }

  TextEditingController fromDateControllerForSalesReportTab =
      TextEditingController();
  TextEditingController toDateControllerForSalesReportTab =
      TextEditingController();

  DateTime? selectedFromDateSalesReportTab;
  DateTime? selectedToDateSalesReportTab;

  Future<void> fromeDatepickerForSalesReportTabPage(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesReportTab ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesReportTab) {
      selectedFromDateSalesReportTab = picked;
      notifyListeners();
    }
  }

  Future<void> ToDatepickerForSalesReportTabPage(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesReportTab ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesReportTab) {
      selectedToDateSalesReportTab = picked;
      notifyListeners();
    }
  }

  String _currentItem = 'Creditors';
  String get currentItem => _currentItem;

  // Function to update the selected tab
  void creditReportScreenTabString(String tabName) {
    _currentItem = tabName;
    notifyListeners();
  }
// Date Picker For New Customer

  Future<void> selectFromDatee(BuildContext context) async {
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

  Future<void> selectToDatee(BuildContext context) async {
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
// Region Selection For NewCustomer

  //Rigio selection index
  int selectedIndexForNewCustomer = 0;

  void setSelectedIndexForCustomer(int index) {
    selectedIndexForNewCustomer = index;
    notifyListeners();
  }

  // selected date and month and weeck for Agent CRM GM,,,,,,,,,,,,,,,,,,,,,,,,,,

  DateTime? CRM_GM_AGENT_followUpDate;
  DateTime? CRM_GM_AGENT_selectedMonth;
  DateTime? CRM_GM_AGENT_selectedWeek;
  DateTime? CRM_GM_AGENT_selectedDay;

  // Getters for formatted dates
  String get CRM_GM_AGENT_formattedFollowUpDate => CRM_GM_AGENT_followUpDate !=
          null
      ? "${CRM_GM_AGENT_followUpDate!.day}/${CRM_GM_AGENT_followUpDate!.month}/${CRM_GM_AGENT_followUpDate!.year}"
      : "Select Follow Up Date";

  String get CRM_GM_AGENT_formattedSelectedMonth => CRM_GM_AGENT_selectedMonth !=
          null
      ? "${CRM_GM_AGENT_selectedMonth!.month}/${CRM_GM_AGENT_selectedMonth!.year}"
      : "Select Month";

  String get CRM_GM_AGENT_formattedSelectedWeek => CRM_GM_AGENT_selectedWeek !=
          null
      ? "Week ${(CRM_GM_AGENT_selectedWeek!.day / 7).ceil()} of ${CRM_GM_AGENT_selectedWeek!.year}"
      : "Select Week";

  String get CRM_GM_AGENT_formattedSelectedDay => CRM_GM_AGENT_selectedDay !=
          null
      ? "${CRM_GM_AGENT_selectedDay!.day}/${CRM_GM_AGENT_selectedDay!.month}/${CRM_GM_AGENT_selectedDay!.year}"
      : "Select Day";

  // Methods to select follow-up date, month, week, and day
  Future<void> CRM_GM_AGENT_selectFollowUpDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: CRM_GM_AGENT_followUpDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      CRM_GM_AGENT_followUpDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> CRM_GM_AGENT_selectMonth(BuildContext context) async {
    DateTime? pickedDate = await showMonthPicker(
      context: context,
      initialDate: CRM_GM_AGENT_selectedMonth ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      CRM_GM_AGENT_selectedMonth = pickedDate;
      notifyListeners();
    }
  }

  Future<void> CRM_GM_AGENT_selectWeek(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: CRM_GM_AGENT_selectedWeek ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      CRM_GM_AGENT_selectedWeek = pickedDate;
      notifyListeners();
    }
  }

  Future<void> CRM_GM_AGENT_selectDay(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: CRM_GM_AGENT_selectedDay ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      CRM_GM_AGENT_selectedDay = pickedDate;
      notifyListeners();
    }
  }

  // From and To Dates
  DateTime? CRM_GM_AGENT_fromDate;
  DateTime? CRM_GM_AGENT_toDate;

  DateTime? get CRM_GM_AGENT_selectedFromDate => CRM_GM_AGENT_fromDate;
  DateTime? get CRM_GM_AGENT_selectedToDate => CRM_GM_AGENT_toDate;

  String get CRM_GM_AGENT_formattedSelectedFromDate => CRM_GM_AGENT_fromDate !=
          null
      ? "${CRM_GM_AGENT_fromDate!.day}/${CRM_GM_AGENT_fromDate!.month}/${CRM_GM_AGENT_fromDate!.year}"
      : "From Date";

  String get CRM_GM_AGENT_formattedSelectedToDate => CRM_GM_AGENT_toDate != null
      ? "${CRM_GM_AGENT_toDate!.day}/${CRM_GM_AGENT_toDate!.month}/${CRM_GM_AGENT_toDate!.year}"
      : "To Date";

  Future<void> CRM_GM_AGENT_selectFromDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: CRM_GM_AGENT_fromDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      CRM_GM_AGENT_fromDate = pickedDate;
      notifyListeners();
    }
  }

  Future<void> CRM_GM_AGENT_selectToDate(BuildContext context) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: CRM_GM_AGENT_toDate ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );

    if (pickedDate != null) {
      CRM_GM_AGENT_toDate = pickedDate;
      notifyListeners();
    }
  }

  // Roles and Categories
  String CRM_GM_AGENT_role = "Both";
  String CRM_GM_AGENT_category = "New";
  String CRM_GM_AGENT_callLogTabCategory = "Incoming";

  String get CRM_GM_AGENT_selectedRole => CRM_GM_AGENT_role;
  String get CRM_GM_AGENT_selectedCategory => CRM_GM_AGENT_category;
  String get CRM_GM_AGENT_selectedCallLogTabCategory =>
      CRM_GM_AGENT_callLogTabCategory;

  void CRM_GM_AGENT_selectRole(String role) {
    CRM_GM_AGENT_role = role;
    notifyListeners();
  }

  void CRM_GM_AGENT_selectCategory(String category) {
    CRM_GM_AGENT_category = category;
    notifyListeners();
  }

  void CRM_GM_AGENT_selectCallLogTabCategory(String category) {
    CRM_GM_AGENT_callLogTabCategory = category;
    notifyListeners();
  }

  bool isExpandedcustomer = false;

  void toggleCustomer() {
    isExpandedcustomer = !isExpandedcustomer;
    notifyListeners();
  }

  DateTime? _fromDatecust;
  DateTime? _toDatecust;

  DateTime? get fromDateCustomer => _fromDatecust;
  DateTime? get toDateCustomer => _toDatecust;

  Future<void> selectFromDateCustomer(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDatecust ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDatecust) {
      _fromDatecust = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDateCustomer(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDatecust ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDatecust) {
      _toDatecust = picked;
      notifyListeners();
    }
  }

  int _selectedSalesIndexsales = 0;

  int get selectedSalesIndexSales => _selectedSalesIndexsales;

  void updateSelectedSalesIndexSales(int index) {
    _selectedSalesIndexsales = index;
    notifyListeners();
  }

  int _selectedSalesIndexphoneOrder = 0;

  int get selectedSalesIndexPhoneOrder => _selectedSalesIndexphoneOrder;

  void updateSelectedSalesIndexPhoneOrder(int index) {
    _selectedSalesIndexphoneOrder = index;
    notifyListeners();
  }

// Date picker for Sales Executive General Manager
  TextEditingController fromDateControllerForSalesExicutiveGM =
      TextEditingController();
  TextEditingController toDateControllerForSalesExicutiveGM =
      TextEditingController();

  DateTime? selectedFromDateSalesExicutiveGM;
  DateTime? selectedToDateSalesExicutiveGM;

  Future<void> fromDatePickerSalesExicutiveGM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesExicutiveGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesExicutiveGM) {
      selectedFromDateSalesExicutiveGM = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerSalesExicutiveGM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesExicutiveGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesExicutiveGM) {
      selectedToDateSalesExicutiveGM = picked;
      notifyListeners();
    }
  }

// Date picker for Sales General Manager
  TextEditingController fromDateControllerForSalesGM = TextEditingController();
  TextEditingController toDateControllerForSalesGM = TextEditingController();

  DateTime? selectedFromDateSalesGM;
  DateTime? selectedToDateSalesGM;

  Future<void> fromDatePickerSalesGM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesGM) {
      selectedFromDateSalesGM = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerSalesGM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesGM) {
      selectedToDateSalesGM = picked;
      notifyListeners();
    }
  }

  // Date picker for Driver General Manager
  TextEditingController fromDateControllerForDriverGM = TextEditingController();
  TextEditingController toDateControllerForDriverGM = TextEditingController();

  DateTime? selectedFromDateDriverGM;
  DateTime? selectedToDateDriverGM;

  Future<void> fromDatePickerDriverGM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateDriverGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateDriverGM) {
      selectedFromDateDriverGM = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerDriverGM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateDriverGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateDriverGM) {
      selectedToDateDriverGM = picked;
      notifyListeners();
    }
  }

// Building Container For SalesMen
// Linear progress for Sales Men General Manager

  bool _isFloorListVisibleSalesMenGM = false;
  bool _isOrderListVisibleSalesMenGM = false;

  bool get isFloorListVisibleSalesMenGM => _isFloorListVisibleSalesMenGM;
  bool get isOrderListVisibleSalesMenGM => _isOrderListVisibleSalesMenGM;

  void toggleFloorListVisibilitySalesMenGM() {
    _isFloorListVisibleSalesMenGM = !_isFloorListVisibleSalesMenGM;
    notifyListeners();
  }

  void toggleOrderListVisibilitySalesMenGM() {
    _isOrderListVisibleSalesMenGM = !_isOrderListVisibleSalesMenGM;
    notifyListeners();
  }

  DateTime? _fromDateact;
  DateTime? _toDateact;

  DateTime? get fromDateact => _fromDateact;
  DateTime? get toDateact => _toDateact;

  Future<void> selectFromDateAct(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDateact ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDateact) {
      _fromDateact = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDateAct(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDateact ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDateact) {
      _toDateact = picked;
      notifyListeners();
    }
  }

  DateTime? _fromDatesal;
  DateTime? _toDateasal;

  DateTime? get fromDatesal => _fromDatesal;
  DateTime? get toDatesal => _toDateasal;

  Future<void> selectFromDateSal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDatesal ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDatesal) {
      _fromDatesal = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDateSal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDateasal ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDateasal) {
      _toDateasal = picked;
      notifyListeners();
    }
  }

  DateTime? _fromDatephn;
  DateTime? _toDateaphn;

  DateTime? get fromDatephn => _fromDatephn;
  DateTime? get toDatephn => _toDateaphn;

  Future<void> selectFromDatePhn(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _fromDatephn ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _fromDatephn) {
      _fromDatephn = picked;
      notifyListeners();
    }
  }

  Future<void> selectToDatePhn(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _toDateaphn ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2101),
    );
    if (picked != null && picked != _toDateaphn) {
      _toDateaphn = picked;
      notifyListeners();
    }
  }

  // Sales report tab bar for Sales Executive GM
  int _selectedSalesExecutiveGMIndex = 0;

  int get selectedSalesExecutiveGMIndex => _selectedSalesExecutiveGMIndex;

  void setSelectedSalesExecutiveGMIndex(int index) {
    _selectedSalesExecutiveGMIndex = index;
    notifyListeners();
  }

  // Sales report tab bar for Driver GM
  int _selectedSalesReportDriverGMIndex = 0;

  int get selectedSalesReportDriverGMIndex => _selectedSalesReportDriverGMIndex;

  void setSelectedSalesReportDriverGMIndex(int index) {
    _selectedSalesReportDriverGMIndex = index;
    notifyListeners();
  }

  // Sales report tab bar for Sales Men
  int _selectedSalesReportSalesMenIndex = 0;

  int get selectedSalesReportSalesMenIndex => _selectedSalesReportSalesMenIndex;

  void setSelectedSalesReportSalesMenIndex(int index) {
    _selectedSalesReportSalesMenIndex = index;
    notifyListeners();
  }

  // Date picker for Sales Executive GM Sales Report Tab Page

  TextEditingController fromDateControllerForSalesExecutiveGMSalesReport =
      TextEditingController();
  TextEditingController toDateControllerForSalesExecutiveGMSalesReport =
      TextEditingController();

  DateTime? selectedFromDateSalesExecutiveGMSalesReport;
  DateTime? selectedToDateSalesExecutiveGMSalesReport;

  Future<void> fromDatePickerForSalesExecutiveGMSalesReport(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate:
          selectedFromDateSalesExecutiveGMSalesReport ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null &&
        picked != selectedFromDateSalesExecutiveGMSalesReport) {
      selectedFromDateSalesExecutiveGMSalesReport = picked;
      notifyListeners();
    }
  }

  // Date picker for Sales Report Driver GM Tab Page

  TextEditingController fromDateControllerForSalesReportDriverGM =
      TextEditingController();
  TextEditingController toDateControllerForSalesReportDriverGM =
      TextEditingController();

  DateTime? selectedFromDateSalesReportDriverGM;
  DateTime? selectedToDateSalesReportDriverGM;

  Future<void> fromDatePickerForSalesReportDriverGM(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesReportDriverGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesReportDriverGM) {
      selectedFromDateSalesReportDriverGM = picked;
      notifyListeners();
    }
  }

  // Date picker for Sales Report Sales Men Tab Page

  TextEditingController fromDateControllerForSalesReportSalesMen =
      TextEditingController();
  TextEditingController toDateControllerForSalesReportSalesMen =
      TextEditingController();

  DateTime? selectedFromDateSalesReportSalesMen;
  DateTime? selectedToDateSalesReportSalesMen;

  Future<void> fromDatePickerForSalesReportSalesMen(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedFromDateSalesReportSalesMen ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedFromDateSalesReportSalesMen) {
      selectedFromDateSalesReportSalesMen = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerForSalesReportSalesMen(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesReportSalesMen ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesReportSalesMen) {
      selectedToDateSalesReportSalesMen = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerForSalesReportDriverGM(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesReportDriverGM ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesReportDriverGM) {
      selectedToDateSalesReportDriverGM = picked;
      notifyListeners();
    }
  }

  Future<void> toDatePickerForSalesExecutiveGMSalesReport(
      BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: selectedToDateSalesExecutiveGMSalesReport ?? DateTime.now(),
      firstDate: DateTime(2000),
      lastDate: DateTime(2050),
    );

    if (picked != null && picked != selectedToDateSalesExecutiveGMSalesReport) {
      selectedToDateSalesExecutiveGMSalesReport = picked;
      notifyListeners();
    }
  }

  // Tab Bar For Sales Executive GM
  String _currentSalesReportSalesExecutiveGMTab = 'Creditors';
  String get currentSalesReportSalesExecutiveGMTab =>
      _currentSalesReportSalesExecutiveGMTab;

// Function to update the selected tab
  void updateSalesReportSalesExecutiveGMTab(String tabName) {
    _currentSalesReportSalesExecutiveGMTab = tabName;
    notifyListeners();
  }

  // Tab Bar For Sales Report Driver GM
  String _currentSalesReportDriverGMTab = 'Creditors';
  String get currentSalesReportDriverGMTab => _currentSalesReportDriverGMTab;

// Function to update the selected tab
  void updateSalesReportDriverGMTab(String tabName) {
    _currentSalesReportDriverGMTab = tabName;
    notifyListeners();
  }

  // Tab Bar For Sales Report Sales Men
  String _currentSalesReportSalesMenTab = 'Creditors';
  String get currentSalesReportSalesMenTabGM => _currentSalesReportSalesMenTab;

// Function to update the selected tab
  void updateSalesReportSalesMenTab(String tabName) {
    _currentSalesReportSalesMenTab = tabName;
    notifyListeners();
  }

  final FirebaseFirestore _db = FirebaseFirestore.instance;
  static const int _pageSize = 50;

  // ==================== PRICE REQUEST - GM ====================

  String _gmPriceRequestType = 'WATER_PRICE';
  String _gmPriceRequestStatus = 'PENDING';
  String _gmPriceRequestSearchText = '';
  DateTime? _gmPriceReqFromDate;
  DateTime? _gmPriceReqToDate;
  String _gmPriceReqRoute = 'Route';
  String _gmPriceReqRegion = 'Region';
  bool _isLoadingGMPriceRequests = false;
  bool _isLoadingMoreGMPriceRequests = false;
  bool _hasMoreGMPriceRequests = true;
  bool _isGMPriceRequestFetched = false;
  List<String> _gmPriceReqRouteList = [];
  DocumentSnapshot? _gmPriceReqLastDoc;

  List<WaterPriceRequestModel> gmWaterPriceRequestList = [];
  List<PetBottlePriceRequestModel> gmPetBottleRequestList = [];

  // Getters
  String get gmPriceRequestType => _gmPriceRequestType;
  String get gmPriceRequestStatus => _gmPriceRequestStatus;
  String get gmPriceRequestSearchText => _gmPriceRequestSearchText;
  DateTime? get gmPriceReqFromDate => _gmPriceReqFromDate;
  DateTime? get gmPriceReqToDate => _gmPriceReqToDate;
  String get gmPriceReqRoute => _gmPriceReqRoute;
  String get gmPriceReqRegion => _gmPriceReqRegion;
  bool get isLoadingGMPriceRequests => _isLoadingGMPriceRequests;
  bool get isLoadingMoreGMPriceRequests => _isLoadingMoreGMPriceRequests;
  bool get hasMoreGMPriceRequests => _hasMoreGMPriceRequests;
  bool get isGMPriceRequestFetched => _isGMPriceRequestFetched;
  List<String> get gmPriceReqRouteList => _gmPriceReqRouteList;
  bool get hasGMPriceRequestFilterSelected {
    final hasRegion = _gmPriceReqRegion != 'Region' && _gmPriceReqRegion != 'All' && _gmPriceReqRegion.isNotEmpty;
    final hasRoute = _gmPriceReqRoute != 'Route' && _gmPriceReqRoute != 'All' && _gmPriceReqRoute.isNotEmpty;
    final hasDate = _gmPriceReqFromDate != null || _gmPriceReqToDate != null;
    final hasSearch = _gmPriceRequestSearchText.trim().isNotEmpty;
    return hasRegion || hasRoute || hasDate || hasSearch;
  }

  // Setters
  void setGMPriceRequestType(String type) {
    if (_gmPriceRequestType == type) return;
    _gmPriceRequestType = type;
    if (_isGMPriceRequestFetched) {
      fetchGMPriceRequestReport();
    } else {
      notifyListeners();
    }
  }

  void setGMPriceRequestStatus(String status) {
    if (_gmPriceRequestStatus == status) return;
    _gmPriceRequestStatus = status;
    if (_isGMPriceRequestFetched) {
      fetchGMPriceRequestReport();
    } else {
      notifyListeners();
    }
  }

  void setGMPriceReqSearchText(String text) {
    _gmPriceRequestSearchText = text;
    notifyListeners();
  }

  void setGMPriceReqRegion(String region) {
    debugPrint("Selecting Region: $region");
    _gmPriceReqRegion = region;
    _gmPriceReqRoute = 'Route';
    fetchSharedGMRoutes(region: region);
    notifyListeners();
  }

  void setGMPriceReqRoute(String route) {
    _gmPriceReqRoute = route;
    notifyListeners();
  }

  void setGMPriceReqFromDate(DateTime? date) {
    _gmPriceReqFromDate = date;
    notifyListeners();
  }

  void setGMPriceReqToDate(DateTime? date) {
    _gmPriceReqToDate = date;
    notifyListeners();
  }

  void setGMPriceReqDateRange(dynamic args) {
    _gmPriceReqFromDate = args.value.startDate;
    if (args.value.endDate == null) {
      _gmPriceReqToDate = args.value.startDate;
    } else {
      _gmPriceReqToDate = args.value.endDate;
    }
    notifyListeners();
  }

  void clearGMPriceReqDateRange() {
    _gmPriceReqFromDate = null;
    _gmPriceReqToDate = null;
    notifyListeners();
  }

  void clearGMPriceRequestFilters() {
    _gmPriceRequestSearchText = '';
    _gmPriceReqFromDate = null;
    _gmPriceReqToDate = null;
    _gmPriceReqRoute = 'Route';
    _gmPriceReqRegion = 'Region';
    _gmPriceRequestStatus = 'PENDING';
    _gmPriceReqLastDoc = null;
    _hasMoreGMPriceRequests = true;
    _isGMPriceRequestFetched = false;
    gmWaterPriceRequestList.clear();
    gmPetBottleRequestList.clear();
    notifyListeners();
  }

  // ==================== FOC REQUESTS - GM ====================

  String _gmFocRequestType = 'FOC';
  String _gmFocRequestStatus = 'PENDING';
  DateTime? _gmFocReqFromDate =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  DateTime? _gmFocReqToDate =
      DateTime(DateTime.now().year, DateTime.now().month, DateTime.now().day);
  String _gmFocReqRoute = 'Route';
  String _gmFocReqRegion = 'Region';
  bool _isLoadingGMFOCReport = false;
  bool _isLoadingMoreGMFOCReport = false;
  bool _hasMoreGMFOCReport = true;
  bool _isGMFocReportFetched = false;
  DocumentSnapshot? _gmFocReqLastDoc;
  List<String> _gmFocReqRouteList = [];

  List<FOCCombinedModel> gmFocRequestList = [];
  List<FOCCombinedModel> gmMarketingFOCList = [];
  List<FOCCombinedModel> gmPetBottleFOCList = [];

  // Getters
  String get gmFocRequestType => _gmFocRequestType;
  String get gmFocRequestStatus => _gmFocRequestStatus;
  DateTime? get gmFocReqFromDate => _gmFocReqFromDate;
  DateTime? get gmFocReqToDate => _gmFocReqToDate;
  String get gmFocReqRoute => _gmFocReqRoute;
  String get gmFocReqRegion => _gmFocReqRegion;
  bool get isLoadingGMFOCReport => _isLoadingGMFOCReport;
  bool get isLoadingMoreGMFOCReport => _isLoadingMoreGMFOCReport;
  bool get hasMoreGMFOCReport => _hasMoreGMFOCReport;
  bool get isGMFocReportFetched => _isGMFocReportFetched;
  List<String> get gmFocReqRouteList => _gmFocReqRouteList;
  bool get hasGMFocFilterSelected {
    return _gmFocReqRegion != 'Region' &&
        _gmFocReqRegion != 'All' &&
        _gmFocReqRegion.isNotEmpty;
  }

  // Setters
  void setGMFocRequestType(String type) {
    if (_gmFocRequestType == type) return;
    _gmFocRequestType = type;
    if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    } else {
      notifyListeners();
    }
  }

  void setGMFocRequestStatus(String status) {
    if (_gmFocRequestStatus == status) return;
    _gmFocRequestStatus = status;
    if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    } else {
      notifyListeners();
    }
  }

  void setGMFocReqRegion(String region) {
    _gmFocReqRegion = region;
    _gmFocReqRoute = 'Route';
    _gmFocReqRouteList = [];
    fetchSharedGMRoutes(region: region);
    if (region == 'Region' || region == 'All' || region.isEmpty) {
      _isGMFocReportFetched = false;
      gmFocRequestList.clear();
      gmMarketingFOCList.clear();
      gmPetBottleFOCList.clear();
    } else if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    }
    notifyListeners();
  }

  void setGMFocReqRoute(String route) {
    _gmFocReqRoute = route;
    if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    } else {
      notifyListeners();
    }
  }

  void setGMFocReqFromDate(DateTime? date) {
    _gmFocReqFromDate = date;
    if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    } else {
      notifyListeners();
    }
  }

  void setGMFocReqToDate(DateTime? date) {
    _gmFocReqToDate = date;
    if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    } else {
      notifyListeners();
    }
  }

  void setGMFocReqDateRange(dynamic args) {
    _gmFocReqFromDate = args.value.startDate;
    if (args.value.endDate == null) {
      _gmFocReqToDate = args.value.startDate;
    } else {
      _gmFocReqToDate = args.value.endDate;
    }
    if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    } else {
      notifyListeners();
    }
  }

  void clearGMFocReqDateRange() {
    final now = DateTime.now();
    _gmFocReqFromDate = DateTime(now.year, now.month, now.day);
    _gmFocReqToDate = DateTime(now.year, now.month, now.day);
    if (_isGMFocReportFetched) {
      fetchGMFOCReport();
    } else {
      notifyListeners();
    }
  }


  void clearGMFocFilters() {
    final now = DateTime.now();
    _gmFocReqFromDate = DateTime(now.year, now.month, now.day);
    _gmFocReqToDate = DateTime(now.year, now.month, now.day);
    _gmFocReqRoute = 'Route';
    _gmFocReqRegion = 'Region';
    _gmFocRequestStatus = 'PENDING';
    _gmFocReqLastDoc = null;
    _hasMoreGMFOCReport = true;
    _isGMFocReportFetched = false;
    gmFocRequestList.clear();
    gmMarketingFOCList.clear();
    gmPetBottleFOCList.clear();
    notifyListeners();
  }

  // ==================== FETCH ROUTES & REGIONS ====================

  Future<void> fetchGMRegions() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchGMRegions',
    );
    try {
      final snapshot = await _db.collection('REGIONS').get();
      session.trackRead('REGIONS', 'query', snapshot.docs.length);
      _gmRegionList = snapshot.docs
          .map((d) => d.data()['REGION_NAME']?.toString() ?? '')
          .where((r) => r.isNotEmpty)
          .toList();
      notifyListeners();
    } catch (e) {
      debugPrint('fetchGMRegions error: $e');
    } finally {
      session.end();
    }
  }

  final Map<String, List<String>> _gmRouteCache = {};

  Future<void> fetchSharedGMRoutes({String region = 'Region'}) async {
    if (region == 'Region' || region == 'All' || region.isEmpty) {
      _gmPriceReqRouteList.clear();
      _gmFocReqRouteList.clear();
      notifyListeners();
      return;
    }

    if (_gmRouteCache.containsKey(region)) {
      final cachedRoutes = _gmRouteCache[region]!;
      _gmPriceReqRouteList = List<String>.from(cachedRoutes);
      _gmFocReqRouteList = List<String>.from(cachedRoutes);
      notifyListeners();
      return;
    }

    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchSharedGMRoutes',
    );
    try {
      Query query =
          _db.collection('ROUTES').where('REGION_NAME', isEqualTo: region);
      final snapshot = await query.get();
      session.trackRead('ROUTES', 'query', snapshot.docs.length);
      final routes = snapshot.docs
          .map((d) =>
              (d.data() as Map<String, dynamic>?)?['ROUTE_NO']?.toString() ??
              '')
          .where((r) => r.isNotEmpty)
          .toList();

      _gmRouteCache[region] = routes;
      _gmPriceReqRouteList = List<String>.from(routes);
      _gmFocReqRouteList = List<String>.from(routes);
      notifyListeners();
    } catch (e) {
      debugPrint('fetchSharedGMRoutes error: $e');
    } finally {
      session.end();
    }
  }

  Future<void> fetchGMRoutes({String region = 'Region'}) =>
      fetchSharedGMRoutes(region: region);

  Future<void> fetchGMFocRoutes({String region = 'Region'}) =>
      fetchSharedGMRoutes(region: region);

  Future<void> fetchAllRoutesForGM() async {
    final session = FirestoreLogger.I.startSession(
      functionName: 'fetchAllRoutesForGM',
    );
    try {
      final snapshot = await _db.collection('ROUTES').get();
      session.trackRead('ROUTES', 'query', snapshot.docs.length);
      _gmRouteCache.clear();
      for (var doc in snapshot.docs) {
        final data = doc.data() as Map<String, dynamic>?;
        final region = data?['REGION_NAME']?.toString() ?? '';
        final route = data?['ROUTE_NO']?.toString() ?? '';
        if (region.isNotEmpty && route.isNotEmpty) {
          _gmRouteCache.putIfAbsent(region, () => []).add(route);
        }
      }
      for (var list in _gmRouteCache.values) {
        list.sort();
      }
      notifyListeners();
    } catch (e) {
      debugPrint('fetchAllRoutesForGM error: $e');
    } finally {
      session.end();
    }
  }

  List<String> getRoutesByRegion(String? region) {
    if (region == null ||
        region == 'Region' ||
        region == 'All' ||
        region.isEmpty) {
      final allRoutes =
          _gmRouteCache.values.expand((element) => element).toSet().toList();
      allRoutes.sort();
      return allRoutes;
    }
    return _gmRouteCache[region] ?? [];
  }

  // ==================== FETCH FOC REPORT LOGIC ====================

  Query _buildFOCQuery(
      String collection, DateTime? from, DateTime? to, String regionField,
      {int limit = _pageSize}) {
    Query query = _db.collection(collection);
    if (_gmFocReqRegion != 'Region' && _gmFocReqRegion != 'All') {
      query = query.where(regionField, isEqualTo: _gmFocReqRegion);
    }
    if (from != null)
      query = query.where('ADDED_DATE', isGreaterThanOrEqualTo: from);
    if (to != null) query = query.where('ADDED_DATE', isLessThanOrEqualTo: to);
    if (_gmFocReqRoute != 'Route' && _gmFocReqRoute != 'All')
      query = query.where('ROUTE_NUMBER', isEqualTo: _gmFocReqRoute);
    if (_gmFocRequestStatus != 'ALL')
      query = query.where('STATUS', isEqualTo: _gmFocRequestStatus);

    // Order by is required for pagination/startAfterDocument, limit prevents uncapped document reads
    return query.orderBy('ADDED_DATE', descending: true).limit(limit);
  }

  Future<void> fetchGMFOCReport() async {
    if (!hasGMFocFilterSelected) return;
    try {
      _isLoadingGMFOCReport = true;
      _isGMFocReportFetched = true;
      _gmFocReqLastDoc = null;
      _hasMoreGMFOCReport = true;
      gmFocRequestList.clear();
      gmMarketingFOCList.clear();
      gmPetBottleFOCList.clear();
      notifyListeners();

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final effectiveFrom = _gmFocReqFromDate ?? today;
      final effectiveTo = _gmFocReqToDate ?? today;

      final fromDt = DateTime(effectiveFrom.year, effectiveFrom.month,
          effectiveFrom.day, 0, 0, 0);
      final toDt = DateTime(
          effectiveTo.year, effectiveTo.month, effectiveTo.day, 23, 59, 59);

      if (_gmFocRequestType == 'FOC') {
        await _fetchGMRegularFOCRequests(fromDt, toDt, isLoadMore: false);
      } else if (_gmFocRequestType == 'MARKETING_FOC') {
        await _fetchGMMarketingFOCRequests(fromDt, toDt, isLoadMore: false);
      } else if (_gmFocRequestType == 'PET_BOTTLE_FOC') {
        await _fetchGMPetBottleFOCRequests(fromDt, toDt, isLoadMore: false);
      }
    } catch (e) {
      debugPrint('fetchGMFOCReport error: $e');
    } finally {
      _isLoadingGMFOCReport = false;
      notifyListeners();
    }
  }

  Future<void> _fetchGMRegularFOCRequests(DateTime? from, DateTime? to,
      {required bool isLoadMore}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchGMRegularFOCRequests',
    );
    Query query =
        _buildFOCQuery('FOC_REQUESTS', from, to, 'REGION', limit: _pageSize);
    if (isLoadMore) {
      if (_gmFocReqLastDoc != null) {
        query = query.startAfterDocument(_gmFocReqLastDoc!);
      } else {
        _hasMoreGMFOCReport = false;
        session.end();
        return;
      }
    }

    final snapshot = await query.get();
    session.trackRead('QUERY', 'query', snapshot.docs.length);
    if (!isLoadMore) gmFocRequestList.clear();
    if (snapshot.docs.isNotEmpty) _gmFocReqLastDoc = snapshot.docs.last;
    if (snapshot.docs.length < _pageSize) _hasMoreGMFOCReport = false;

    for (var doc in snapshot.docs) {
      final model = FOCCombinedModel.fromData(
        id: doc.id,
        focData: doc.data() as Map<String, dynamic>,
        filterByApprovalStatus:
            _gmFocRequestStatus != 'ALL' ? _gmFocRequestStatus : null,
      );
      if (!gmFocRequestList.any((e) => e.id == model.id)) {
        gmFocRequestList.add(model);
      }
    }
    session.end();
  }

  Future<void> _fetchGMMarketingFOCRequests(DateTime? from, DateTime? to,
      {required bool isLoadMore}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchGMMarketingFOCRequests',
    );
    Query query = _buildFOCQuery('MARKETING_FOC_REQUESTS', from, to, 'REGION',
        limit: _pageSize);
    if (isLoadMore) {
      if (_gmFocReqLastDoc != null) {
        query = query.startAfterDocument(_gmFocReqLastDoc!);
      } else {
        _hasMoreGMFOCReport = false;
        session.end();
        return;
      }
    }

    final snapshot = await query.get();
    session.trackRead('QUERY', 'query', snapshot.docs.length);
    if (!isLoadMore) gmMarketingFOCList.clear();
    if (snapshot.docs.isNotEmpty) _gmFocReqLastDoc = snapshot.docs.last;
    if (snapshot.docs.length < _pageSize) _hasMoreGMFOCReport = false;

    for (var doc in snapshot.docs) {
      final model = FOCCombinedModel.fromData(
        id: doc.id,
        focData: doc.data() as Map<String, dynamic>,
        filterByApprovalStatus:
            _gmFocRequestStatus != 'ALL' ? _gmFocRequestStatus : null,
      );
      if (!gmMarketingFOCList.any((e) => e.id == model.id)) {
        gmMarketingFOCList.add(model);
      }
    }
    session.end();
  }

  Future<void> _fetchGMPetBottleFOCRequests(DateTime? from, DateTime? to,
      {required bool isLoadMore}) async {
    final session = FirestoreLogger.I.startSession(
      functionName: '_fetchGMPetBottleFOCRequests',
    );
    Query query = _buildFOCQuery('PETBOTTLE_FOC_REQUESTS', from, to, 'REGION',
        limit: _pageSize);
    if (isLoadMore) {
      if (_gmFocReqLastDoc != null) {
        query = query.startAfterDocument(_gmFocReqLastDoc!);
      } else {
        _hasMoreGMFOCReport = false;
        session.end();
        return;
      }
    }

    final snapshot = await query.get();
    session.trackRead('QUERY', 'query', snapshot.docs.length);
    if (!isLoadMore) gmPetBottleFOCList.clear();
    if (snapshot.docs.isNotEmpty) _gmFocReqLastDoc = snapshot.docs.last;
    if (snapshot.docs.length < _pageSize) _hasMoreGMFOCReport = false;

    for (var doc in snapshot.docs) {
      final model = FOCCombinedModel.fromData(
        id: doc.id,
        focData: doc.data() as Map<String, dynamic>,
        filterByApprovalStatus: null,
      );
      if (!gmPetBottleFOCList.any((e) => e.id == model.id)) {
        gmPetBottleFOCList.add(model);
      }
    }
    session.end();
  }

  // ==================== FETCH PRICE REQUEST REPORT LOGIC ====================

  Future<void> fetchGMPriceRequestReport() async {
    if (!hasGMPriceRequestFilterSelected) return;
    try {
      _isLoadingGMPriceRequests = true;
      _isGMPriceRequestFetched = true;
      _gmPriceReqLastDoc = null;
      _hasMoreGMPriceRequests = true;
      gmWaterPriceRequestList.clear();
      gmPetBottleRequestList.clear();
      notifyListeners();

      final fromDt = _gmPriceReqFromDate;
      final toDt = _gmPriceReqToDate != null
          ? DateTime(_gmPriceReqToDate!.year, _gmPriceReqToDate!.month,
              _gmPriceReqToDate!.day, 23, 59, 59)
          : null;

      if (_gmPriceRequestType == 'WATER_PRICE') {
        await _fetchGMWaterPriceRequests(fromDt, toDt, isLoadMore: false);
      } else {
        await _fetchGMPetBottlePriceRequests(fromDt, toDt, isLoadMore: false);
      }
    } catch (e) {
      debugPrint('fetchGMPriceRequestReport error: $e');
    } finally {
      _isLoadingGMPriceRequests = false;
      notifyListeners();
    }
  }

  Future<void> _fetchGMWaterPriceRequests(DateTime? from, DateTime? to,
      {required bool isLoadMore}) async {
        final session = FirestoreLogger.I.startSession(
          functionName: '_fetchGMWaterPriceRequests',
        );
    try {
      Query query = _db.collection('WATER_PRICE_DISCOUNT_APPROVALS');

      // 1. MATCHED KEY: REGION (Matches your model)
      if (_gmPriceReqRegion != 'All' && _gmPriceReqRegion != 'Region' && _gmPriceReqRegion.isNotEmpty) {
        query = query.where('REGION', isEqualTo: _gmPriceReqRegion.trim());
      }

      // 2. MATCHED KEY: ROUTE_NUMBER (Matches your model)
      if (_gmPriceReqRoute != 'All' && _gmPriceReqRoute != 'Route' && _gmPriceReqRoute.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', isEqualTo: _gmPriceReqRoute.trim());
      }

      // 3. DATE FILTERS
      if (from != null) {
        query = query.where('ADDED_BY_DATE', isGreaterThanOrEqualTo: from);
      }
      if (to != null) {
        query = query.where('ADDED_BY_DATE', isLessThanOrEqualTo: to);
      }

      // 4. STATUS FILTER
      if (_gmPriceRequestStatus != 'ALL') {
        query = query.where('APPROVAL_STATUS',
            isEqualTo: _gmPriceRequestStatus.trim());
      }

      // 5. SEARCH FILTER (SEARCHABLE_FIELD)
      final searchText = _gmPriceRequestSearchText.trim().toLowerCase();
      if (searchText.isNotEmpty) {
        query = query.where('SEARCHABLE_FIELD', arrayContains: searchText);
      }

      // 6. ORDERING (Crucial for indices)
      query = query.orderBy('ADDED_BY_DATE', descending: true);

      // 6. PAGINATION (Null-Safe Check)
      if (isLoadMore) {
        if (_gmPriceReqLastDoc != null) {
          query = query.startAfterDocument(_gmPriceReqLastDoc!);
        } else {
          _hasMoreGMPriceRequests = false;
          return; // Stop if no doc to start after
        }
      }

      query = query.limit(_pageSize);

      final snapshot = await query.get();
      session.trackRead('WATER_PRICE_DISCOUNT_APPROVALS', 'query', snapshot.docs.length);

      if (!isLoadMore) {
        gmWaterPriceRequestList.clear();
      }

      if (snapshot.docs.isEmpty) {
        if (!isLoadMore) debugPrint("No data found for: $_gmPriceReqRegion");
        _hasMoreGMPriceRequests = false;
      } else {
        _gmPriceReqLastDoc = snapshot.docs.last;
        if (snapshot.docs.length < _pageSize) _hasMoreGMPriceRequests = false;

        for (var doc in snapshot.docs) {
          final model = WaterPriceRequestModel.fromMap(
              doc.id, doc.data() as Map<String, dynamic>);

          if (!gmWaterPriceRequestList.any((e) => e.docId == model.docId)) {
            gmWaterPriceRequestList.add(model);
          }
        }
      }
    } catch (e) {
      debugPrint("GM Water Price Filter Error: $e");
    } finally {
      session.end();
    }
    notifyListeners();
  }

  Future<void> _fetchGMPetBottlePriceRequests(DateTime? from, DateTime? to,
      {required bool isLoadMore}) async {
        final session = FirestoreLogger.I.startSession(
          functionName: '_fetchGMPetBottlePriceRequests',
        );
    try {
      Query query = _db.collection('PETBOTTLE_PRICE_DISCOUNT_APPROVALS');

      // Matching Keys with PETBOTTLE collection
      if (_gmPriceReqRegion != 'All' && _gmPriceReqRegion != 'Region' && _gmPriceReqRegion.isNotEmpty) {
        query = query.where('REGION', isEqualTo: _gmPriceReqRegion.trim());
      }
      if (_gmPriceReqRoute != 'All' && _gmPriceReqRoute != 'Route' && _gmPriceReqRoute.isNotEmpty) {
        query = query.where('ROUTE_NUMBER', isEqualTo: _gmPriceReqRoute.trim());
      }

      if (from != null)
        query = query.where('ADDED_BY_DATE', isGreaterThanOrEqualTo: from);
      if (to != null)
        query = query.where('ADDED_BY_DATE', isLessThanOrEqualTo: to);

      final searchLower = _gmPriceRequestSearchText.trim().toLowerCase();
      if (searchLower.isNotEmpty) {
        query = query.where('SEARCHABLE_FIELD', arrayContains: searchLower);
      }

      query = query.orderBy('ADDED_BY_DATE', descending: true);

      if (isLoadMore && _gmPriceReqLastDoc != null) {
        query = query.startAfterDocument(_gmPriceReqLastDoc!);
      }

      query = query.limit(_pageSize);
      final snapshot = await query.get();
      session.trackRead('PETBOTTLE_PRICE_DISCOUNT_APPROVALS', 'query', snapshot.docs.length);

      if (!isLoadMore) {
        gmPetBottleRequestList.clear();
      }

      if (snapshot.docs.isNotEmpty) {
        _gmPriceReqLastDoc = snapshot.docs.last;
        if (snapshot.docs.length < _pageSize) _hasMoreGMPriceRequests = false;

        for (var doc in snapshot.docs) {
          final data = doc.data() as Map<String, dynamic>;
          final productsMap = Map<String, dynamic>.from(data['PRODUCTS'] ?? data['products'] ?? {});

          if (productsMap.isNotEmpty) {
            for (var productKey in productsMap.keys) {
              final model =
                  PetBottlePriceRequestModel.fromMap(doc.id, data, productKey);

              // Check status filter for Pet Bottle products
              if (_gmPriceRequestStatus != 'ALL' &&
                  model.approvalStatus != _gmPriceRequestStatus) continue;

              if (!gmPetBottleRequestList.any((e) => e.docId == model.docId && e.productName == model.productName)) {
                gmPetBottleRequestList.add(model);
              }
            }
          } else {
            final model = PetBottlePriceRequestModel.fromMap(doc.id, data, '');
            if (_gmPriceRequestStatus == 'ALL' ||
                model.approvalStatus == _gmPriceRequestStatus) {
              if (!gmPetBottleRequestList.any((e) => e.docId == model.docId)) {
                gmPetBottleRequestList.add(model);
              }
            }
          }
        }
      } else {
        _hasMoreGMPriceRequests = false;
      }
    } catch (e) {
      debugPrint("GM Pet Bottle Filter Error: $e");
    } finally {
      session.end();
    }
    notifyListeners();
  }

  // List for regions
  List<String> _gmRegionList = [];
  List<String> get gmRegionList => _gmRegionList;

  // ==================== DATE PICKERS - GM ====================

  Future<void> selectGMPriceReqFromDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _gmPriceReqFromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setGMPriceReqFromDate(picked);
      // Data is refreshed inside the setter
    }
  }

  Future<void> selectGMPriceReqToDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _gmPriceReqToDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setGMPriceReqToDate(picked);
      // Data is refreshed inside the setter
    }
  }

  Future<void> selectGMFocReqFromDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _gmFocReqFromDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setGMFocReqFromDate(picked);
    }
  }

  Future<void> selectGMFocReqToDate(BuildContext context) async {
    final picked = await showDatePicker(
      context: context,
      initialDate: _gmFocReqToDate ?? DateTime.now(),
      firstDate: DateTime(2020),
      lastDate: DateTime.now(),
    );
    if (picked != null) {
      setGMFocReqToDate(picked);
    }
  }

  Future<void> fetchMoreGMFOCReport() async {
    if (!hasGMFocFilterSelected ||
        _isLoadingMoreGMFOCReport ||
        !_hasMoreGMFOCReport ||
        _isLoadingGMFOCReport) return;
    try {
      _isLoadingMoreGMFOCReport = true;
      notifyListeners();

      final now = DateTime.now();
      final today = DateTime(now.year, now.month, now.day);
      final effectiveFrom = _gmFocReqFromDate ?? today;
      final effectiveTo = _gmFocReqToDate ?? today;

      final fromDt = DateTime(effectiveFrom.year, effectiveFrom.month,
          effectiveFrom.day, 0, 0, 0);
      final toDt = DateTime(
          effectiveTo.year, effectiveTo.month, effectiveTo.day, 23, 59, 59);

      if (_gmFocRequestType == 'FOC') {
        await _fetchGMRegularFOCRequests(fromDt, toDt, isLoadMore: true);
      } else if (_gmFocRequestType == 'MARKETING_FOC') {
        await _fetchGMMarketingFOCRequests(fromDt, toDt, isLoadMore: true);
      } else if (_gmFocRequestType == 'PET_BOTTLE_FOC') {
        await _fetchGMPetBottleFOCRequests(fromDt, toDt, isLoadMore: true);
      }
    } catch (e) {
      debugPrint('fetchMoreGMFOCReport error: $e');
    } finally {
      _isLoadingMoreGMFOCReport = false;
      notifyListeners();
    }
  }

  Future<void> fetchMoreGMPriceRequestReport() async {
    if (_isLoadingMoreGMPriceRequests ||
        !_hasMoreGMPriceRequests ||
        _isLoadingGMPriceRequests) return;
    try {
      _isLoadingMoreGMPriceRequests = true;
      notifyListeners();

      final fromDt = _gmPriceReqFromDate;
      final toDt = _gmPriceReqToDate != null
          ? DateTime(_gmPriceReqToDate!.year, _gmPriceReqToDate!.month,
              _gmPriceReqToDate!.day, 23, 59, 59)
          : null;

      if (_gmPriceRequestType == 'WATER_PRICE') {
        await _fetchGMWaterPriceRequests(fromDt, toDt, isLoadMore: true);
      } else {
        await _fetchGMPetBottlePriceRequests(fromDt, toDt, isLoadMore: true);
      }
    } catch (e) {
      debugPrint('fetchMoreGMPriceRequestReport error: $e');
    } finally {
      _isLoadingMoreGMPriceRequests = false;
      notifyListeners();
    }
  }

  // ==================== EXCEL REPORT DOWNLOAD (GM) ====================

  bool _isDownloadingGMPriceExcel = false;
  bool get isDownloadingGMPriceExcel => _isDownloadingGMPriceExcel;
  double _gmPriceExcelProgress = 0.0;
  double get gmPriceExcelProgress => _gmPriceExcelProgress;

  bool _isDownloadingGMFocExcel = false;
  bool get isDownloadingGMFocExcel => _isDownloadingGMFocExcel;
  double _gmFocExcelProgress = 0.0;
  double get gmFocExcelProgress => _gmFocExcelProgress;

  Future<void> downloadGMPriceRequestReportAsExcel(BuildContext context) async {
    if (!hasGMPriceRequestFilterSelected) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select filters"),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }
    try {
      _isDownloadingGMPriceExcel = true;
      _gmPriceExcelProgress = 0.0;
      notifyListeners();

      final Map<String, String> queryParams = {
        'region': _gmPriceReqRegion,
        'type': _gmPriceRequestType,
        'status': _gmPriceRequestStatus,
        'route': _gmPriceReqRoute,
      };

      if (_gmPriceReqFromDate != null) {
        queryParams['fromDate'] = _gmPriceReqFromDate!.toIso8601String();
      }

      if (_gmPriceReqToDate != null) {
        queryParams['toDate'] = DateTime(_gmPriceReqToDate!.year,
                _gmPriceReqToDate!.month, _gmPriceReqToDate!.day, 23, 59, 59)
            .toIso8601String();
      }

      if (_gmPriceRequestSearchText.trim().isNotEmpty) {
        queryParams['searchText'] = _gmPriceRequestSearchText.trim();
      }

      final uri = Uri.parse('$backendUrl/api/price-foc-gm/price-request-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for GM Price Request Report Excel: $uri");

      final client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg = 'GM Price request report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel download failed. Server unavailable"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _gmPriceExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _gmPriceExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        final typeStr = _gmPriceRequestType.toLowerCase().replaceAll('petbottle', 'pet_bottle');
        final statusStr = _gmPriceRequestStatus.toLowerCase();
        String fileName = "price_request_report_gm_${typeStr}_${statusStr}.xlsx";

        final contentDisposition = streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match = RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint('downloadGMPriceRequestReportAsExcel error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingGMPriceExcel = false;
      notifyListeners();
    }
  }

  Future<void> downloadGMFOCReportAsExcel(BuildContext context) async {
    if (!hasGMFocFilterSelected) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Please select filters"),
            backgroundColor: Colors.red,
          ),
        );
      }
      return;
    }
    try {
      _isDownloadingGMFocExcel = true;
      _gmFocExcelProgress = 0.0;
      notifyListeners();

      final Map<String, String> queryParams = {
        'region': _gmFocReqRegion,
        'type': _gmFocRequestType,
        'status': _gmFocRequestStatus,
        'route': _gmFocReqRoute,
      };

      if (_gmFocReqFromDate != null) {
        queryParams['fromDate'] = _gmFocReqFromDate!.toIso8601String();
      }

      if (_gmFocReqToDate != null) {
        queryParams['toDate'] = DateTime(_gmFocReqToDate!.year,
                _gmFocReqToDate!.month, _gmFocReqToDate!.day, 23, 59, 59)
            .toIso8601String();
      }

      final uri = Uri.parse('$backendUrl/api/price-foc-gm/foc-report/excel-direct')
          .replace(queryParameters: queryParams);

      debugPrint("📡 Calling API for GM FOC Report Excel: $uri");

      final client = http.Client();
      final request = http.Request('GET', uri);
      final streamedResponse = await client.send(request);

      if (streamedResponse.statusCode != 200) {
        final errMsg = 'GM FOC report excel download failed: ${streamedResponse.statusCode}';
        debugPrint('❌ $errMsg');
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text("Excel download failed. Server unavailable"),
              backgroundColor: Colors.red,
            ),
          );
        }
        client.close();
        return;
      }

      final totalBytes = streamedResponse.contentLength ?? 0;
      final bytesList = <int>[];
      int receivedBytes = 0;

      await for (final chunk in streamedResponse.stream) {
        bytesList.addAll(chunk);
        receivedBytes += chunk.length;
        if (totalBytes > 0) {
          _gmFocExcelProgress = (receivedBytes / totalBytes) * 100;
        } else {
          _gmFocExcelProgress = (receivedBytes / (receivedBytes + 5000)) * 100;
        }
        notifyListeners();
      }
      client.close();

      final bytes = Uint8List.fromList(bytesList);
      if (kIsWeb) {
        final typeStr = _gmFocRequestType.toLowerCase().replaceAll('petbottle', 'pet_bottle');
        final statusStr = _gmFocRequestStatus.toLowerCase();
        String fileName = "foc_report_gm_${typeStr}_${statusStr}.xlsx";

        final contentDisposition = streamedResponse.headers['content-disposition'];
        if (contentDisposition != null) {
          final match = RegExp(r'filename="?([^"]+)"?').firstMatch(contentDisposition);
          if (match != null && match.group(1) != null) {
            fileName = match.group(1)!;
          }
        }

        final blob = html.Blob(
          [bytes],
          'application/vnd.openxmlformats-officedocument.spreadsheetml.sheet',
        );
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      }
    } catch (e) {
      debugPrint('downloadGMFOCReportAsExcel error: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text("Excel download failed. Server unavailable"),
            backgroundColor: Colors.red,
          ),
        );
      }
    } finally {
      _isDownloadingGMFocExcel = false;
      notifyListeners();
    }
  }
}
