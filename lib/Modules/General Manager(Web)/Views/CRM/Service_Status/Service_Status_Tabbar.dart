
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/serviceAggrementDetailsList.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/serviceAgreementforsalesmanager.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/calendarWidgets/app_date_button.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Branch Manager (web)/Branch Controller/dashboardScreenProviderforBM.dart';
import '../../../../SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import '../../../../SalesManager/modalClass/MissingAndExcessModel.dart';
import '../../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../../../../General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import '../../../../../Widgets/firestore_pagination_widget.dart';


class SalesManagerServiceAgreementScreenTabBar extends StatefulWidget {
  final Function(String) onCategorySelected;
  final int ServiceNew;
  final int SerivceExtra;
  final int ServiceReturn;
  final int ServiceLost;
  final int ServiceCancel;
  final String? selectedCategory;

  const SalesManagerServiceAgreementScreenTabBar({
    super.key,
    required this.onCategorySelected,
    required this.ServiceNew,
    required this.SerivceExtra,
    required this.ServiceReturn,
    required this.ServiceLost,
    required this.ServiceCancel,
    this.selectedCategory,
  });

  @override
  State<SalesManagerServiceAgreementScreenTabBar> createState() =>
      _SalesManagerServiceAgreementScreenTabBarState();
}

class _SalesManagerServiceAgreementScreenTabBarState
    extends State<SalesManagerServiceAgreementScreenTabBar> {
  late String _currentCategory;

  @override
  void initState() {
    super.initState();
    _currentCategory = _normalize(widget.selectedCategory ?? "New");
  }

  @override
  void didUpdateWidget(
      covariant SalesManagerServiceAgreementScreenTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedCategory != null &&
        widget.selectedCategory != oldWidget.selectedCategory) {
      _currentCategory = _normalize(widget.selectedCategory!);
    }
  }

  String _normalize(String cat) {
    if (cat.isEmpty) return "New";
    final lower = cat.toLowerCase();
    if (lower == "new") return "New";
    if (lower == "extra") return "Extra";
    if (lower == "return") return "Return";
    if (lower == "lost") return "Lost";
    if (lower == "cancel") return "Cancel";
    return cat[0].toUpperCase() + cat.substring(1).toLowerCase();
  }

  void _selectCategory(String category) {
    setState(() {
      _currentCategory = category;
    });
    widget.onCategorySelected(category);
  }

  Widget _buildTabItem(String title, int count) {
    final bool isSelected =
        _currentCategory.toLowerCase() == title.toLowerCase();
    return Expanded(
      child: InkWell(
        onTap: () => _selectCategory(title),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          height: 32,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(7),
            color: isSelected ? blue3F9D : greyF3F3,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Flexible(
                child: Text_Widget(
                  text: title,
                  fontSize: 12,
                  fontweight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? Colors.white : Colors.black,
                  textOverflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 8,
                  vertical: 2,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color.fromARGB(40, 255, 255, 255)
                      : Colors.black.withOpacity(0.08),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: Text_Widget(
                  text: count.toString(),
                  fontSize: 11,
                  fontweight: FontWeight.w500,
                  color: isSelected ? Colors.white : Colors.black87,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: whiteE6E6),
        borderRadius: BorderRadius.circular(10.91),
        color: whiteFFFF,
      ),
      width: double.infinity,
      child: Row(
        children: [
          _buildTabItem("New", widget.ServiceNew),
          sizedBoxWT10,
          _buildTabItem("Extra", widget.SerivceExtra),
          sizedBoxWT10,
          _buildTabItem("Return", widget.ServiceReturn),
          sizedBoxWT10,
          _buildTabItem("Lost", widget.ServiceLost),
          sizedBoxWT10,
          _buildTabItem("Cancel", widget.ServiceCancel),
        ],
      ),
    );
  }
}

class ServiceStatusTabbarGM extends StatefulWidget {
  final String userPhone;
  final String? regionName;
  final String? regionId;

  const ServiceStatusTabbarGM({
    super.key,
    required this.userPhone,
    this.regionName,
    this.regionId,
  });

  @override
  State<ServiceStatusTabbarGM> createState() => _ServiceStatusTabbarGMState();
}

class _ServiceStatusTabbarGMState extends State<ServiceStatusTabbarGM> {
  String _selectedRegionId = 'All';
  String _selectedRegionName = 'All Regions';
  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.regionName != null && widget.regionName!.isNotEmpty) {
      _selectedRegionName = widget.regionName!;
    }
    if (widget.regionId != null && widget.regionId!.isNotEmpty) {
      _selectedRegionId = widget.regionId!;
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mainPro = Provider.of<MainProvider>(context, listen: false);
      if (mainPro.regions.isEmpty) {
        mainPro.fetchRegionsForGM();
      }
      _fetchAgreementsAndCounts();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onRegionSelected(Map<String, String> region) {
    final newId = region['id'] ?? 'All';
    final newName = region['name'] ?? 'All Regions';
    if (_selectedRegionId == newId && _selectedRegionName == newName) {
      return;
    }
    setState(() {
      _selectedRegionName = newName;
      _selectedRegionId = newId;
    });

    _fetchAgreementsAndCounts();
  }

  void _fetchAgreementsAndCounts({int page = 0}) {
    if (!mounted) return;
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context, listen: false);

    DateTime firstDate;
    DateTime endDate;
    if (homeProvider.serviceAgreementStartDate != null &&
        homeProvider.serviceAgreementEndDate != null) {
      final s = homeProvider.serviceAgreementStartDate!;
      final e = homeProvider.serviceAgreementEndDate!;
      firstDate = DateTime(s.year, s.month, s.day, 0, 0, 0);
      endDate = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
    } else {
      DateTime day = DateTime.now();
      firstDate = DateTime(day.year, day.month, day.day, 0, 0, 0);
      endDate = DateTime(day.year, day.month, day.day, 23, 59, 59, 999);
      homeProvider.initializeServiceAgreementDate(day);
    }

    final currentCategory =
        categoryProvider.selectedSalesManagerCategory.isNotEmpty
            ? categoryProvider.selectedSalesManagerCategory
            : "NEW";

    final effectiveRegionId =
        _selectedRegionId == 'All' ? '' : _selectedRegionId;
    categoryProvider.selectRegion(_selectedRegionName, effectiveRegionId);

    categoryProvider.fetchServiceAgreementsForGM(
      currentCategory.toUpperCase(),
      firstDate,
      endDate,
      page: page,
      queryText: _searchController.text.trim(),
    );

    categoryProvider.fetchServiceAgreementCountsForSalesManager(
      effectiveRegionId,
      firstDate,
      endDate,
    );
  }

  Future<void> _selectDate(BuildContext context) async {
    final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
        context,
        listen: false);
    final categoryProvider = Provider.of<MainProvider>(context, listen: false);

    await _showDateRangePickerDialog(
      context,
      dateProvider,
      categoryProvider,
    );
  }

  Widget _buildRegionDropdown() {
    return Consumer<MainProvider>(
      builder: (context, regionProvider, child) {
        final Map<String, Map<String, String>> uniqueRegions = {};
        for (final region in regionProvider.regions) {
          final name = (region["name"] ?? '').trim();
          final id = (region["id"] ?? '').trim();
          if (name.isEmpty ||
              id.isEmpty ||
              name.toLowerCase() == 'all' ||
              name.toLowerCase() == 'all regions') {
            continue;
          }
          uniqueRegions[id] = {'name': name, 'id': id};
        }

        final allRegionsList = [
          {'name': 'All Regions', 'id': 'All'},
          ...uniqueRegions.values,
        ];

        final isCurrentValid =
            allRegionsList.any((r) => r['id'] == _selectedRegionId);
        final currentSelectedId = isCurrentValid ? _selectedRegionId : 'All';

        return Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: whiteFFFF,
            borderRadius: BorderRadius.circular(14),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: currentSelectedId,
              hint: Row(
                children: [
                  const Icon(Icons.location_on_outlined,
                      size: 18, color: grey5454),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _selectedRegionName.isNotEmpty
                          ? _selectedRegionName
                          : "All Regions",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        color: grey5454,
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              icon: const Icon(
                Icons.keyboard_arrow_down,
                color: grey5454,
                size: 20,
              ),
              dropdownColor: whiteFFFF,
              borderRadius: BorderRadius.circular(14),
              items: allRegionsList.map((region) {
                return DropdownMenuItem<String>(
                  value: region['id'],
                  child: Row(
                    children: [
                      const Icon(Icons.location_on_outlined,
                          size: 16, color: blue3F9D),
                      const SizedBox(width: 8),
                      Expanded(
                        child: Text(
                          region['name'] ?? '',
                          overflow: TextOverflow.ellipsis,
                          style: GoogleFonts.poppins(
                            fontSize: 13,
                            fontWeight: FontWeight.w500,
                            color: black0000,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
              onChanged: (String? newRegionId) {
                if (newRegionId != null) {
                  final selected = allRegionsList.firstWhere(
                    (r) => r['id'] == newRegionId,
                    orElse: () => {'name': 'All Regions', 'id': 'All'},
                  );
                  _onRegionSelected(selected);
                }
              },
            ),
          ),
        );
      },
    );
  }

  Future<void> _showDateRangePickerDialog(
    BuildContext context,
    ServiceAgreementProviderForSalesMan dateProvider,
    MainProvider categoryProvider,
  ) async {
    PickerDateRange? pickedRange =
        dateProvider.serviceAgreementStartDate != null &&
                dateProvider.serviceAgreementEndDate != null
            ? PickerDateRange(
                dateProvider.serviceAgreementStartDate!,
                dateProvider.serviceAgreementEndDate!,
              )
            : null;

    bool isManual = false;
    final DateFormat dFormat = DateFormat('dd/MM/yyyy');
    final TextEditingController startController = TextEditingController(
      text: dateProvider.serviceAgreementStartDate != null
          ? dFormat.format(dateProvider.serviceAgreementStartDate!)
          : "",
    );
    final TextEditingController endController = TextEditingController(
      text: dateProvider.serviceAgreementEndDate != null
          ? dFormat.format(dateProvider.serviceAgreementEndDate!)
          : "",
    );

    await showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return AlertDialog(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(20),
              ),
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    isManual ? "Enter Dates" : "Select Date Range",
                    style: GoogleFonts.poppins(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    icon: Icon(
                      isManual ? Icons.calendar_today : Icons.edit,
                      color: blue3F9D,
                    ),
                    onPressed: () {
                      setState(() {
                        isManual = !isManual;
                      });
                    },
                  ),
                ],
              ),
              content: SizedBox(
                width: 320,
                height: 350,
                child: isManual
                    ? Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const SizedBox(height: 20),
                          TextField(
                            controller: startController,
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                              DateInputFormatter(),
                            ],
                            decoration: InputDecoration(
                              labelText: "From Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                          const SizedBox(height: 20),
                          TextField(
                            controller: endController,
                            keyboardType: TextInputType.datetime,
                            inputFormatters: [
                              FilteringTextInputFormatter.digitsOnly,
                              LengthLimitingTextInputFormatter(10),
                              DateInputFormatter(),
                            ],
                            decoration: InputDecoration(
                              labelText: "To Date (DD/MM/YYYY)",
                              hintText: "DD/MM/YYYY",
                              border: OutlineInputBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                            ),
                          ),
                        ],
                      )
                    : SfDateRangePicker(
                        headerStyle: DateRangePickerHeaderStyle(
                          textStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        monthCellStyle: DateRangePickerMonthCellStyle(
                          blackoutDateTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                          disabledDatesTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                          leadingDatesTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                          textStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                          weekendTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                          todayTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                          trailingDatesTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                          specialDatesTextStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        rangeSelectionColor: blue3F9D.withOpacity(0.1),
                        todayHighlightColor: blue3F9D,
                        selectionColor: blue3F9D,
                        startRangeSelectionColor: blue3F9D,
                        endRangeSelectionColor: blue3F9D,
                        rangeTextStyle: GoogleFonts.poppins(
                          fontWeight: FontWeight.w500,
                        ),
                        selectionMode: DateRangePickerSelectionMode.range,
                        initialSelectedRange: pickedRange ??
                            (dateProvider.serviceAgreementStartDate != null
                                ? PickerDateRange(
                                    dateProvider.serviceAgreementStartDate!,
                                    dateProvider.serviceAgreementEndDate ??
                                        dateProvider.serviceAgreementStartDate!,
                                  )
                                : null),
                        minDate: DateTime(2020),
                        onSelectionChanged:
                            (DateRangePickerSelectionChangedArgs args) {
                          if (args.value is PickerDateRange) {
                            setState(() {
                              pickedRange = args.value;
                            });
                          }
                        },
                      ),
              ),
              actions: [
                TextButton(
                  onPressed: () {
                    final now = DateTime.now();
                    dateProvider.initializeServiceAgreementDate(now);
                    final firstDate =
                        DateTime(now.year, now.month, now.day, 0, 0, 0);
                    final endDate =
                        DateTime(now.year, now.month, now.day, 23, 59, 59, 999);
                    final currentCategory =
                        categoryProvider.selectedSalesManagerCategory;
                    final effectiveRegionId =
                        _selectedRegionId == 'All' ? '' : _selectedRegionId;
                    categoryProvider.selectRegion(
                        _selectedRegionName, effectiveRegionId);

                    categoryProvider.fetchServiceAgreementsForGM(
                      currentCategory.toUpperCase(),
                      firstDate,
                      endDate,
                      page: 0,
                      queryText: _searchController.text.trim(),
                    );
                    categoryProvider.fetchServiceAgreementCountsForSalesManager(
                      effectiveRegionId,
                      firstDate,
                      endDate,
                    );
                    Navigator.pop(context);
                  },
                  child: Text(
                    "Clear",
                    style: GoogleFonts.poppins(color: Colors.grey),
                  ),
                ),
                TextButton(
                  onPressed: () => Navigator.pop(context),
                  child: Text(
                    "Cancel",
                    style: GoogleFonts.poppins(color: blue3F9D),
                  ),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: blue3F9D,
                  ),
                  onPressed: () {
                    DateTime? start;
                    DateTime? end;

                    if (isManual) {
                      try {
                        List<String> d1 = startController.text.split('/');
                        List<String> d2 = endController.text.split('/');
                        start = DateTime(
                          int.parse(d1[2]),
                          int.parse(d1[1]),
                          int.parse(d1[0]),
                          0,
                          0,
                          0,
                        );
                        end = DateTime(
                          int.parse(d2[2]),
                          int.parse(d2[1]),
                          int.parse(d2[0]),
                          23,
                          59,
                          59,
                          999,
                        );
                      } catch (e) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text("Invalid date format! Use DD/MM/YYYY"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }
                    } else if (pickedRange != null &&
                        pickedRange!.startDate != null) {
                      final s = pickedRange!.startDate!;
                      final e = pickedRange!.endDate ?? s;
                      start = DateTime(s.year, s.month, s.day, 0, 0, 0);
                      end = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                    } else if (dateProvider.serviceAgreementStartDate != null) {
                      final s = dateProvider.serviceAgreementStartDate!;
                      final e = dateProvider.serviceAgreementEndDate ?? s;
                      start = DateTime(s.year, s.month, s.day, 0, 0, 0);
                      end = DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                    }

                    if (start != null && end != null) {
                      if (start.isAfter(end)) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                            content:
                                Text("Start date cannot be after end date"),
                            backgroundColor: Colors.red,
                          ),
                        );
                        return;
                      }

                      dateProvider.initializeServiceAgreementDateRange(
                          start, end);

                      final currentCategory =
                          categoryProvider.selectedSalesManagerCategory;
                      final effectiveRegionId =
                          _selectedRegionId == 'All' ? '' : _selectedRegionId;
                      categoryProvider.selectRegion(
                          _selectedRegionName, effectiveRegionId);

                      categoryProvider.fetchServiceAgreementsForGM(
                        currentCategory.toUpperCase(),
                        start,
                        end,
                        page: 0,
                        queryText: _searchController.text.trim(),
                      );
                      categoryProvider.fetchServiceAgreementCountsForSalesManager(
                        effectiveRegionId,
                        start,
                        end,
                      );
                      Navigator.pop(context);
                    }
                  },
                  child: Text(
                    "Apply",
                    style: GoogleFonts.poppins(color: whiteFFFF),
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final homeProvider =
        Provider.of<ServiceAgreementProviderForSalesMan>(context);
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    final categoryProvider = Provider.of<MainProvider>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Service Agreements",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          try {
            final dashboardProvider =
                Provider.of<DashboardScreenProviderForGM>(context,
                    listen: false);
            if (dashboardProvider.showServiceAgreement == true) {
              dashboardProvider.backServiceAgreement();
              return;
            }
          } catch (_) {}
          if (Navigator.of(context).canPop()) {
            back(context);
          }
          try {
            provider.backAgreement();
          } catch (_) {}
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Consumer<MainProvider>(
              builder: (context, catPro, child) {
                return SalesManagerServiceAgreementScreenTabBar(
                  selectedCategory: catPro.selectedSalesManagerCategory,
                  onCategorySelected: (category) {
                    final dateProvider =
                        Provider.of<ServiceAgreementProviderForSalesMan>(context,
                            listen: false);
                    final mainpro =
                        Provider.of<MainProvider>(context, listen: false);
                    final smPro = Provider.of<SalesManagerMainProvider>(context,
                        listen: false);

                    catPro.setSalesManagerCategory(category);
                    mainpro.clearRouteFilter();
                    smPro.selectedRoute = "All";

                    DateTime firstDate;
                    DateTime endDate;
                    if (dateProvider.serviceAgreementStartDate != null &&
                        dateProvider.serviceAgreementEndDate != null) {
                      final s = dateProvider.serviceAgreementStartDate!;
                      final e = dateProvider.serviceAgreementEndDate!;
                      firstDate = DateTime(s.year, s.month, s.day, 0, 0, 0);
                      endDate =
                          DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                    } else {
                      DateTime day = DateTime.now();
                      firstDate =
                          DateTime(day.year, day.month, day.day, 0, 0, 0);
                      endDate = DateTime(
                          day.year, day.month, day.day, 23, 59, 59, 999);
                      dateProvider.initializeServiceAgreementDate(day);
                    }

                    final effectiveRegionId =
                        _selectedRegionId == 'All' ? '' : _selectedRegionId;
                    catPro.fetchServiceAgreementsForGM(
                      category.toUpperCase(),
                      firstDate,
                      endDate,
                      page: 0,
                      queryText: _searchController.text.trim(),
                    );

                    catPro.fetchServiceAgreementCountsForSalesManager(
                      effectiveRegionId,
                      firstDate,
                      endDate,
                    );
                  },
                  ServiceNew: catPro.countNewSA,
                  SerivceExtra: catPro.countExtraSA,
                  ServiceReturn: catPro.countReturnSA,
                  ServiceLost: catPro.countLostSA,
                  ServiceCancel: catPro.countCancelSA,
                );
              },
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                SizedBox(
                  width: 200,
                  child: _buildRegionDropdown(),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Container(
                    height: 48,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(14),
                      color: whiteFFFF,
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 10.0),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.search,
                          color: grey5454,
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextFormField(
                            controller: _searchController,
                            onChanged: (value) {
                              categoryProvider
                                  .searchServiceAgreementsSalesManagerCustomersGM(
                                      value);
                            },
                            onFieldSubmitted: (value) {
                              categoryProvider
                                  .searchServiceAgreementsSalesManagerCustomersGM(
                                      value);
                            },
                            decoration: InputDecoration(
                              hintText:
                                  "Search Customer Name, Phone, Code / ID",
                              hintStyle: GoogleFonts.poppins(
                                color: grey5454,
                                fontWeight: FontWeight.w400,
                                fontSize: 14,
                              ),
                              border: InputBorder.none,
                            ),
                            style: GoogleFonts.poppins(
                              color: grey5454,
                              fontWeight: FontWeight.w400,
                              fontSize: 14,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  onTap: () => _selectDate(context),
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 14),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: grey5454.withOpacity(0.3),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.calendar_month,
                          color: blue3F9D,
                          size: 20,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          homeProvider.serviceAgreementDateTime.isNotEmpty
                              ? homeProvider.serviceAgreementDateTime
                              : "Select Date Range",
                          style: GoogleFonts.poppins(
                            color:
                                homeProvider.serviceAgreementDateTime.isNotEmpty
                                    ? black0000
                                    : grey5454,
                            fontWeight:
                                homeProvider.serviceAgreementDateTime.isNotEmpty
                                    ? FontWeight.w500
                                    : FontWeight.w400,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  onTap: () {
                    final query = _searchController.text.trim();
                    categoryProvider
                        .searchServiceAgreementsSalesManagerCustomersGM(
                            query);
                  },
                  child: Container(
                    height: 48,
                    padding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.search,
                          color: whiteFFFF,
                          size: 20,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Search',
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: whiteFFFF,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                InkWell(
                  onTap: () {
                    _searchController.clear();
                    final now = DateTime.now();
                    homeProvider.initializeServiceAgreementDate(now);
                    setState(() {
                      _selectedRegionId = 'All';
                      _selectedRegionName = 'All Regions';
                    });

                    final startOfDay =
                        DateTime(now.year, now.month, now.day, 0, 0, 0);
                    final endOfDay = DateTime(
                        now.year, now.month, now.day, 23, 59, 59, 999);
                    final currentCategory =
                        categoryProvider.selectedSalesManagerCategory;

                    categoryProvider.selectRegion('All Regions', '');
                    categoryProvider
                        .searchServiceAgreementsSalesManagerCustomersGM("");
                    categoryProvider.fetchServiceAgreementsForGM(
                      currentCategory.toUpperCase(),
                      startOfDay,
                      endOfDay,
                      page: 0,
                      queryText: "",
                    );
                    categoryProvider
                        .fetchServiceAgreementCountsForSalesManager(
                      '',
                      startOfDay,
                      endOfDay,
                    );
                  },
                  child: Container(
                    height: 48,
                    width: 48,
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(color: grey5454.withOpacity(0.3)),
                    ),
                    child: const Center(
                      child: Icon(
                        Icons.replay,
                        size: 22,
                        color: black0000,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Consumer<MainProvider>(
              builder: (context, value, child) {
                return value.isBackendServerNotFound
                    ? Expanded(
                        child: Center(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              const Icon(Icons.cloud_off,
                                  size: 64, color: Colors.redAccent),
                              const SizedBox(height: 16),
                              const Text(
                                "Backend server not found",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.redAccent,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                "Please ensure the backend server is running and try again.",
                                style: TextStyle(
                                    fontSize: 14, color: Colors.grey),
                              ),
                              const SizedBox(height: 16),
                              ElevatedButton.icon(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: blue0DED,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 24, vertical: 12),
                                ),
                                onPressed: () {
                                  _fetchAgreementsAndCounts();
                                },
                                icon: const Icon(Icons.refresh,
                                    color: Colors.white),
                                label: const Text(
                                  "Retry",
                                  style: TextStyle(color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                      )
                    : value.isLoadingService
                        ? const Expanded(
                            child: Center(
                              child: CircularProgressIndicator(),
                            ),
                          )
                        : Expanded(
                            child: ServiceAgreementForSalesManagerGM(
                              userPhone: widget.userPhone,
                            ),
                          );
              },
            ),
            if (!categoryProvider.isBackendServerNotFound &&
                !categoryProvider.isLoadingService &&
                categoryProvider
                    .filterserviceAgreementsBySalesManager.isNotEmpty)
              Consumer2<MainProvider, ServiceAgreementProviderForSalesMan>(
                builder: (context, mainPro, datePro, child) {
                  final currentCategory = mainPro.selectedSalesManagerCategory;
                  DateTime firstDate;
                  DateTime endDate;
                  if (datePro.serviceAgreementStartDate != null &&
                      datePro.serviceAgreementEndDate != null) {
                    final s = datePro.serviceAgreementStartDate!;
                    final e = datePro.serviceAgreementEndDate!;
                    firstDate = DateTime(s.year, s.month, s.day, 0, 0, 0);
                    endDate =
                        DateTime(e.year, e.month, e.day, 23, 59, 59, 999);
                  } else {
                    final selectedDate = datePro.serviceAgreementDate;
                    firstDate = DateTime(selectedDate.year,
                        selectedDate.month, selectedDate.day, 0, 0, 0);
                    endDate = DateTime(selectedDate.year,
                        selectedDate.month, selectedDate.day, 23, 59, 59, 999);
                  }

                  return FirestorePaginationWidget(
                    totalDocCount: mainPro.serviceAgreementDocCount,
                    pageSize: mainPro.serviceAgreementPageSize,
                    currentPageIndex: mainPro.serviceAgreementCurrentPageIndex,
                    isLoading: mainPro.isLoadingService,
                    callType: currentCategory,
                    onPageSelected: (pageIndex, callType) {
                      mainPro.fetchServiceAgreementsForGM(
                        currentCategory.toUpperCase(),
                        firstDate,
                        endDate,
                        page: pageIndex,
                        queryText: _searchController.text.trim(),
                      );
                    },
                    onPreviousPage: () {
                      mainPro.fetchServiceAgreementsForGM(
                        currentCategory.toUpperCase(),
                        firstDate,
                        endDate,
                        page: mainPro.serviceAgreementCurrentPageIndex - 1,
                        queryText: _searchController.text.trim(),
                      );
                    },
                    onNextPage: (callType) {
                      mainPro.fetchServiceAgreementsForGM(
                        currentCategory.toUpperCase(),
                        firstDate,
                        endDate,
                        page: mainPro.serviceAgreementCurrentPageIndex + 1,
                        queryText: _searchController.text.trim(),
                      );
                    },
                  );
                },
              ),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategoryForSalesManager(
      String category, BuildContext context) {
    switch (category) {
      case "New":
        return SalesMAnagerNewServiceAgreement(context);
      case "Extra":
        return SalesMAnagerNewServiceAgreement2(context);
      case "Return":
        return SalesMAnagerNewServiceAgreement3(context);
      case "Lost":
        return SalesMAnagerNewServiceAgreement4(context);
      case "Cancel":
        return SalesMAnagerNewServiceAgreement5(context);
      default:
        return SalesMAnagerNewServiceAgreement6(context);
    }
  }
}

List<String> Servicename = [
  "Deposit",
  "Facilities",
  "Deposit",
];

Widget SalesMAnagerNewServiceAgreement(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<MainProvider>(
    builder: (context, provider, child) {
      return Consumer<MainProvider>(
          builder: (context57, provider, child) {
            return provider.serviceAgreementsBySalesManager.isNotEmpty
                ?ListView.builder(
                itemCount: provider.serviceAgreementsBySalesManager.length,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context58, index) {
                  var item=provider.serviceAgreementsBySalesManager[index];
                  return InkWell(
                    onTap: () {
                      provider.toggleExtra(index);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 10,
                      ),
                      margin: const EdgeInsets.only(bottom: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(7),
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          item.fiveGallonBottle.deposit!=0?  Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                  text: "Five Gallon - Deposit (${item.fiveGallonBottle.deposit})",
                                  fontSize: font12h,
                                  fontweight: wt400,
                                  color: Colors.black),
                              Text_Widget(
                                  text:"${item.fiveGallonBottle.deposit*item.fiveGallonBottle.depositPrice} AED",
                                  fontSize: font12h,
                                  fontweight: wt400,
                                  color: Colors.black),
                            ],
                          ):const SizedBox.shrink(),
                          item.fiveGallonBottle.facility!=0?  Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                    text: "Five Gallon - Facility (${item.fiveGallonBottle.facility})",
                                    fontSize: font12h,
                                    fontweight: wt400,
                                    color: Colors.black),
                                Text_Widget(
                                    text:item.agreementType=="LOST"?item.fiveGallonBottle.depositPrice.toString():"0 AED",
                                    fontSize: font12h,
                                    fontweight: wt400,
                                    color: Colors.black),
                              ],
                            ),
                          ):const SizedBox.shrink(),
                          item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().isNotEmpty?
                          Padding(
                            padding: const EdgeInsets.only(top: 5),
                            child: ListView.builder(
                                itemCount:item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList().length,
                                physics: const NeverScrollableScrollPhysics(),
                                shrinkWrap: true,
                                itemBuilder: (BuildContext context5,int index){
                                  var productItem=item.products.values.where((e)=>e.productCategory == "Pet Bottles").toList()[index];
                                  return  Padding(
                                    padding: const EdgeInsets.symmetric(vertical:2),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                            text: '${productItem.productName}(${productItem.quantity})',

                                            fontSize: font12h,
                                            fontweight: wt400,
                                            color: Colors.black
                                        ),
                                        Text_Widget(
                                            text: '${productItem.price*productItem.quantity} AED',
                                            fontSize: font12h,
                                            fontweight: wt400,
                                            color: Colors.black
                                        )
                                      ],
                                    ),
                                  );

                                }),
                          ):const SizedBox.shrink(),
                          item.products.values.where((e)=>e.productCategory == "Accessories").toList().isNotEmpty?
                          ListView.builder(
                              itemCount: item.products.values.where((e)=>e.productCategory == "Accessories").toList().length,
                              physics: const NeverScrollableScrollPhysics(),
                              shrinkWrap: true,
                              itemBuilder: (BuildContext context5,int index){
                                var accessoriesItem= item.products.values.where((e)=>e.productCategory == "Accessories").toList()[index];
                                return  Padding(
                                  padding: const EdgeInsets.only(top: 5),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                          text: '${accessoriesItem.productName} - ${accessoriesItem.plans}(${accessoriesItem.quantity})',
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black
                                      ),
                                      Text_Widget(
                                          text: '${accessoriesItem.plans=="Sale"?accessoriesItem.price*accessoriesItem.quantity:0} AED',
                                          fontSize: font12h,
                                          fontweight: wt400,
                                          color: Colors.black
                                      )
                                    ],
                                  ),
                                );

                              }):const SizedBox.shrink(),
                          // Expanded content
                          if (item.isExpanded)
                            Column(
                              children: [
                                sizedBoxHT10,
                                const Divider(
                                  color: Colors.grey,
                                  endIndent: 3,
                                  indent: 3,
                                  thickness: 0.5,
                                ),
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/user 2.png",
                                      scale: 3,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: item.customerName,
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    const Icon(
                                      Icons.call_outlined,
                                      size: 18,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text:item.customerPhone,
                                      fontSize: font12,
                                      color: Colors.black,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Image.asset(
                                      "assets/images/corporate_fare.png",
                                      scale: 3,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text_Widget(
                                      text: "${item.buildingName} - ${item.buildingNumber}",
                                      fontSize: font12,
                                      color: Colors.black,
                                      fontweight: wt400,
                                    )
                                  ],
                                ),
                                sizedBoxHT5,
                                Row(
                                  children: [
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/Frame 15893.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.route,
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/iconservice.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.floor,
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                    const SizedBox(
                                      width: 10,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/bed.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        Text_Widget(
                                          text: item.roomNumber.isNotEmpty?item.roomNumber:"",
                                          fontSize: font12,
                                          color: Colors.black,
                                          fontweight: wt400,
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT16,
                                Consumer<ServiceAgreementProviderForSalesMan>(
                                    builder: (context54,serviceProvider,child) {

                                      return serviceProvider.isGeneratePdf?const SizedBox(
                                          height: 18,
                                          width: 18,
                                          child: CircularProgressIndicator(color: blue2C3F,)):
                                      InkWell(
                                        onTap: () async {
                                          print("Agreement Type: ${item.agreementType}");
                                          serviceProvider.isLoadingPdf(true);
                                          await ServiceAgreementsPdfExportInDb.shareServiceAgreementPdfHome(
                                              agreementType:item.agreementType.isNotEmpty? item.agreementType[0] + item.agreementType.substring(1).toLowerCase():"",
                                              customerData: item,
                                              serviceProvider: serviceProvider,
                                              totalAmount: item.totalPrice,
                                              userPhone: '',
                                              context: context
                                          );
                                        },
                                        child: Container(
                                          height: height / 19,
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                                color: Colors.black, width: 0.5),
                                          ),
                                          child:Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Image.asset(
                                                "assets/images/export.png",
                                                scale: 3,
                                              ),
                                              const SizedBox(
                                                width: 7,
                                              ),
                                              Text_Widget(
                                                text: "Share Agreement",
                                                fontSize: 13,
                                                fontweight: wt500,
                                              )
                                            ],
                                          ),
                                        ),
                                      );
                                    }
                                )
                              ],
                            ),
                          sizedBoxHT10,
                          // InkWell(
                          //   onTap: () {
                          //     value.toggle();
                          //   },
                          //   child: Container(
                          //       margin: EdgeInsets.only(top: 8),
                          //       padding: const EdgeInsets.all(4),
                          //       width: width / 1.2,
                          //       alignment: Alignment.center,
                          //       decoration: BoxDecoration(
                          //         borderRadius: BorderRadius.circular(16),
                          //         color: whitebar,
                          //       ),
                          //       child: Text_Widget(
                          //         text: value.isExpanded
                          //             ? 'Show Less'
                          //             : 'Show More',
                          //         fontSize: font9,
                          //         color: Colors.black,
                          //         fontweight: wt500,
                          //       )),
                          // ),
                        ],
                      ),
                    ),
                  );
                })
                :Container(
              height: height/2,
              alignment: Alignment.center,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text_Widget(text: "No Agreements Found!", fontSize: 13,fontweight: FontWeight.w500,),
                  sizedBoxHT5,
                  // const Text_Widget(text: "You haven't completed any orders yet.", fontSize: 11,fontweight: FontWeight.w400,color: grey5454,),
                  sizedBoxHT15,
                  if (provider.hasMoreServiceAgreements &&
                      provider.serviceAgreementsBySalesManager.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: provider.isLoadingMoreServiceAgreements
                          ? const CircularProgressIndicator()
                          : InkWell(
                        onTap: () async {
                          final dateProvider = Provider.of<ServiceAgreementProviderForSalesMan>(
                              context, listen: false);
                          DateTime selectedDate = dateProvider.serviceAgreementDate;
                          DateTime firstDate = DateTime(
                              selectedDate.year, selectedDate.month, selectedDate.day);
                          DateTime endDate = DateTime(selectedDate.year,
                              selectedDate.month, selectedDate.day, 23, 59, 59, 999);

                          await provider.fetchServiceAgreementsForGM(
                            provider.selectedSalesManagerCategory.toUpperCase(),
                            firstDate,
                            endDate,
                            isLoadMore: true,
                          );
                        },
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 12, horizontal: 20),
                          decoration: BoxDecoration(
                            color: Colors.blue,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Text(
                            "Load More........",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            );

          });
    },
  );
}

Widget SalesMAnagerNewServiceAgreement2(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4,
                                  color: black1111,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement3(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: 3,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '0 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement4(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "40 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Lost",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        index == 0
                            ? RichText(
                            text: TextSpan(children: [
                              TextSpan(
                                  text: "40 AED",
                                  style: GoogleFonts.poppins(
                                    color: redFF3B30,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                              TextSpan(
                                  text: " - ",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                              TextSpan(
                                  text: "40 AED",
                                  style: GoogleFonts.poppins(
                                    color: green34C7,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                              TextSpan(
                                  text: " = ",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                              TextSpan(
                                  text: "0 AED",
                                  style: GoogleFonts.poppins(
                                    color: black1111,
                                    fontWeight: FontWeight.w500,
                                    fontSize: 13,
                                  )),
                            ]))
                            : Row(
                          children: [
                            Text_Widget(
                                text: '1',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '-20 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: redFF3B30),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement5(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "20 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: "Deposit Amount",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                      Text_Widget(
                        text: "40 AED",
                        fontSize: font12,
                        color: Colors.black,
                      ),
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: "Return Amount",
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '40 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}

Widget SalesMAnagerNewServiceAgreement6(BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  return Consumer<ServiceAgreementProviderForSalesMan>(
    builder: (context, provider, child) {
      return ListView.builder(
        itemCount: Servicename.length,
        shrinkWrap: true,
        physics: ScrollPhysics(),
        itemBuilder: (context, index) {
          return InkWell(
            onTap: () {
              provider.toggle(index); // Toggle the specific index
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
              margin: const EdgeInsets.only(bottom: 15),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(7),
                boxShadow: [
                  BoxShadow(
                    color: grey.withOpacity(0.2),
                    spreadRadius: 1,
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                          text: "Five Gallon Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                      Text_Widget(
                          text: "6.5 AED / Bottle",
                          fontSize: font14,
                          fontweight: wt500,
                          color: blue3F9D),
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.only(top: 6),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text_Widget(
                            text: Servicename[index],
                            fontSize: font14,
                            fontweight: wt600,
                            color: Colors.black),
                        Row(
                          children: [
                            Text_Widget(
                                text: '2',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                            const SizedBox(width: 10),
                            const Text(" | ",
                                style: TextStyle(color: Colors.grey)),
                            const SizedBox(width: 5),
                            Text_Widget(
                                text: '13 AED',
                                fontSize: font14,
                                fontweight: wt600,
                                color: Colors.black),
                          ],
                        ),
                      ],
                    ),
                  ),
                  // Expanded content
                  if (provider.isExpanded(index))
                    Column(
                      children: [
                        sizedBoxHT10,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user.png",
                              scale: 4,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Rahman Ali",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        Divider(
                          color: Colors.grey,
                          endIndent: 3,
                          indent: 3,
                          thickness: 0.5,
                        ),
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Muhammed Irfan",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Icon(
                              Icons.call_outlined,
                              size: 18,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "7896755432",
                              fontSize: font12,
                              color: Colors.black,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Image.asset(
                              "assets/images/corporate_fare.png",
                              scale: 3,
                            ),
                            SizedBox(
                              width: 5,
                            ),
                            Text_Widget(
                              text: "Shadiya building - 101 A",
                              fontSize: font12,
                              color: Colors.black,
                              fontweight: wt400,
                            )
                          ],
                        ),
                        sizedBoxHT5,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/waterbottle.png",
                                  scale: 4.7,
                                  color: black1111,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "2",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/Frame 15893.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "109",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/iconservice.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "5",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                            SizedBox(
                              width: 10,
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  "assets/images/bed.png",
                                  scale: 4,
                                ),
                                SizedBox(
                                  width: 5,
                                ),
                                Text_Widget(
                                  text: "306",
                                  fontSize: font12,
                                  color: Colors.black,
                                  fontweight: wt400,
                                )
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT16,
                        Container(
                          height: height / 19,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(color: Colors.black, width: 0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/export.png",
                                scale: 3,
                              ),
                              SizedBox(
                                width: 7,
                              ),
                              Text_Widget(
                                text: "Agrement PDF",
                                fontSize: 13,
                                fontweight: wt500,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                  sizedBoxHT10,
                ],
              ),
            ),
          );
        },
      );
    },
  );
}
