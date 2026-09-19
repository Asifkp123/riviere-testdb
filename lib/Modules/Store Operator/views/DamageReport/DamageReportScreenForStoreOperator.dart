import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/modal/damgeReportModel.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';

import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Provider/damageController.dart';

class DamageReportStoreOperatorScreen extends StatefulWidget {
  const DamageReportStoreOperatorScreen({Key? key}) : super(key: key);

  @override
  State<DamageReportStoreOperatorScreen> createState() =>
      _DamageReportStoreOperatorScreenState();
}

class _DamageReportStoreOperatorScreenState
    extends State<DamageReportStoreOperatorScreen> {
  bool _showMoreFilters = false;

  Widget _buildViewMoreLessButton() {
    return TextButton.icon(
      onPressed: () {
        setState(() {
          _showMoreFilters = !_showMoreFilters;
        });
      },
      icon: Icon(
        _showMoreFilters ? Icons.expand_less : Icons.expand_more,
        color: const Color(0xFF3F9DBF),
        size: 20,
      ),
      label: Text(
        _showMoreFilters ? 'View Less' : 'View More',
        style: const TextStyle(
          color: Color(0xFF3F9DBF),
          fontWeight: FontWeight.w600,
          fontSize: 14,
        ),
      ),
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8),
          side: BorderSide(color: const Color(0xFF3F9DBF).withOpacity(0.5)),
        ),
        backgroundColor: const Color(0xFF3F9DBF).withOpacity(0.05),
      ),
    );
  }

  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<Damagecontroller>(context, listen: false).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<Damagecontroller>(
      builder: (context, provider, child) {
        return Scaffold(
            backgroundColor: Colors.white,
            appBar: Appbar_Widget(
              title:  'Damage Report',
              fontSize: 16,
              fontWeight: wt500,
              onBackPressed: () {
                Navigator.pop(context);
              },
            ),
            body: LayoutBuilder(
              builder: (context, constraints) {
                final bool isMobile = constraints.maxWidth < 600;
                final bool needsScroll = isMobile || constraints.maxHeight < 650;

                if (needsScroll) {
                  final tableHeight =
                      (MediaQuery.of(context).size.height * 0.65)
                          .clamp(400.0, 700.0);

                  return SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.only(
                          bottom: 20.0, left: 20.0, right: 20.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          _buildCustomTabBar(provider),
                          const SizedBox(height: 16),
                          _buildFilters(provider),
                          const SizedBox(height: 16),
                          SizedBox(
                            height: tableHeight,
                            child: _buildDataTable(provider),
                          ),
                        ],
                      ),
                    ),
                  );
                }

                return Padding(
                  padding: const EdgeInsets.only(
                      bottom: 20.0, left: 20.0, right: 20.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildCustomTabBar(provider),
                      const SizedBox(height: 20),
                      _buildFilters(provider),
                      const SizedBox(height: 20),
                      Expanded(
                        child: _buildDataTable(provider),
                      ),
                    ],
                  ),
                );
              },
            ));
      },
    );
  }

  Widget _buildCustomTabBar(Damagecontroller provider) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;
    return Row(
      children: [
        // Route Tab
        Expanded(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                provider.setSelectedTab(0);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: isMobile ? 10 : 14),
                decoration: BoxDecoration(
                  color: provider.selectedTabIndex == 0
                      ? Color(0xFF3F9DBF)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: provider.selectedTabIndex == 0
                        ? Color(0xFF3F9DBF)
                        : Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Route',
                    style: TextStyle(
                      fontSize: isMobile ? 13 : 16,
                      fontWeight: FontWeight.w600,
                      color: provider.selectedTabIndex == 0
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        SizedBox(width: 12),
        // Executive Tab
        Expanded(
          child: Material(
            color: Colors.transparent,
            child: InkWell(
              borderRadius: BorderRadius.circular(8),
              onTap: () {
                provider.setSelectedTab(1);
              },
              child: Container(
                padding: EdgeInsets.symmetric(vertical: isMobile ? 10 : 14),
                decoration: BoxDecoration(
                  color: provider.selectedTabIndex == 1
                      ? Color(0xFF3F9DBF)
                      : Colors.white,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(
                    color: provider.selectedTabIndex == 1
                        ? Color(0xFF3F9DBF)
                        : Colors.grey[300]!,
                    width: 1,
                  ),
                ),
                child: Center(
                  child: Text(
                    'Sales Executive',
                    style: TextStyle(
                      fontSize: isMobile ? 13 : 16,
                      fontWeight: FontWeight.w600,
                      color: provider.selectedTabIndex == 1
                          ? Colors.white
                          : Colors.grey[700],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildFilters(Damagecontroller provider) {
    final bool isMobile = MediaQuery.of(context).size.width < 600;
    final bool isTablet = MediaQuery.of(context).size.width >= 600 &&
        MediaQuery.of(context).size.width < 1024;

    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: isMobile
          ? _buildMobileFilters(provider)
          : isTablet
              ? _buildTabletFilters(provider)
              : _buildDesktopFilters(provider),
    );
  }

  Widget _buildDesktopFilters(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              flex: 3,
              child: provider.selectedTabIndex == 0
                  ? _buildRouteDropdown(provider)
                  : _buildStaffDropdown(provider),
            ),
            const SizedBox(width: 16),
            _buildClearButton(provider),
            const SizedBox(width: 16),

            _buildViewMoreLessButton(),
          ],
        ),
        if (_showMoreFilters) ...[
          const SizedBox(height: 16),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: _buildCategoryDropdown(provider)),
              const SizedBox(width: 16),
              Expanded(child: _buildReasonDropdown(provider)),
              const SizedBox(width: 16),
              Expanded(child: _buildDatePicker(provider)),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildTabletFilters(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(
              flex: 3,
              child: provider.selectedTabIndex == 0
                  ? _buildRouteDropdown(provider)
                  : _buildStaffDropdown(provider),
            ),
            const SizedBox(width: 12),
            _buildClearButton(provider),
            const SizedBox(width: 12),
            _buildViewMoreLessButton(),

          ],
        ),
        if (_showMoreFilters) ...[
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: _buildCategoryDropdown(provider)),
              const SizedBox(width: 12),
              Expanded(child: _buildReasonDropdown(provider)),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(child: _buildDatePicker(provider)),
            ],
          ),
        ],
      ],
    );
  }

  Widget _buildMobileFilters(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        provider.selectedTabIndex == 0
            ? _buildRouteDropdown(provider)
            : _buildStaffDropdown(provider),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            _buildClearButton(provider),
            _buildViewMoreLessButton(),

          ],
        ),
        if (_showMoreFilters) ...[
          const SizedBox(height: 12),
          _buildCategoryDropdown(provider),
          const SizedBox(height: 12),
          _buildReasonDropdown(provider),
          const SizedBox(height: 12),
          _buildDatePicker(provider),
        ],
      ],
    );
  }

  Widget _buildExcelButton(Damagecontroller provider) {
    return Consumer<Damagecontroller>(
      builder: (context, provider, _) {
        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              provider.exportDamageToExcel(
                provider.vehicleDamageList,
                provider.customerDamageList,
                provider.selectedTabIndex,
              );
            },
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.2),
                    offset: const Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: -1,
                  ),
                ],
              ),
              child: Image.asset(
                "assets/icons/excel.png",
                scale: 5,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildPdfButton(Damagecontroller provider) {
    return Consumer<Damagecontroller>(
      builder: (context, provider, _) {
        return Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () {
              provider.exportDamageToPdf(
                provider.vehicleDamageList,
                provider.customerDamageList,
                provider.selectedTabIndex,
              );
            },
            child: Container(
              height: 40,
              width: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                color: whiteFFFF,
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF000000).withOpacity(0.2),
                    offset: const Offset(0, 4),
                    blurRadius: 4,
                    spreadRadius: -1,
                  ),
                ],
              ),
              child: Image.asset(
                "assets/icons/pdf.png",
                scale: 5,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildClearButton(Damagecontroller provider) {
    return IconButton(
      onPressed: () {
        provider.clearFilters();
        provider.fetchDamageData();
      },
      icon: Icon(Icons.replay, color: Color(0xFF3F9DBF)),
      tooltip: 'Clear Filters',
    );
  }

  Widget _buildRouteDropdown(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Route',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Autocomplete<RouteModel>(
                  key: ValueKey(
                      provider.selectedRoute?.routeId ?? 'empty_route'),
                  initialValue: provider.selectedRoute != null
                      ? TextEditingValue(
                          text:
                              '${provider.selectedRoute!.routeNo} - ${provider.selectedRoute!.routeDescription}')
                      : TextEditingValue.empty,
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text.isEmpty) {
                      return provider.routes;
                    }
                    return provider.routes.where((route) {
                      return route.routeNo
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase()) ||
                          route.routeDescription
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase());
                    });
                  },
                  displayStringForOption: (RouteModel option) =>
                      '${option.routeNo} - ${option.routeDescription}',
                  onSelected: (RouteModel selection) {
                    provider.setSelectedRoute(selection);
                  },
                  fieldViewBuilder: (context, controller, focusNode, onSubmit) {
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        hintText: 'Search route...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                    );
                  },
                  optionsViewBuilder: (context, onSelected, options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 4,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: 400,
                          constraints: BoxConstraints(maxHeight: 200),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: provider.isLoadingRoutes
                              ? Center(child: CircularProgressIndicator())
                              : ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: options.length,
                                  itemBuilder: (context, index) {
                                    final route = options.elementAt(index);
                                    return ListTile(
                                      title: Text(
                                        '${route.routeNo} - ${route.routeDescription}',
                                      ),
                                      subtitle: Text(route.regionName),
                                      onTap: () => onSelected(route),
                                    );
                                  },
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (provider.selectedRoute != null)
                IconButton(
                  icon: Icon(Icons.close, size: 18),
                  onPressed: () {
                    provider.setSelectedRoute(null);
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildStaffDropdown(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Executive',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        Container(
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(
                child: Autocomplete<StaffModel>(
                  key: ValueKey(
                      provider.selectedStaff?.staffId ?? 'empty_staff'),
                  initialValue: provider.selectedStaff != null
                      ? TextEditingValue(
                          text:
                              '${provider.selectedStaff!.staffName} - ${provider.selectedStaff!.staffPhoneNumber}')
                      : TextEditingValue.empty,
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text.isEmpty) {
                      return provider.staffList;
                    }
                    return provider.staffList.where((staff) {
                      return staff.staffName
                              .toLowerCase()
                              .contains(textEditingValue.text.toLowerCase()) ||
                          staff.staffPhoneNumber
                              .contains(textEditingValue.text);
                    });
                  },
                  displayStringForOption: (StaffModel option) =>
                      '${option.staffName} - ${option.staffPhoneNumber}',
                  onSelected: (StaffModel selection) {
                    provider.setSelectedStaff(selection);
                  },
                  fieldViewBuilder: (context, controller, focusNode, onSubmit) {
                    return TextField(
                      controller: controller,
                      focusNode: focusNode,
                      decoration: InputDecoration(
                        hintText: 'Search executive...',
                        border: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(horizontal: 12),
                      ),
                    );
                  },
                  optionsViewBuilder: (context, onSelected, options) {
                    return Align(
                      alignment: Alignment.topLeft,
                      child: Material(
                        elevation: 4,
                        borderRadius: BorderRadius.circular(8),
                        child: Container(
                          width: 400,
                          constraints: BoxConstraints(maxHeight: 200),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: provider.isLoadingStaff
                              ? Center(child: CircularProgressIndicator())
                              : ListView.builder(
                                  padding: EdgeInsets.zero,
                                  shrinkWrap: true,
                                  itemCount: options.length,
                                  itemBuilder: (context, index) {
                                    final staff = options.elementAt(index);
                                    return ListTile(
                                      title: Text(staff.staffName),
                                      subtitle: Text(
                                        '${staff.staffPhoneNumber} - ${staff.staffRegion}',
                                      ),
                                      onTap: () => onSelected(staff),
                                    );
                                  },
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ),
              if (provider.selectedStaff != null)
                IconButton(
                  icon: Icon(Icons.close, size: 18),
                  onPressed: () {
                    provider.setSelectedStaff(null);
                  },
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildCategoryDropdown(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Category',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        Material(
          // ← ADD
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: provider.selectedCategory,
                items: provider.categoryOptions.map((category) {
                  return DropdownMenuItem(
                    value: category,
                    child: Text(category),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    provider.setSelectedCategory(value);
                  }
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildReasonDropdown(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Reason',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        Material(
          // ← ADD
          color: Colors.transparent,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                isExpanded: true,
                value: provider.selectedReason,
                hint: Text('All Reasons'),
                items: [
                  DropdownMenuItem(value: null, child: Text('All')),
                  ...provider.complaintReasonProducts
                      .map((p) => DropdownMenuItem(
                            value: p.productName,
                            child: Text(p.productName),
                          )),
                ],
                onChanged: (value) {
                  provider.setSelectedReason(value);
                },
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker(Damagecontroller provider) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Date Range',
          style: TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
            color: Colors.black87,
          ),
        ),
        SizedBox(height: 8),
        Material(
          color: Colors.transparent,
          child: InkWell(
            borderRadius: BorderRadius.circular(8),
            onTap: () async {
              PickerDateRange? pickedRange;

              await showDialog(
                barrierDismissible: false,
                context: context,
                builder: (dialogContext) {
                  return StatefulBuilder(
                    builder: (context, setDialogState) {
                      return AlertDialog(
                        title: const Text("Select Date Range"),
                        content: SizedBox(
                          width: 300,
                          height: 350,
                          child: SfDateRangePicker(
                            selectionMode: DateRangePickerSelectionMode.range,
                            initialSelectedRange: provider.startDate != null &&
                                    provider.endDate != null
                                ? PickerDateRange(
                                    provider.startDate!, provider.endDate!)
                                : null,
                            minDate: DateTime(2020),
                            maxDate: DateTime.now(),
                            onSelectionChanged:
                                (DateRangePickerSelectionChangedArgs args) {
                              setDialogState(() {
                                pickedRange = args.value;
                              });
                            },
                          ),
                        ),
                        actions: [
                          TextButton(
                            onPressed: () => Navigator.pop(dialogContext),
                            child: const Text("Cancel"),
                          ),
                          ElevatedButton(
                            onPressed: (pickedRange != null &&
                                    pickedRange!.startDate != null)
                                ? () {
                                    final selectedStart =
                                        pickedRange!.startDate!;
                                    final selectedEnd =
                                        pickedRange!.endDate ?? selectedStart;

                                    Navigator.pop(dialogContext);

                                    provider.startDate = selectedStart;
                                    provider.endDate = selectedEnd;

                                    provider.fetchDamageData();
                                  }
                                : null,
                            child: const Text("OK"),
                          ),
                        ],
                      );
                    },
                  );
                },
              );
            },
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 14),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey[300]!),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      provider.startDate != null
                          ? "${DateFormat('dd/MM/yyyy').format(provider.startDate!)}-${provider.endDate == null ? "End date" : DateFormat('dd/MM/yyyy').format(provider.endDate!)}"
                          : 'Select date Range',
                      style: TextStyle(
                        fontSize: 12,
                        color: provider.startDate != null &&
                                provider.endDate != null
                            ? Colors.black87
                            : Colors.grey[600],
                      ),
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  Icon(Icons.calendar_today, size: 18, color: Colors.grey[600]),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDataTable(Damagecontroller provider) {
    final ScrollController _horizontalController = ScrollController();
    if (provider.isLoadingDamageData) {
      return Center(
        child: CircularProgressIndicator(
          color: Color(0xFF3F9DBF),
        ),
      );
    }

    bool hasVehicleDamage = provider.vehicleDamageList.isNotEmpty;
    bool hasCustomerDamage = provider.customerDamageList.isNotEmpty;

    if (!hasVehicleDamage && !hasCustomerDamage) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox, size: 64, color: Colors.grey[400]),
            SizedBox(height: 16),
            Text(
              'No damage records found',
              style: TextStyle(fontSize: 16, color: Colors.grey[600]),
            ),
          ],
        ),
      );
    }

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Scrollbar(
        controller: _horizontalController,
        thumbVisibility: true,
        trackVisibility: true,
        thickness: 8,
        child: SingleChildScrollView(
          controller: _horizontalController,
          scrollDirection: Axis.horizontal,
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Table Header
                Container(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  decoration: BoxDecoration(
                    color: Color(0xFF3F9DBF).withOpacity(0.1),
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(8),
                      topRight: Radius.circular(8),
                    ),
                  ),
                  child: Row(
                    children: [
                      SizedBox(
                        width: 60,
                        child: Text(
                          'SL No',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      SizedBox(
                        width: 160,
                        child: Text(
                          'Date & Time',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      SizedBox(
                        width: 100,
                        child: Text(
                          provider.selectedTabIndex == 0 ? 'Route' : 'Staff',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      provider.selectedCategory != "Vehicle Damage"
                          ? SizedBox(
                              width: 200,
                              child: Text(
                                'Customer Name',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                            )
                          : SizedBox(width: 0),
                      provider.selectedCategory != "Vehicle Damage"
                          ? SizedBox(
                              width: 200,
                              child: Text(
                                'Customer Code',
                                style: TextStyle(
                                    fontWeight: FontWeight.bold, fontSize: 14),
                              ),
                            )
                          : SizedBox(width: 0),
                      SizedBox(
                        width: 250,
                        child: Text(
                          'Type',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      SizedBox(
                        width: 400,
                        child: Text(
                          'Damage Items',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      SizedBox(
                        width: 80,
                        child: Text(
                          'Quantity',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(
                        width: 170,
                        child: Text(
                          'Area of Damage',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(
                        width: 150,
                        child: Text(
                          'MFD Date',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(
                        width: 170,
                        child: Text(
                          'Condition',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(
                        width: 140,
                        child: Text(
                          'Water %',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(
                        width: 110,
                        child: Text(
                          'Action',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),

                // Table Body
                ...provider.vehicleDamageList.asMap().entries.map((entry) {
                  return _buildVehicleDamageRow(
                    entry.key + 1,
                    entry.value,
                    provider.selectedTabIndex,
                    provider,
                  );
                }).toList(),

                ...provider.customerDamageList.asMap().entries.map((entry) {
                  int startIndex =
                      provider.vehicleDamageList.length + entry.key + 1;
                  return _buildCustomerDamageRow(
                    startIndex,
                    entry.value,
                    provider.selectedTabIndex,
                    provider,
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleDamageRow(int slNo, VehicleDamageModel damage,
      int tabIndex, Damagecontroller provider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(slNo.toString(), style: TextStyle(fontSize: 14)),
          ),
          SizedBox(
            width: 160,
            child: Text(
              DateFormat('dd/MM/yyyy\nhh:mm a').format(damage.addedDate),
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 100,
            child: Text(
              tabIndex == 0
                  ? (damage.routeNumber.isNotEmpty
                      ? damage.routeNumber[0]
                      : '-')
                  : (damage.addedByName ?? 'Executive'),
              style: TextStyle(fontSize: 14),
            ),
          ),
          provider.selectedCategory != "Vehicle Damage"
              ? SizedBox(
                  width: 200,
                  child: Text(damage.customerData.customerName,
                      style: TextStyle(fontSize: 14)),
                )
              : SizedBox(width: 0),
          provider.selectedCategory != "Vehicle Damage"
              ? SizedBox(
                  width: 200,
                  child: Text(
                    damage.customerData.customerCode.trim().isNotEmpty &&
                            damage.customerData.customerCode != '-'
                        ? damage.customerData.customerCode
                        : (damage.customerData.customerId.trim().isNotEmpty
                            ? damage.customerData.customerId
                            : '-'),
                    style: const TextStyle(fontSize: 14),
                  ),
                )
              : SizedBox(width: 0),
          SizedBox(
            width: 250,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
              child: Text(
                'Vehicle Damage',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange[900],
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
          SizedBox(
            width: 400,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: damage.damageItems.map((item) {
                String cleanName =
                    item.productName.replaceAll('Filled Damage Bottle - ', '');
                return Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Text('Filled 5 Gallon Bottles - $cleanName',
                      style: TextStyle(fontSize: 14)),
                );
              }).toList(),
            ),
          ),
          SizedBox(
            width: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: damage.damageItems.map((item) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Text(item.quantity.toString(),
                      style: TextStyle(fontSize: 14)),
                );
              }).toList(),
            ),
          ),
          DamageRowEditorWidget(
            key: ValueKey('veh_${damage.id}_$slNo'),
            docId: damage.id,
            initialAreaOfDamage: damage.areaOfDamage,
            initialMfdDate: damage.mfdDateOfBottle,
            initialCondition: damage.conditionOfBottle,
            initialWaterPercentage: damage.waterPercentage,
            damageRemark: damage.damageRemark ?? '',
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerDamageRow(
      int slNo, CustomerDamageModel damage, int tabIndex, Damagecontroller provider) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border(bottom: BorderSide(color: Colors.grey[300]!)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(slNo.toString(), style: TextStyle(fontSize: 14)),
          ),
          SizedBox(
            width: 160,
            child: Text(
              DateFormat('dd/MM/yyyy\nhh:mm a').format(damage.addedDate),
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 100,
            child: Text(
              tabIndex == 0
                  ? (damage.routeNumber.isNotEmpty
                      ? damage.routeNumber[0]
                      : '-')
                  : (damage.addedByName ?? 'Executive'),
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 200,
            child: Text(damage.customerData.customerName,
                style: TextStyle(fontSize: 14)),
          ),
          SizedBox(
            width: 200,
            child: Text(
              damage.customerData.customerCode.trim().isNotEmpty &&
                      damage.customerData.customerCode != '-'
                  ? damage.customerData.customerCode
                  : (damage.customerData.customerId.trim().isNotEmpty
                      ? damage.customerData.customerId
                      : '-'),
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 250,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(borderRadius: BorderRadius.circular(4)),
              child: Text(
                'Customer Damage',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.red[900],
                    fontWeight: FontWeight.w600),
              ),
            ),
          ),
          SizedBox(
            width: 400,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(
                  width: 400,
                  child: Text(
                    damage.damageItems.isNotEmpty
                        ? 'Filled 5 Gallon Bottles - ${damage.damageItems.map((e) => e['productName'] ?? '').where((n) => n.isNotEmpty).join(', ')}'
                        : 'Filled 5 Gallon Bottles',
                    style: TextStyle(fontSize: 14),
                  ),
                ),
              ],
            ),
          ),
          SizedBox(
            width: 80,
            child: Text(damage.filledFiveGallonBottle.toString(),
                style: const TextStyle(fontSize: 14)),
          ),
          DamageRowEditorWidget(
            key: ValueKey('cust_${damage.id}_$slNo'),
            docId: damage.id,
            initialAreaOfDamage: damage.areaOfDamage,
            initialMfdDate: damage.mfdDateOfBottle,
            initialCondition: damage.conditionOfBottle,
            initialWaterPercentage: damage.waterPercentage,
            damageRemark: damage.damageRemark ?? '',
          ),
        ],
      ),
    );
  }
}

class DamageRowEditorWidget extends StatefulWidget {
  final String docId;
  final String? initialAreaOfDamage;
  final String? initialMfdDate;
  final String? initialCondition;
  final String? initialWaterPercentage;
  final String damageRemark;

  const DamageRowEditorWidget({
    super.key,
    required this.docId,
    this.initialAreaOfDamage,
    this.initialMfdDate,
    this.initialCondition,
    this.initialWaterPercentage,
    this.damageRemark = '',
  });

  @override
  State<DamageRowEditorWidget> createState() => _DamageRowEditorWidgetState();
}

class _DamageRowEditorWidgetState extends State<DamageRowEditorWidget> {
  List<String> _selectedAreas = [];
  List<String> _selectedMfdDates = [];
  List<String> _selectedConditions = [];
  List<String> _selectedWaterPercentages = [];
  bool _hasAttemptedSave = false;

  bool get _isSavedInDb =>
      (widget.initialAreaOfDamage != null &&
          widget.initialAreaOfDamage!.trim().isNotEmpty) ||
      (widget.initialMfdDate != null &&
          widget.initialMfdDate!.trim().isNotEmpty) ||
      (widget.initialCondition != null &&
          widget.initialCondition!.trim().isNotEmpty) ||
      (widget.initialWaterPercentage != null &&
          widget.initialWaterPercentage!.trim().isNotEmpty);

  bool get _isModified {
    final initialAreaList = (widget.initialAreaOfDamage ?? '')
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (_selectedAreas.length != initialAreaList.length ||
        !_selectedAreas.every((item) => initialAreaList.contains(item))) {
      return true;
    }

    final initialMfdList = (widget.initialMfdDate ?? '')
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (_selectedMfdDates.length != initialMfdList.length ||
        !_selectedMfdDates.every((item) => initialMfdList.contains(item))) {
      return true;
    }

    final initialConditionList = (widget.initialCondition ?? '')
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty)
        .toList();
    if (_selectedConditions.length != initialConditionList.length ||
        !_selectedConditions
            .every((item) => initialConditionList.contains(item))) {
      return true;
    }

    final initialWaterList = (widget.initialWaterPercentage ?? '')
        .split(',')
        .map((s) => s.trim())
        .where((s) => s.isNotEmpty && s != '0%')
        .toList();
    if (_selectedWaterPercentages.length != initialWaterList.length ||
        !_selectedWaterPercentages
            .every((item) => initialWaterList.contains(item))) {
      return true;
    }

    return false;
  }

  static const List<String> _areaOptions = [
    'Neck',
    'Shoulder',
    'Body',
    'Bottom',
    'Handle',
    'Cap / Mouth',
    'Thread',
    'Other',
  ];

  static const List<String> _conditionOptions = [
    'Cracked',
    'Pinhole Leak',
    'Broken Neck',
    'Dented',
    'Heavy Scratches',
    'Contaminated / Dirty',
    'Deformed',
    'Other',
  ];

  static const List<String> _waterOptions = [
    'Empty Bottle',
    '10%',
    '20%',
    '25%',
    '30%',
    '40%',
    '50%',
    '60%',
    '70%',
    '75%',
    '80%',
    '90%',
    '100%',
    'Other',
  ];

  @override
  void initState() {
    super.initState();
    _initFromWidget();
  }

  void _initFromWidget() {
    if (widget.initialAreaOfDamage != null &&
        widget.initialAreaOfDamage!.trim().isNotEmpty) {
      _selectedAreas = widget.initialAreaOfDamage!
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
    } else {
      _selectedAreas = [];
    }

    if (widget.initialMfdDate != null &&
        widget.initialMfdDate!.trim().isNotEmpty) {
      _selectedMfdDates = widget.initialMfdDate!
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
    } else {
      _selectedMfdDates = [];
    }

    if (widget.initialCondition != null &&
        widget.initialCondition!.trim().isNotEmpty) {
      _selectedConditions = widget.initialCondition!
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty)
          .toList();
    } else {
      _selectedConditions = [];
    }

    if (widget.initialWaterPercentage != null &&
        widget.initialWaterPercentage!.trim().isNotEmpty) {
      _selectedWaterPercentages = widget.initialWaterPercentage!
          .split(',')
          .map((s) => s.trim())
          .where((s) => s.isNotEmpty && s != '0%')
          .toList();
    } else {
      _selectedWaterPercentages = [];
    }
  }

  @override
  void didUpdateWidget(covariant DamageRowEditorWidget oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.docId != widget.docId ||
        oldWidget.initialAreaOfDamage != widget.initialAreaOfDamage ||
        oldWidget.initialMfdDate != widget.initialMfdDate ||
        oldWidget.initialCondition != widget.initialCondition ||
        oldWidget.initialWaterPercentage != widget.initialWaterPercentage) {
      _initFromWidget();
    }
  }

  Future<void> _showMultiSelectDialog({
    required BuildContext context,
    required String title,
    required List<String> baseOptions,
    required List<String> currentSelected,
    required ValueChanged<List<String>> onConfirmed,
  }) async {
    final selected = List<String>.from(currentSelected);
    final customOptions = selected
        .where((item) => !baseOptions.contains(item) && item != 'Other')
        .toList();
    final allOptions = [
      ...baseOptions.where((opt) => opt != 'Other'),
      ...customOptions,
      'Other',
    ];

    await showDialog(
      context: context,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              title: Text(
                title,
                style:
                    const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
              content: SizedBox(
                width: 320,
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: allOptions.map((option) {
                      if (option == 'Other') {
                        return ListTile(
                          dense: true,
                          leading: const Icon(Icons.add_circle_outline,
                              color: Color(0xFF3F9DBF), size: 20),
                          title: const Text('Other (Add Custom)',
                              style: TextStyle(
                                  fontSize: 13,
                                  color: Color(0xFF3F9DBF),
                                  fontWeight: FontWeight.w600)),
                          onTap: () async {
                            final controller = TextEditingController();
                            final customVal = await showDialog<String>(
                              context: context,
                              builder: (c) => AlertDialog(
                                backgroundColor: Colors.white,
                                title: Text('Add Custom $title',
                                    style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold)),
                                content: TextField(
                                  controller: controller,
                                  autofocus: true,
                                  decoration: InputDecoration(
                                    hintText: 'Enter custom option',
                                    border: OutlineInputBorder(
                                        borderRadius: BorderRadius.circular(8)),
                                    contentPadding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 8),
                                  ),
                                ),
                                actions: [
                                  TextButton(
                                      onPressed: () => Navigator.pop(c),
                                      child: const Text('Cancel')),
                                  ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF3F9DBF),
                                        foregroundColor: Colors.white),
                                    onPressed: () {
                                      if (controller.text.trim().isNotEmpty) {
                                        Navigator.pop(
                                            c, controller.text.trim());
                                      }
                                    },
                                    child: const Text('Add'),
                                  ),
                                ],
                              ),
                            );

                            if (customVal != null &&
                                customVal.trim().isNotEmpty) {
                              setDialogState(() {
                                if (!allOptions.contains(customVal.trim())) {
                                  allOptions.insert(
                                      allOptions.length - 1, customVal.trim());
                                }
                                if (!selected.contains(customVal.trim())) {
                                  selected.add(customVal.trim());
                                }
                              });
                            }
                          },
                        );
                      }

                      final isChecked = selected.contains(option);
                      return CheckboxListTile(
                        dense: true,
                        controlAffinity: ListTileControlAffinity.leading,
                        activeColor: const Color(0xFF3F9DBF),
                        title: Text(option,
                            style: const TextStyle(
                                fontSize: 13, color: Colors.black87)),
                        value: isChecked,
                        onChanged: (bool? val) {
                          setDialogState(() {
                            if (val == true) {
                              selected.add(option);
                            } else {
                              selected.remove(option);
                            }
                          });
                        },
                      );
                    }).toList(),
                  ),
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(ctx),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3F9DBF),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.pop(ctx);
                    onConfirmed(selected);
                  },
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Widget _buildMultiSelectBox({
    required String hint,
    required List<String> selectedItems,
    required VoidCallback onTap,
    required bool showError,
  }) {
    final isPlaceholder = selectedItems.isEmpty;
    final text = isPlaceholder ? hint : selectedItems.join(', ');

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: showError ? Colors.red : Colors.grey[300]!,
            width: showError ? 1.5 : 1.0,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 12,
                  color: isPlaceholder ? Colors.grey[500] : Colors.black87,
                  fontWeight:
                      isPlaceholder ? FontWeight.normal : FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const Icon(Icons.arrow_drop_down, size: 20, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildMultiDateBox({
    required String hint,
    required List<String> selectedDates,
    required VoidCallback onTap,
    required bool showError,
  }) {
    final isPlaceholder = selectedDates.isEmpty;
    final text = isPlaceholder ? hint : selectedDates.join(', ');

    return InkWell(
      borderRadius: BorderRadius.circular(8),
      onTap: onTap,
      child: Container(
        height: 38,
        padding: const EdgeInsets.symmetric(horizontal: 8),
        decoration: BoxDecoration(
          color: Colors.white,
          border: Border.all(
            color: showError ? Colors.red : Colors.grey[300]!,
            width: showError ? 1.5 : 1.0,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                text,
                style: TextStyle(
                  fontSize: 12,
                  color: isPlaceholder ? Colors.grey[500] : Colors.black87,
                  fontWeight:
                      isPlaceholder ? FontWeight.normal : FontWeight.w500,
                ),
                overflow: TextOverflow.ellipsis,
              ),
            ),
            const SizedBox(width: 4),
            Icon(Icons.calendar_today_outlined,
                size: 15, color: Colors.grey[600]),
          ],
        ),
      ),
    );
  }

  Future<void> _showMultiDatePickerDialog(BuildContext context) async {
    final List<DateTime> initialDates = [];
    for (final dateStr in _selectedMfdDates) {
      DateTime? parsed;
      try {
        parsed = DateFormat('dd/MM/yyyy').parseStrict(dateStr.trim());
      } catch (_) {
        try {
          parsed = DateFormat('yyyy-MM-dd').parseStrict(dateStr.trim());
        } catch (_) {
          parsed = DateTime.tryParse(dateStr.trim());
        }
      }
      if (parsed != null) {
        initialDates.add(parsed);
      }
    }

    List<DateTime> tempSelectedDates = List<DateTime>.from(initialDates);

    await showDialog(
      context: context,
      builder: (dialogContext) {
        return StatefulBuilder(
          builder: (context, setDialogState) {
            return AlertDialog(
              backgroundColor: Colors.white,
              surfaceTintColor: Colors.transparent,
              title: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Text(
                    'Select MFD Dates',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
                  ),
                  if (tempSelectedDates.isNotEmpty)
                    TextButton(
                      onPressed: () {
                        setDialogState(() {
                          tempSelectedDates = [];
                        });
                      },
                      child: const Text(
                        'Clear',
                        style: TextStyle(color: Colors.red, fontSize: 13),
                      ),
                    ),
                ],
              ),
              content: Container(
                color: Colors.white,
                width: 320,
                height: 350,
                child: SfDateRangePicker(
                  backgroundColor: Colors.white,
                  selectionMode: DateRangePickerSelectionMode.multiple,
                  initialSelectedDates: tempSelectedDates,
                  minDate: DateTime(2010),
                  maxDate: DateTime.now(),
                  headerStyle: const DateRangePickerHeaderStyle(
                    backgroundColor: Colors.white,
                    textStyle: TextStyle(
                      color: Colors.black87,
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  monthViewSettings: const DateRangePickerMonthViewSettings(
                    firstDayOfWeek: 1,
                    viewHeaderStyle: DateRangePickerViewHeaderStyle(
                      backgroundColor: Colors.white,
                      textStyle: TextStyle(
                        color: Colors.black54,
                        fontSize: 11,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                  monthCellStyle: const DateRangePickerMonthCellStyle(
                    textStyle: TextStyle(
                      color: Colors.black87,
                      fontSize: 13,
                    ),
                  ),
                  selectionColor: const Color(0xFF3F9DBF),
                  selectionTextStyle: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                  onSelectionChanged:
                      (DateRangePickerSelectionChangedArgs args) {
                    setDialogState(() {
                      if (args.value is List<DateTime>) {
                        tempSelectedDates =
                            List<DateTime>.from(args.value);
                      }
                    });
                  },
                ),
              ),
              actions: [
                TextButton(
                  onPressed: () => Navigator.pop(dialogContext),
                  child: const Text('Cancel'),
                ),
                ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF3F9DBF),
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    tempSelectedDates.sort();
                    setState(() {
                      _selectedMfdDates = tempSelectedDates
                          .map((d) => DateFormat('dd/MM/yyyy').format(d))
                          .toList();
                      _hasAttemptedSave = false;
                    });
                    Navigator.pop(dialogContext);
                  },
                  child: const Text('Done'),
                ),
              ],
            );
          },
        );
      },
    );
  }

  Future<void> _handleSave(Damagecontroller provider) async {
    final hasArea = _selectedAreas.isNotEmpty;
    final hasMfd = _selectedMfdDates.isNotEmpty;
    final hasCondition = _selectedConditions.isNotEmpty;
    final hasWater = _selectedWaterPercentages.isNotEmpty;

    if (!hasArea || !hasMfd || !hasCondition || !hasWater) {
      setState(() {
        _hasAttemptedSave = true;
      });
      final List<String> missing = [];
      if (!hasArea) missing.add('Area of Damage');
      if (!hasMfd) missing.add('MFD Date');
      if (!hasCondition) missing.add('Condition of Bottle');
      if (!hasWater) missing.add('Water Percentage');

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(
              'Please fill/select all mandatory fields: ${missing.join(', ')}'),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 3),
        ),
      );
      return;
    }

    if (widget.docId.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: const Text('Error: Damage document ID is missing'),
          backgroundColor: Colors.red[700],
          behavior: SnackBarBehavior.floating,
        ),
      );
      return;
    }

    final success = await provider.updateDamageRemark(
      widget.docId,
      areaOfDamage: _selectedAreas,
      mfdDateOfBottle: _selectedMfdDates,
      conditionOfBottle: _selectedConditions,
      waterPercentage: _selectedWaterPercentages,
      remark: widget.damageRemark,
    );

    if (success && mounted) {
      setState(() {
        _hasAttemptedSave = false;
      });
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(_isSavedInDb
              ? 'Damage record updated successfully!'
              : 'Damage record saved successfully!'),
          backgroundColor: Colors.green,
          behavior: SnackBarBehavior.floating,
          duration: const Duration(seconds: 2),
        ),
      );
    }
  }



  @override
  Widget build(BuildContext context) {
    return Consumer<Damagecontroller>(
      builder: (context, provider, child) {
        final isSaving = provider.isSavingRemarkMap[widget.docId] == true;
        final areaError = _hasAttemptedSave && _selectedAreas.isEmpty;
        final mfdError =
            _hasAttemptedSave && _selectedMfdDates.isEmpty;
        final conditionError = _hasAttemptedSave && _selectedConditions.isEmpty;
        final waterError =
            _hasAttemptedSave && _selectedWaterPercentages.isEmpty;

        return Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Area of Damage (Multi-Select)
            SizedBox(
              width: 170,
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: _buildMultiSelectBox(
                  hint: 'Select Area',
                  selectedItems: _selectedAreas,
                  showError: areaError,
                  onTap: () {
                    _showMultiSelectDialog(
                      context: context,
                      title: 'Area of Damage',
                      baseOptions: _areaOptions,
                      currentSelected: _selectedAreas,
                      onConfirmed: (newSelected) {
                        setState(() {
                          _selectedAreas = newSelected;
                          _hasAttemptedSave = false;
                        });
                      },
                    );
                  },
                ),
              ),
            ),

            // MFD Date of Bottle (Multi-Date Picker)
            SizedBox(
              width: 150,
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: _buildMultiDateBox(
                  hint: 'Select MFD Date',
                  selectedDates: _selectedMfdDates,
                  showError: mfdError,
                  onTap: () => _showMultiDatePickerDialog(context),
                ),
              ),
            ),

            // Condition of Bottle (Multi-Select)
            SizedBox(
              width: 170,
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: _buildMultiSelectBox(
                  hint: 'Select Condition',
                  selectedItems: _selectedConditions,
                  showError: conditionError,
                  onTap: () {
                    _showMultiSelectDialog(
                      context: context,
                      title: 'Condition of Bottle',
                      baseOptions: _conditionOptions,
                      currentSelected: _selectedConditions,
                      onConfirmed: (newSelected) {
                        setState(() {
                          _selectedConditions = newSelected;
                          _hasAttemptedSave = false;
                        });
                      },
                    );
                  },
                ),
              ),
            ),

            // Water Percentage (Multi-Select)
            SizedBox(
              width: 140,
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: _buildMultiSelectBox(
                  hint: 'Select Water %',
                  selectedItems: _selectedWaterPercentages,
                  showError: waterError,
                  onTap: () {
                    _showMultiSelectDialog(
                      context: context,
                      title: 'Water Percentage',
                      baseOptions: _waterOptions,
                      currentSelected: _selectedWaterPercentages,
                      onConfirmed: (newSelected) {
                        setState(() {
                          _selectedWaterPercentages = newSelected;
                          _hasAttemptedSave = false;
                        });
                      },
                    );
                  },
                ),
              ),
            ),

            // Save Button (Grey if in DB with no edits; Blue 0xFF3F9DBF if not in DB or edited)
            SizedBox(
              width: 110,
              child: Padding(
                padding: const EdgeInsets.only(right: 10),
                child: SizedBox(
                  height: 38,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: (!_isSavedInDb || _isModified)
                          ? const Color(0xFF3F9DBF)
                          : Colors.grey[400],
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      elevation: 0,
                    ),
                    onPressed: isSaving ? null : () => _handleSave(provider),
                    child: isSaving
                        ? const SizedBox(
                            width: 16,
                            height: 16,
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                              color: Colors.white,
                            ),
                          )
                        : const Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(
                                Icons.save_outlined,
                                size: 16,
                              ),
                              SizedBox(width: 4),
                              Text(
                                'Save',
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                  ),
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}

class DateInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
    TextEditingValue oldValue,
    TextEditingValue newValue,
  ) {
    final bool isDeleting = oldValue.text.length > newValue.text.length;

    String newText = newValue.text;
    int selectionIndex = newValue.selection.baseOffset;

    // When backspacing over a slash, also delete the preceding digit so user doesn't get stuck
    if (isDeleting && oldValue.text.length - newValue.text.length == 1) {
      final int deletedIndex = oldValue.selection.baseOffset - 1;
      if (deletedIndex >= 0 &&
          deletedIndex < oldValue.text.length &&
          oldValue.text[deletedIndex] == '/') {
        final int charBeforeSlashIndex = deletedIndex - 1;
        if (charBeforeSlashIndex >= 0 && charBeforeSlashIndex < newText.length) {
          newText = newText.substring(0, charBeforeSlashIndex) +
              newText.substring(charBeforeSlashIndex + 1);
          selectionIndex = charBeforeSlashIndex;
        }
      }
    }

    final int safeSelection = selectionIndex.clamp(0, newText.length);
    final String textBeforeCursor = newText.substring(0, safeSelection);
    final int digitsBeforeCursor =
        textBeforeCursor.replaceAll(RegExp(r'\D'), '').length;

    String digits = newText.replaceAll(RegExp(r'\D'), '');
    if (digits.length > 8) {
      digits = digits.substring(0, 8);
    }

    final StringBuffer buffer = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i == 2 || i == 4) {
        buffer.write('/');
      }
      buffer.write(digits[i]);
    }

    final String formatted = buffer.toString();

    // Preserve cursor position relative to the formatted digits
    int newOffset = digitsBeforeCursor;
    if (digitsBeforeCursor > 4) {
      newOffset += 2;
    } else if (digitsBeforeCursor > 2) {
      newOffset += 1;
    }

    if (newOffset > formatted.length) {
      newOffset = formatted.length;
    }

    return TextEditingValue(
      text: formatted,
      selection: TextSelection.collapsed(offset: newOffset),
    );
  }
}

