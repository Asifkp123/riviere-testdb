import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:intl/intl.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/modal/damgeReportModel.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';
import 'package:table_calendar/table_calendar.dart';

import '../../../../Constants/myColors.dart';
import '../../../../Constants/report_section_widgets.dart';
import '../../../Cashier(Web)/models/staff.dart';
import '../../../Salesman/models/ticketPendingModel.dart';
import '../../Controllers/StoreManagerNotificationController.dart';


class DamageReportScreen extends StatefulWidget {
  const DamageReportScreen({Key? key}) : super(key: key);

  @override
  State<DamageReportScreen> createState() => _DamageReportScreenState();
}

class _DamageReportScreenState extends State<DamageReportScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<StoreManagerNotificationProvider>(context, listen: false).initialize();
    });
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StoreManagerNotificationProvider>(
      builder: (context, provider, child) {
        return Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(height: 20),
              _buildCustomTabBar(provider),
              SizedBox(height: 20),

              _buildFilters(provider),
              SizedBox(height: 20),

              Expanded(
                child: _buildDataTable(provider),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildCustomTabBar(StoreManagerNotificationProvider provider) {
    return Row(
      children: [
        // Route Tab
        Expanded(
          child: InkWell(
            onTap: () {
              provider.setSelectedTab(0);
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14),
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
                    fontSize: 16,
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
        SizedBox(width: 12),
        // Executive Tab
        Expanded(
          child: InkWell(
            onTap: () {
              provider.setSelectedTab(1);
            },
            child: Container(
              padding: EdgeInsets.symmetric(vertical: 14),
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
                    fontSize: 16,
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
      ],
    );
  }

  Widget _buildFilters(StoreManagerNotificationProvider provider) {
    return Container(
      padding: EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey[300]!),
      ),
      child: Column(
        children: [
          Row(
            children: [
              // Route/Staff Dropdown
              Expanded(
                flex: 1,
                child: provider.selectedTabIndex == 0
                    ? _buildRouteDropdown(provider)
                    : _buildStaffDropdown(provider),
              ),
              SizedBox(width: 16),

              // Category Dropdown
              Expanded(
                child: _buildCategoryDropdown(provider),
              ),
              SizedBox(width: 16),
              Expanded(
                child: _buildReasonDropdown(provider),
              ),
              SizedBox(width: 16),
              // Date Picker
              Expanded(
                child: _buildDatePicker(provider),
              ),
              SizedBox(width: 16),
              Consumer<StoreManagerNotificationProvider>(
                builder: (context, provider, _) {
                  return ExcelDownloadButton(
                    height: 40,
                    borderRadius: 8,
                    isLoading: provider.isDownloadingExcel,
                    onTap: () {
                      provider.exportDamageToExcel(
                        provider.vehicleDamageList,
                        provider.customerDamageList,
                        provider.selectedTabIndex,
                        context: context,
                      );
                    },
                  );
                },
              ),
              SizedBox(width: 16),
              // Consumer<StoreManagerNotificationProvider>(
              //   builder: (context,provider,_) {
              //     return InkWell(
              //       onTap: (){
              //         provider.exportDamageToPdf(
              //           provider.vehicleDamageList,
              //           provider.customerDamageList,
              //           provider.selectedTabIndex
              //         );
              //       },
              //       child: Container(
              //         height: 40,
              //         width: 40,
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(8),
              //           color: whiteFFFF,
              //           boxShadow: [
              //             BoxShadow(
              //               color: const Color(0xFF000000).withOpacity(0.2),
              //               offset: const Offset(0, 4),
              //               blurRadius: 4,
              //               spreadRadius: -1,
              //             ),
              //           ],
              //         ),
              //         child: Image.asset(
              //           "assets/icons/pdf.png",
              //           scale: 5,
              //         ),
              //       ),
              //     );
              //   }
              // ),
              // SizedBox(width: 16),

              // Clear Button
              IconButton(
                onPressed: () {
                  provider.clearFilters();
                  // Fetch all data without any filters
                  provider.fetchDamageData();
                },
                icon: Icon(Icons.replay, color: Color(0xFF3F9DBF)),
                tooltip: 'Clear Filters',
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildRouteDropdown(StoreManagerNotificationProvider provider) {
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
                  key: ValueKey(provider.selectedRoute?.routeId ?? 'empty_route'),
                  initialValue: provider.selectedRoute != null
                      ? TextEditingValue(
                      text: '${provider.selectedRoute!.routeNo} - ${provider.selectedRoute!.routeDescription}')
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

  Widget _buildStaffDropdown(StoreManagerNotificationProvider provider) {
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
                  key: ValueKey(provider.selectedStaff?.staffId ?? 'empty_staff'),
                  initialValue: provider.selectedStaff != null
                      ? TextEditingValue(
                      text: '${provider.selectedStaff!.staffName} - ${provider.selectedStaff!.staffPhoneNumber}')
                      : TextEditingValue.empty,
                  optionsBuilder: (TextEditingValue textEditingValue) {
                    if (textEditingValue.text.isEmpty) {
                      return provider.staffList;
                    }
                    return provider.staffList.where((staff) {
                      return staff.staffName
                          .toLowerCase()
                          .contains(textEditingValue.text.toLowerCase()) ||
                          staff.staffPhoneNumber.contains(textEditingValue.text);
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

  Widget _buildCategoryDropdown(StoreManagerNotificationProvider provider) {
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
        Container(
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
      ],
    );
  }
  Widget _buildReasonDropdown(StoreManagerNotificationProvider provider) {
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
        Container(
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
                ...provider.complaintReasonProducts.map((p) =>
                    DropdownMenuItem(
                      value: p.productName,
                      child: Text(p.productName),
                    ),
                ),
              ],
              onChanged: (value) {
                provider.setSelectedReason(value);
              },
            ),
          ),
        ),
      ],
    );
  }
  Widget _buildDatePicker(StoreManagerNotificationProvider provider) {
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
        InkWell(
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
                          initialSelectedRange: provider.startDate != null && provider.endDate != null
                              ? PickerDateRange(provider.startDate!, provider.endDate!)
                              : null,
                          minDate: DateTime(2020),
                          maxDate: DateTime.now(),
                          onSelectionChanged: (DateRangePickerSelectionChangedArgs args) {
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
                          onPressed: (pickedRange != null && pickedRange!.startDate != null)
                              ? () {
                            final selectedStart = pickedRange!.startDate!;
                            final selectedEnd = pickedRange!.endDate ?? selectedStart;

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
                Text(
                  provider.startDate != null
                      ? "${DateFormat('dd/MM/yyyy').format(provider.startDate!)}-${provider.endDate==null?"End date":DateFormat('dd/MM/yyyy').format(provider.endDate!)}"
                      : 'Select date Range',
                  style: TextStyle(
                    color: provider.startDate != null&&provider.endDate!=null
                        ? Colors.black87
                        : Colors.grey[600],
                  ),
                ),
                Icon(Icons.calendar_today, size: 18, color: Colors.grey[600]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDataTable(StoreManagerNotificationProvider provider) {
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
                        width:60,
                        child: Text(
                          'SL No',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 160,
                        child: Text(
                          'Date & Time',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      // Route or Staff Column
                      SizedBox(
                        width: 100,
                        child: Text(
                          provider.selectedTabIndex == 0 ? 'Route' : 'Staff',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      provider.selectedCategory!="Vehicle Damage"?SizedBox(
                        width: 200,
                        child: Text(
                          'Customer Name' ,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ):SizedBox(width: 0,),

                      provider.selectedCategory!="Vehicle Damage"?SizedBox(
                        width: 200,
                        child: Text(
                          'Customer Code' ,
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ):SizedBox(width: 0,),
                      // Type Column
                      SizedBox(
                        width: 250,
                        child: Text(
                          'Type',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      SizedBox(
                        width: 400,
                        child: Text(
                          'Damage Items',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      // NEW: Quantity Column
                      SizedBox(
                        width: 80,
                        child: Text(
                          'Quantity',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                          ),
                        ),
                      ),
                      const SizedBox(
                        width: 160,
                        child: Text(
                          'Remark Added Date',
                          style: TextStyle(
                              fontWeight: FontWeight.bold, fontSize: 14),
                        ),
                      ),
                      const SizedBox(
                        width: 180,
                        child: Text(
                          'Remark Added By',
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
                    ],
                  ),
                ),

                // Table Body
                ...provider.vehicleDamageList.asMap().entries.map((entry) {
                  return _buildVehicleDamageRow(
                      entry.key + 1,
                      entry.value,
                      provider.selectedTabIndex,
                      provider
                  );
                }).toList(),

                ...provider.customerDamageList.asMap().entries.map((entry) {
                  int startIndex = provider.vehicleDamageList.length + entry.key + 1;
                  return _buildCustomerDamageRow(
                    startIndex,
                    entry.value,
                    provider.selectedTabIndex,
                  );
                }).toList(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildVehicleDamageRow(int slNo, VehicleDamageModel damage, int tabIndex,StoreManagerNotificationProvider provider) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              slNo.toString(),
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 160,
            child: Text(
              DateFormat('dd/MM/yyyy\nhh:mm a').format(damage.addedDate),
              style: TextStyle(fontSize: 14),
            ),
          ),
          // Route or Staff name
          SizedBox(
            width: 100,
            child: Text(
              tabIndex == 0
                  ? (damage.routeNumber.isNotEmpty ? damage.routeNumber[0] : '-')
                  : (damage.addedByName ?? 'Executive'),
              style: TextStyle(fontSize: 14),
            ),
          ),
          provider.selectedCategory!="Vehicle Damage"?SizedBox(
            width: 200,
            child: Text(
              damage.customerData.customerName,
              style: TextStyle(fontSize: 14),
            ),
          ):SizedBox(width: 0,),
          provider.selectedCategory!="Vehicle Damage"?SizedBox(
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
          ):SizedBox(width: 0,),
          // Type Column
          SizedBox(
            width: 250,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                // color: Colors.orange[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Vehicle Damage',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.orange[900],
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          SizedBox(
            width: 400,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: damage.damageItems.map((item) {
                String cleanName = item.productName.replaceAll('Filled Damage Bottle - ', '');

                return Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Text(
                    'Filled 5 Gallon Bottles - $cleanName',
                    style: TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
            ),
          ),
          // NEW: Quantity Column
          SizedBox(
            width: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: damage.damageItems.map((item) {
                return Padding(
                  padding: EdgeInsets.only(bottom: 4),
                  child: Text(
                    item.quantity.toString(),
                    style: TextStyle(fontSize: 14),
                  ),
                );
              }).toList(),
            ),
          ),
          SizedBox(
            width: 160,
            child: Text(
              damage.remarkAddedDate != null && damage.remarkAddedDate!.isNotEmpty
                  ? (DateTime.tryParse(damage.remarkAddedDate!) != null
                      ? DateFormat('dd/MM/yyyy\nhh:mm a').format(DateTime.tryParse(damage.remarkAddedDate!)!)
                      : damage.remarkAddedDate!)
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 180,
            child: Text(
              damage.remarkAddedName ?? '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 170,
            child: Text(
              damage.areaOfDamage != null && damage.areaOfDamage!.trim().isNotEmpty
                  ? damage.areaOfDamage!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 150,
            child: Text(
              damage.mfdDateOfBottle != null && damage.mfdDateOfBottle!.trim().isNotEmpty
                  ? damage.mfdDateOfBottle!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 170,
            child: Text(
              damage.conditionOfBottle != null && damage.conditionOfBottle!.trim().isNotEmpty
                  ? damage.conditionOfBottle!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 140,
            child: Text(
              damage.waterPercentage != null && damage.waterPercentage!.trim().isNotEmpty
                  ? damage.waterPercentage!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerDamageRow(int slNo, CustomerDamageModel damage, int tabIndex) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        border: Border(
          bottom: BorderSide(color: Colors.grey[300]!),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 60,
            child: Text(
              slNo.toString(),
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 160,
            child: Text(
              DateFormat('dd/MM/yyyy\nhh:mm a').format(damage.addedDate),
              style: TextStyle(fontSize: 14),
            ),
          ),
          // Route or Staff name
          SizedBox(
            width: 100,
            child: Text(
              tabIndex == 0
                  ? (damage.routeNumber.isNotEmpty ? damage.routeNumber[0] : '-')
                  : (damage.addedByName ?? 'Executive'),
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(width: 200,
            child: Text(
              damage.customerData.customerName,
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(width: 200,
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
          // Type Column
          SizedBox(
            width: 250,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
              decoration: BoxDecoration(
                // color: Colors.red[100],
                borderRadius: BorderRadius.circular(4),
              ),
              child: Text(
                'Customer Damage',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.red[900],
                  fontWeight: FontWeight.w600,
                ),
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
          // NEW: Quantity Column
          SizedBox(
            width: 80,
            child: Text(
              damage.filledFiveGallonBottle.toString(),
              style: TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 160,
            child: Text(
              damage.remarkAddedDate != null && damage.remarkAddedDate!.isNotEmpty
                  ? (DateTime.tryParse(damage.remarkAddedDate!) != null
                      ? DateFormat('dd/MM/yyyy\nhh:mm a').format(DateTime.tryParse(damage.remarkAddedDate!)!)
                      : damage.remarkAddedDate!)
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 180,
            child: Text(
              damage.remarkAddedName ?? '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 170,
            child: Text(
              damage.areaOfDamage != null && damage.areaOfDamage!.trim().isNotEmpty
                  ? damage.areaOfDamage!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 150,
            child: Text(
              damage.mfdDateOfBottle != null && damage.mfdDateOfBottle!.trim().isNotEmpty
                  ? damage.mfdDateOfBottle!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 170,
            child: Text(
              damage.conditionOfBottle != null && damage.conditionOfBottle!.trim().isNotEmpty
                  ? damage.conditionOfBottle!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
          SizedBox(
            width: 140,
            child: Text(
              damage.waterPercentage != null && damage.waterPercentage!.trim().isNotEmpty
                  ? damage.waterPercentage!
                  : '-',
              style: const TextStyle(fontSize: 14),
            ),
          ),
        ],
      ),
    );
  }
}










