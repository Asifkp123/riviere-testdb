import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Sales Executive/models/EnquiryModel.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesManager/salesManagerMainProvider.dart';
import 'package:riviere/Modules/SalesManager/modalClass/MissingAndExcessModel.dart';
import 'package:riviere/Modules/Admin(web)/views/reportsScreen/widgets/reports_screen_widgets.dart';
import 'package:riviere/Modules/General Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';
import 'package:riviere/Modules/Branch Manager (web)/views/new_enquiry_details_for_bm.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:dropdown_button2/dropdown_button2.dart';

class NewEnquiryScreenGM extends StatefulWidget {
  final String? regionName;
  final String? regionId;

  const NewEnquiryScreenGM({
    super.key,
    this.regionName,
    this.regionId,
  });

  @override
  State<NewEnquiryScreenGM> createState() => _NewEnquiryScreenGMState();
}

class _NewEnquiryScreenGMState extends State<NewEnquiryScreenGM> {
  int currentPage = 1;
  int rowsPerPage = 50;

  String _selectedRegionId = 'All';
  String _selectedRegionName = 'All Regions';
  final TextEditingController _routeSearchController = TextEditingController();
  TextEditingController? _routeTextController;

  @override
  void dispose() {
    _routeSearchController.dispose();
    super.dispose();
  }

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
      _fetchInitialData();
    });
  }

  void _fetchInitialData() {
    final salesPro = Provider.of<SalesManagerMainProvider>(context, listen: false);
    salesPro.enquiryLimit = rowsPerPage;
    salesPro.clearEnquiryFilters(_selectedRegionId, regionName: _selectedRegionName);
    salesPro.getSalesManagerRoutesAndExecutivesGM(
      regionId: (_selectedRegionId == 'All' || _selectedRegionId.isEmpty) ? null : _selectedRegionId,
    );
    salesPro.fetchEnquiriesPaginated(
      _selectedRegionId,
      regionName: _selectedRegionName,
      isRefresh: true,
      context: context,
    );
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
      currentPage = 1;
    });

    _routeTextController?.clear();

    final salesPro = Provider.of<SalesManagerMainProvider>(context, listen: false);
    salesPro.selectedNewEnquiryRoute = '';
    salesPro.selectedNewEnquiryExecutiveId = '';
    salesPro.getSalesManagerRoutesAndExecutivesGM(
      regionId: (_selectedRegionId == 'All' || _selectedRegionId.isEmpty) ? null : _selectedRegionId,
    );
    salesPro.fetchEnquiriesPaginated(
      _selectedRegionId,
      regionName: _selectedRegionName,
      isRefresh: true,
      context: context,
    );
  }

  void _showRowsPerPageMenu(BuildContext context, TapDownDetails details) {
    final RenderBox overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox;
    final position = RelativeRect.fromRect(
      Rect.fromLTWH(
          details.globalPosition.dx, details.globalPosition.dy - 160, 0, 0),
      Offset.zero & overlay.size,
    );

    showMenu<int>(
      context: context,
      position: position,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      color: Colors.white,
      elevation: 4,
      items: [25, 50, 100, 200].map((int value) {
        final isSelected = rowsPerPage == value;
        return PopupMenuItem<int>(
          value: value,
          height: 38,
          child: Row(
            children: [
              Text(
                "$value rows",
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
                  color: isSelected ? const Color(0xFF304BA5) : Colors.black87,
                ),
              ),
              if (isSelected) ...[
                const Spacer(),
                const Icon(Icons.check, size: 16, color: Color(0xFF304BA5)),
              ],
            ],
          ),
        );
      }).toList(),
    ).then((int? newValue) {
      if (!mounted) return;
      if (newValue != null && newValue != rowsPerPage) {
        setState(() {
          rowsPerPage = newValue;
          currentPage = 1;
        });
        final salesPro =
            Provider.of<SalesManagerMainProvider>(context, listen: false);
        salesPro.enquiryLimit = newValue;
        salesPro.fetchEnquiriesPaginated(
          _selectedRegionId,
          regionName: _selectedRegionName,
          isRefresh: true,
          context: context,
        );
      }
    });
  }

  Widget _buildPaginationRow(
      SalesManagerMainProvider salesPro, int currentPg, int totalPages) {
    return ReportPaginationWidget(
      currentPage: currentPg,
      totalPages: totalPages,
      rowsPerPage: rowsPerPage,
      onPageChanged: (page) {
        if (salesPro.isEnquiryLoading) return;
        setState(() {
          currentPage = page;
        });
        salesPro.fetchEnquiryPage(
          page,
          _selectedRegionId,
          regionName: _selectedRegionName,
          context: context,
        );
      },
      onRowsPerPageTap: (details) {
        _showRowsPerPageMenu(context, details);
      },
    );
  }

  Future<void> _showDateRangePickerDialog(
      BuildContext context, SalesManagerMainProvider salesPro, String regionId) async {
    DateTime? tempStart = salesPro.enquirySelectedFromDate;
    DateTime? tempEnd = salesPro.enquirySelectedToDate;
    bool isManual = false;

    final fromController = TextEditingController(
      text: tempStart != null
          ? "${tempStart.day.toString().padLeft(2, '0')}/${tempStart.month.toString().padLeft(2, '0')}/${tempStart.year}"
          : "",
    );
    final toController = TextEditingController(
      text: tempEnd != null
          ? "${tempEnd.day.toString().padLeft(2, '0')}/${tempEnd.month.toString().padLeft(2, '0')}/${tempEnd.year}"
          : "",
    );

    await showDialog(
      context: context,
      builder: (BuildContext ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return Dialog(
              surfaceTintColor: Colors.white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Container(
                width: 360,
                height: 430,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        const Text(
                          "Select Date Range",
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.w600,
                            color: Colors.black87,
                          ),
                        ),
                        Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            IconButton(
                              icon: Icon(
                                isManual
                                    ? Icons.calendar_month
                                    : Icons.edit_calendar_outlined,
                                size: 20,
                                color: const Color(0xFF304BA5),
                              ),
                              tooltip: isManual
                                  ? "Switch to Calendar"
                                  : "Switch to Manual Input",
                              onPressed: () {
                                setDialogState(() {
                                  isManual = !isManual;
                                });
                              },
                            ),
                            InkWell(
                              onTap: () => Navigator.pop(ctx),
                              borderRadius: BorderRadius.circular(15),
                              child: Container(
                                padding: const EdgeInsets.all(4),
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Color(0xFFF1F3F5),
                                ),
                                child: const Icon(
                                  Icons.close,
                                  size: 16,
                                  color: Color(0xFF364152),
                                ),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Divider(height: 1),
                    const SizedBox(height: 8),
                    Expanded(
                      child: isManual
                          ? Padding(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 4,
                                vertical: 12,
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  TextField(
                                    controller: fromController,
                                    keyboardType: TextInputType.datetime,
                                    style: const TextStyle(fontSize: 13),
                                    decoration: InputDecoration(
                                      labelText: "From Date (DD/MM/YYYY)",
                                      hintText: "DD/MM/YYYY",
                                      labelStyle: const TextStyle(fontSize: 12),
                                      hintStyle: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF7A8290),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 12,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 18),
                                  TextField(
                                    controller: toController,
                                    keyboardType: TextInputType.datetime,
                                    style: const TextStyle(fontSize: 13),
                                    decoration: InputDecoration(
                                      labelText: "To Date (DD/MM/YYYY)",
                                      hintText: "DD/MM/YYYY",
                                      labelStyle: const TextStyle(fontSize: 12),
                                      hintStyle: const TextStyle(
                                        fontSize: 12,
                                        color: Color(0xFF7A8290),
                                      ),
                                      border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      contentPadding:
                                          const EdgeInsets.symmetric(
                                        horizontal: 14,
                                        vertical: 12,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            )
                          : SfDateRangePicker(
                              backgroundColor: Colors.white,
                              selectionMode: DateRangePickerSelectionMode.range,
                              selectionColor: const Color(0xFF304BA5),
                              startRangeSelectionColor: const Color(0xFF304BA5),
                              endRangeSelectionColor: const Color(0xFF304BA5),
                              rangeSelectionColor:
                                  const Color(0xFF304BA5).withOpacity(0.12),
                              todayHighlightColor: const Color(0xFF304BA5),
                              initialSelectedRange: tempStart != null &&
                                      tempEnd != null
                                  ? PickerDateRange(tempStart, tempEnd)
                                  : (tempStart != null
                                      ? PickerDateRange(tempStart, tempStart)
                                      : null),
                              headerStyle: const DateRangePickerHeaderStyle(
                                backgroundColor: Colors.white,
                                textAlign: TextAlign.center,
                                textStyle: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                  color: Colors.black87,
                                ),
                              ),
                              monthViewSettings:
                                  const DateRangePickerMonthViewSettings(
                                firstDayOfWeek: 1,
                                viewHeaderStyle: DateRangePickerViewHeaderStyle(
                                  backgroundColor: Colors.white,
                                ),
                              ),
                              monthCellStyle:
                                  const DateRangePickerMonthCellStyle(
                                textStyle: TextStyle(color: Colors.black87),
                              ),
                              onSelectionChanged:
                                  (DateRangePickerSelectionChangedArgs args) {
                                if (args.value is PickerDateRange) {
                                  setDialogState(() {
                                    tempStart = args.value.startDate;
                                    tempEnd = args.value.endDate ??
                                        args.value.startDate;
                                    if (tempStart != null) {
                                      fromController.text =
                                          "${tempStart!.day.toString().padLeft(2, '0')}/${tempStart!.month.toString().padLeft(2, '0')}/${tempStart!.year}";
                                    }
                                    if (tempEnd != null) {
                                      toController.text =
                                          "${tempEnd!.day.toString().padLeft(2, '0')}/${tempEnd!.month.toString().padLeft(2, '0')}/${tempEnd!.year}";
                                    }
                                  });
                                }
                              },
                            ),
                    ),
                    const SizedBox(height: 6),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: () {
                            setState(() {
                              currentPage = 1;
                            });
                            salesPro.setEnquiryFilterDateRange(
                              null,
                              null,
                              regionId,
                              regionName: _selectedRegionName,
                            );
                            Navigator.pop(ctx);
                          },
                          child: const Text(
                            "Clear",
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 12,
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        ElevatedButton(
                          onPressed: () {
                            if (isManual) {
                              try {
                                List<String> d1 =
                                    fromController.text.trim().split('/');
                                List<String> d2 =
                                    toController.text.trim().split('/');

                                if (d1.length == 3 && d2.length == 3) {
                                  final s = DateTime(
                                    int.parse(d1[2]),
                                    int.parse(d1[1]),
                                    int.parse(d1[0]),
                                  );
                                  final e = DateTime(
                                    int.parse(d2[2]),
                                    int.parse(d2[1]),
                                    int.parse(d2[0]),
                                    23,
                                    59,
                                    59,
                                  );
                                  setState(() {
                                    currentPage = 1;
                                  });
                                  salesPro.setEnquiryFilterDateRange(
                                    s,
                                    e,
                                    regionId,
                                    regionName: _selectedRegionName,
                                  );
                                  Navigator.pop(ctx);
                                } else {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text(
                                          "Invalid date format! Use DD/MM/YYYY"),
                                      backgroundColor: Colors.red,
                                    ),
                                  );
                                }
                              } catch (e) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Invalid date format! Use DD/MM/YYYY"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            } else {
                              if (tempStart != null) {
                                final end = tempEnd ?? tempStart!;
                                setState(() {
                                  currentPage = 1;
                                });
                                salesPro.setEnquiryFilterDateRange(
                                  tempStart!,
                                  end,
                                  regionId,
                                  regionName: _selectedRegionName,
                                );
                              }
                              Navigator.pop(ctx);
                            }
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xFF304BA5),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(18),
                            ),
                            elevation: 0,
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 8,
                            ),
                          ),
                          child: const Text(
                            "Apply",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 12,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_WidgetBM(
        title: 'New Enquiries',
        fontWeight: wt600,
        fontSize: 16,
        onBackPressed: () {
          final dashboardProvider =
              Provider.of<DashboardScreenProviderForGM>(context, listen: false);
          if (dashboardProvider.showNewEnquiries == true) {
            dashboardProvider.backEnquiries();
          } else if (Navigator.of(context).canPop()) {
            back(context);
          } else {
            dashboardProvider.backEnquiries();
          }
        },
      ),
      body: Padding(
        padding: const EdgeInsets.all(14.0),
        child: Container(
          width: double.infinity,
          height: double.infinity,
          padding: const EdgeInsets.all(16.0),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: whiteEBEB),
          ),
          child: Column(
            children: [
              // FILTERS ROW
              Consumer<SalesManagerMainProvider>(
                builder: (context, salesPro, child) {
                  // Ensure routes are loaded if they are empty
                  if (salesPro.combinedRouteAndStaffList
                          .where((e) => e.type == "route")
                          .isEmpty) {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (mounted) {
                        salesPro.getSalesManagerRoutesAndExecutivesGM(
                          regionId: _selectedRegionId == 'All' ? null : _selectedRegionId,
                        );
                      }
                    });
                  }

                  final Map<String, RouteOrExecutiveModel> routeMap = {};

                  for (final route in salesPro.salesManagerRoutes) {
                    final name = route.routeName.trim();
                    if (name.isEmpty ||
                        name.toLowerCase() == 'all' ||
                        name.toLowerCase() == 'all routes' ||
                        name.toLowerCase() == 'all route') {
                      continue;
                    }
                    if (_selectedRegionId != 'All' &&
                        _selectedRegionId.isNotEmpty &&
                        route.regionId.isNotEmpty &&
                        route.regionId != _selectedRegionId) {
                      continue;
                    }
                    routeMap[name] = RouteOrExecutiveModel(
                      id: route.routeId,
                      displayName: name,
                      type: 'route',
                      regionId: route.regionId,
                      routeId: route.routeId,
                    );
                  }

                  for (final item in salesPro.combinedRouteAndStaffList) {
                    if (item.type != 'route') continue;
                    final name = item.displayName.trim();
                    if (name.isEmpty ||
                        name.toLowerCase() == 'all' ||
                        name.toLowerCase() == 'all routes' ||
                        name.toLowerCase() == 'all route') {
                      continue;
                    }
                    if (_selectedRegionId != 'All' &&
                        _selectedRegionId.isNotEmpty &&
                        item.regionId.isNotEmpty &&
                        item.regionId != _selectedRegionId) {
                      continue;
                    }
                    if (!routeMap.containsKey(name)) {
                      routeMap[name] = item;
                    }
                  }

                  final List<String> routeNames = routeMap.keys.toList()
                    ..sort((a, b) => a.compareTo(b));

                  return Padding(
                    padding: const EdgeInsets.only(bottom: 12.0),
                    child: Row(
                      children: [
                        // Region Dropdown
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Consumer<MainProvider>(
                              builder: (context, regionProvider, child) {
                                final uniqueRegions = <String, Map<String, String>>{};
                                for (final region in regionProvider.regions) {
                                  final name = region['name']?.trim() ?? '';
                                  if (name.isEmpty ||
                                      name.toLowerCase() == 'all' ||
                                      name.toLowerCase() == 'all regions') {
                                    continue;
                                  }
                                  uniqueRegions[name] = region;
                                }

                                final allRegionsList = [
                                  {'name': 'All Regions', 'id': 'All'},
                                  ...uniqueRegions.values,
                                ];

                                final isCurrentValid = allRegionsList.any(
                                    (r) => r['name'] == _selectedRegionName);
                                final currentValue = isCurrentValid
                                    ? _selectedRegionName
                                    : 'All Regions';

                                return DropdownButtonHideUnderline(
                                  child: DropdownButton<String>(
                                    dropdownColor: Colors.white,
                                    value: currentValue,
                                    hint: Row(
                                      children: [
                                        const Icon(
                                          Icons.location_on_outlined,
                                          size: 18,
                                          color: black5454,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            _selectedRegionName.isNotEmpty
                                                ? _selectedRegionName
                                                : "All Regions",
                                            style: const TextStyle(
                                              fontSize: 14,
                                              color: black5454,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    ),
                                    icon: const Icon(
                                      Icons.keyboard_arrow_down,
                                      size: 18,
                                      color: black5454,
                                    ),
                                    isExpanded: true,
                                    items: allRegionsList.map((region) {
                                      final rName = region['name'] ?? '';
                                      return DropdownMenuItem<String>(
                                        value: rName,
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.location_on_outlined,
                                              size: 16,
                                              color: blue3F9D,
                                            ),
                                            const SizedBox(width: 8),
                                            Expanded(
                                              child: Text(
                                                rName,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w500,
                                                  color: Colors.black87,
                                                ),
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                    onChanged: (val) {
                                      if (val == null) return;
                                      final match = allRegionsList.firstWhere(
                                        (r) => r['name'] == val,
                                        orElse: () =>
                                            {'id': 'All', 'name': val},
                                      );
                                      _onRegionSelected(match);
                                    },
                                  ),
                                );
                              },
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Date Range Picker Button
                        Expanded(
                          child: InkWell(
                            onTap: () {
                              _showDateRangePickerDialog(
                                context,
                                salesPro,
                                _selectedRegionId,
                              );
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 12),
                              height: 46,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: Colors.white,
                                border: Border.all(color: Colors.grey.shade300),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.calendar_month,
                                    color: black5454,
                                    size: 20,
                                  ),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Text(
                                      salesPro.enquirySelectedFromDate != null &&
                                              salesPro.enquirySelectedToDate !=
                                                  null
                                          ? "${salesPro.formattedEnquirySelectedFromDate} - ${salesPro.formattedEnquirySelectedToDate}"
                                          : "Select Date Range",
                                      style: const TextStyle(
                                          fontSize: 14,
                                          fontWeight: FontWeight.w500,
                                          color: black5454),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Route Dropdown Filter with Search
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            height: 46,
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: Colors.grey.shade300),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton2<String>(
                                isExpanded: true,
                                hint: const Text(
                                  "Route",
                                  style: TextStyle(
                                    fontSize: 14,
                                    color: black5454,
                                  ),
                                  overflow: TextOverflow.ellipsis,
                                ),
                                value: (salesPro.selectedNewEnquiryRoute.isNotEmpty &&
                                        routeNames.contains(salesPro.selectedNewEnquiryRoute))
                                    ? salesPro.selectedNewEnquiryRoute
                                    : null,
                                items: routeNames.map((rName) {
                                  return DropdownMenuItem<String>(
                                    value: rName,
                                    child: Text(
                                      rName,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        fontWeight: FontWeight.w500,
                                        color: Colors.black87,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  );
                                }).toList(),
                                onChanged: (val) {
                                  if (val == null) return;
                                  setState(() {
                                    currentPage = 1;
                                  });
                                  final selectedModel = routeMap[val] ??
                                      RouteOrExecutiveModel(
                                        id: val,
                                        displayName: val,
                                        type: 'route',
                                        regionId: _selectedRegionId,
                                      );
                                  salesPro.filterEnquiriesByRoutePaginated(
                                    selectedModel,
                                    _selectedRegionId,
                                    regionName: _selectedRegionName,
                                  );
                                },
                                buttonStyleData: const ButtonStyleData(
                                  height: 46,
                                  padding: EdgeInsets.zero,
                                ),
                                iconStyleData: IconStyleData(
                                  icon: (salesPro.selectedNewEnquiryRoute.isNotEmpty &&
                                          routeNames.contains(salesPro.selectedNewEnquiryRoute))
                                      ? InkWell(
                                          onTap: () {
                                            setState(() {
                                              currentPage = 1;
                                            });
                                            salesPro.filterEnquiriesByRoutePaginated(
                                              null,
                                              _selectedRegionId,
                                              regionName: _selectedRegionName,
                                            );
                                          },
                                          child: const Icon(
                                            Icons.clear,
                                            size: 18,
                                            color: black5454,
                                          ),
                                        )
                                      : const Icon(
                                          Icons.keyboard_arrow_down,
                                          size: 18,
                                          color: black5454,
                                        ),
                                ),
                                dropdownStyleData: DropdownStyleData(
                                  maxHeight: 300,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: Colors.white,
                                  ),
                                  elevation: 4,
                                ),
                                menuItemStyleData: const MenuItemStyleData(
                                  height: 40,
                                ),
                                dropdownSearchData: DropdownSearchData(
                                  searchController: _routeSearchController,
                                  searchInnerWidgetHeight: 50,
                                  searchInnerWidget: Container(
                                    height: 50,
                                    padding: const EdgeInsets.only(
                                      top: 8,
                                      bottom: 4,
                                      right: 8,
                                      left: 8,
                                    ),
                                    child: TextFormField(
                                      expands: true,
                                      maxLines: null,
                                      controller: _routeSearchController,
                                      decoration: InputDecoration(
                                        isDense: true,
                                        contentPadding: const EdgeInsets.symmetric(
                                          horizontal: 10,
                                          vertical: 8,
                                        ),
                                        hintText: 'Search Route...',
                                        hintStyle: const TextStyle(fontSize: 13, color: Colors.grey),
                                        prefixIcon: const Icon(Icons.search, size: 18, color: Colors.grey),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8),
                                          borderSide: BorderSide(color: Colors.grey.shade300),
                                        ),
                                        focusedBorder: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(8),
                                          borderSide: const BorderSide(color: Color(0xFF304BA5)),
                                        ),
                                      ),
                                    ),
                                  ),
                                  searchMatchFn: (item, searchValue) {
                                    return (item.value ?? '')
                                        .toLowerCase()
                                        .contains(searchValue.toLowerCase());
                                  },
                                ),
                                onMenuStateChange: (isOpen) {
                                  if (!isOpen) {
                                    _routeSearchController.clear();
                                  }
                                },
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Refresh / Clear Filter Button
                        InkWell(
                          onTap: () {
                            setState(() {
                              currentPage = 1;
                            });
                            _routeTextController?.clear();
                            salesPro.clearEnquiryFilters(
                              _selectedRegionId,
                              regionName: _selectedRegionName,
                            );
                            salesPro.getSalesManagerRoutesAndExecutivesGM(
                              regionId: _selectedRegionId == 'All'
                                  ? null
                                  : _selectedRegionId,
                            );
                          },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: blue3F9D,
                            ),
                            alignment: Alignment.center,
                            child: const Icon(
                              Icons.refresh,
                              color: Colors.white,
                              size: 20,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        // Export Excel Button
                        InkWell(
                          onTap: salesPro.isExportingEnquiriesExcel
                              ? null
                              : () {
                                  final effRoute = (salesPro
                                          .selectedNewEnquiryRoute.isNotEmpty
                                      ? salesPro.selectedNewEnquiryRoute
                                      : _routeTextController?.text.trim() ??
                                          '');
                                  salesPro.exportEnquiriesToExcel(
                                    _selectedRegionId,
                                    context: context,
                                    regionName: _selectedRegionName,
                                    routeText: effRoute,
                                  );
                                },
                          child: Container(
                            width: 40,
                            height: 40,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.white,
                              border: Border.all(color: Colors.grey.shade300),
                            ),
                            alignment: Alignment.center,
                            child: salesPro.isExportingEnquiriesExcel
                                ? const SizedBox(
                                    width: 25,
                                    height: 25,
                                    child: CircularProgressIndicator(
                                      color: Colors.grey,
                                      strokeWidth: 2,
                                    ),
                                  )
                                : Image.asset(
                                    "assets/icons/excel.png",
                                    height: 20,
                                    width: 20,
                                  ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
              // PAGINATED LIST VIEW
              Expanded(
                child: Consumer<SalesManagerMainProvider>(
                  builder: (context58, value, child) {
                    if (value.isBackendServerNotFound) {
                      WidgetsBinding.instance.addPostFrameCallback((_) {
                        if (context.mounted) {
                          ScaffoldMessenger.of(context).hideCurrentSnackBar();
                        }
                      });
                    }

                    return Column(
                      children: [
                        sizedBoxHT10,
                        value.isEnquiryLoading
                            ? const Expanded(
                                child: Center(
                                  child: Padding(
                                    padding:
                                        EdgeInsets.symmetric(vertical: 40.0),
                                    child: CircularProgressIndicator(
                                      color: blue0DED,
                                    ),
                                  ),
                                ),
                              )
                            : value.isBackendServerNotFound
                                ? Expanded(
                                    child: Center(
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          const Icon(Icons.cloud_off,
                                              size: 64,
                                              color: Colors.redAccent),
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
                                                fontSize: 14,
                                                color: Colors.grey),
                                          ),
                                          const SizedBox(height: 16),
                                          ElevatedButton.icon(
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: blue0DED,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 24,
                                                      vertical: 12),
                                            ),
                                            onPressed: () {
                                              value.fetchEnquiriesPaginated(
                                                _selectedRegionId,
                                                regionName: _selectedRegionName,
                                                isRefresh: true,
                                                context: context,
                                              );
                                            },
                                            icon: const Icon(Icons.refresh,
                                                color: Colors.white),
                                            label: const Text(
                                              "Retry",
                                              style: TextStyle(
                                                  color: Colors.white),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  )
                                : value.filteredEnquirySM.isEmpty
                                    ? Expanded(
                                        child: SizedBox(
                                          height: height / 2.5,
                                          child: const Center(
                                            child: Text_Widget(
                                              text: "No enquiries found",
                                              fontSize: 15,
                                            ),
                                          ),
                                        ),
                                      )
                                    : Expanded(
                                        child: ListView.separated(
                                          itemBuilder: (context, index) {
                                            final enquiryList =
                                                value.filteredEnquirySM;
                                            return InkWell(
                                              onTap: () {
                                                callNext(
                                                  NewEnquiryDetailsForBM(
                                                    enquiry: enquiryList[index],
                                                    addedRegion:
                                                        _selectedRegionId,
                                                  ),
                                                  context,
                                                );
                                              },
                                              child: AdminEnquiryCard(
                                                enquiry: enquiryList[index],
                                              ),
                                            );
                                          },
                                          separatorBuilder: (context, index) =>
                                              sizedBoxHT10,
                                          itemCount:
                                              value.filteredEnquirySM.length,
                                        ),
                                      ),
                        if (!value.isBackendServerNotFound) ...[
                          const SizedBox(height: 10),
                          Builder(
                            builder: (context) {
                              final int totalPages = value.enquiryTotalDocs > 0
                                  ? (value.enquiryTotalDocs / rowsPerPage)
                                      .ceil()
                                      .clamp(1, 1 << 30)
                                  : (value.enquiryTotalPages > 0
                                      ? value.enquiryTotalPages
                                      : 1);
                              final int currentPg = currentPage.clamp(
                                  1, totalPages > 0 ? totalPages : 1);
                              return _buildPaginationRow(
                                  value, currentPg, totalPages);
                            },
                          ),
                        ],
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class AdminEnquiryCard extends StatelessWidget {
  final EnquiryModel enquiry;
  const AdminEnquiryCard({super.key, required this.enquiry});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final iconSize = width / 67.36 > 18 ? width / 67.36 : 18.0;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: whiteEBEB),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                customerCategoryBadge(enquiry.customerCategory),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Image.asset(
                      'assets/web/icons/personWithCircle.png',
                      width: iconSize,
                    ),
                    sizedBoxWT10,
                    Expanded(
                      child: Text(
                        enquiry.customerName,
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: black0000,
                          ),
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                sizedBoxHT10,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            'assets/icons/buildingblackicon.png',
                            width: iconSize,
                          ),
                          sizedBoxWT10,
                          Text(
                            enquiry.buildingName,
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: 16,
                                fontWeight: wt600,
                                color: black1111,
                              ),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxWT10,
                      Row(
                        children: [
                          Image.asset(
                            'assets/web/icons/mage_building-b.png',
                            width: iconSize,
                          ),
                          sizedBoxWT3,
                          Text(
                            enquiry.buildingNumber.isNotEmpty
                                ? enquiry.buildingNumber
                                : 'N/A',
                            style: GoogleFonts.poppins(
                              textStyle: const TextStyle(
                                fontSize: 16,
                                color: black1111,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                sizedBoxHT10,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _buildDetailsRow(width, enquiry),
                  ),
                ),
                sizedBoxHT10,
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      Text(
                        'Enquiry  -',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      sizedBoxWT3,
                      Text(
                        enquiry.addedBy.isNotEmpty ? enquiry.addedBy : 'N/A',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                      sizedBoxWT10,
                      Text(
                        'Enquiry Status -',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      sizedBoxWT5,
                      statusBadge(enquiry.enquiryStatus),
                      sizedBoxWT10,
                      Text(
                        'Customer Code -',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            color: grey5454,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ),
                      sizedBoxWT3,
                      Text(
                        enquiry.customerCode.isNotEmpty
                            ? enquiry.customerCode
                            : 'N/A',
                        style: GoogleFonts.poppins(
                          textStyle: const TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                DateFormat('dd/MM/yyyy HH:mm:a').format(enquiry.enquiryDate),
                style: GoogleFonts.poppins(
                  textStyle: const TextStyle(
                    fontSize: 13,
                    color: Colors.grey,
                  ),
                ),
              ),
              sizedBoxHT20,
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text_Widget(
                    text:
                        enquiry.addedType.isNotEmpty ? enquiry.addedType : 'N/A',
                    fontSize: 14,
                    fontweight: wt400,
                    color: black1111,
                  ),
                  sizedBoxHT5,
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }
}

List<Widget> _buildDetailsRow(double width, EnquiryModel enquiry) {
  final iconSize = width / 67.36 > 16 ? width / 67.36 : 16.0;
  final List<Map<String, dynamic>> details = [
    {
      'icon': 'assets/icons/call.png',
      'text': enquiry.customerPhone.isNotEmpty ? enquiry.customerPhone : 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/web/icons/emptyGallonBottleNew.png',
      'text': enquiry.requiredBottles.toString(),
      'isBlue': false,
    },
    {
      'icon': 'assets/icons/floor.png',
      'text': enquiry.floor.isNotEmpty ? enquiry.floor : 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/images/bed.png',
      'text': enquiry.roomNumber.isNotEmpty ? enquiry.roomNumber : 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/images/location.png',
      'text': enquiry.region.isNotEmpty ? enquiry.region : 'N/A',
      'isBlue': true,
    },
    {
      'icon': 'assets/icons/routeIcon.png',
      'text': enquiry.route.isNotEmpty ? enquiry.route : 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/web/icons/mage_building-b.png',
      'text': enquiry.buildingNumber.isNotEmpty ? enquiry.buildingNumber : 'N/A',
      'isBlue': false,
    },
    {
      'icon': 'assets/web/icons/customer id.png',
      'text': enquiry.customerCode.isNotEmpty
          ? enquiry.customerCode
          : (enquiry.customerId.isNotEmpty ? enquiry.customerId : 'N/A'),
      'isBlue': false,
    },
    {
      'icon': 'assets/web/icons/price.png',
      'text': enquiry.customerPrice > 0
          ? '${enquiry.customerPrice.toStringAsFixed(enquiry.customerPrice.truncateToDouble() == enquiry.customerPrice ? 0 : 2)} AED'
          : 'N/A',
      'isBlue': false,
    },
  ];

  return details
      .expand((detail) => [
            Image.asset(
              detail['icon'],
              width: iconSize,
              color: detail['isBlue'] ? blue8ED0 : null,
            ),
            sizedBoxWT5,
            Text(
              detail['text'],
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: detail['isBlue'] ? blue8ED0 : black1111,
                ),
              ),
            ),
            const SizedBox(width: 14),
          ])
      .toList();
}

Widget customerCategoryBadge(String text) => Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 7.5),
      decoration: BoxDecoration(
        color: blueF3FF,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Image.asset(
            'assets/images/user.png',
            width: 11,
            height: 11,
            color: blue3F9D,
          ),
          sizedBoxWT5,
          Text(
            text.isNotEmpty ? text : 'Customer',
            style: GoogleFonts.poppins(
              fontSize: 10,
              color: blue3F9D,
              fontWeight: wt500,
            ),
          ),
        ],
      ),
    );

Widget statusBadge(String status) {
  Color bgColor;
  Color textColor;
  String displayName;

  switch (status.toUpperCase()) {
    case 'SALE':
      bgColor = const Color(0xFFE8F5E9);
      textColor = const Color(0xFF2E7D32);
      displayName = 'Saled';
      break;
    case 'SAVED':
      bgColor = const Color(0xFFE3F2FD);
      textColor = const Color(0xFF1565C0);
      displayName = 'Saved';
      break;
    case 'FOLLOW_UP':
      bgColor = const Color(0xFFFFF3E0);
      textColor = const Color(0xFFE65100);
      displayName = 'Follow Up';
      break;
    case 'CANCELLED':
      bgColor = const Color(0xFFFFEBEE);
      textColor = const Color(0xFFC62828);
      displayName = 'Cancelled';
      break;
    case 'NOT_REQUIRED':
      bgColor = const Color(0xFFECEFF1);
      textColor = const Color(0xFF37474F);
      displayName = 'Not Required';
      break;
    case 'COMPLETED':
      bgColor = const Color(0xFFE8F5E9);
      textColor = const Color(0xFF2E7D32);
      displayName = 'Completed';
      break;
    default:
      bgColor = const Color(0xFFF5F5F5);
      textColor = const Color(0xFF616161);
      displayName = status.isNotEmpty ? status : 'Pending';
  }

  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
    decoration: BoxDecoration(
      color: bgColor,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: textColor.withOpacity(0.3)),
    ),
    child: Text(
      displayName,
      style: GoogleFonts.poppins(
        fontSize: 13,
        fontWeight: FontWeight.w600,
        color: textColor,
      ),
    ),
  );
}

