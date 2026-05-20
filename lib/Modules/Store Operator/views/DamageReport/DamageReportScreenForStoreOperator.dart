import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Cashier(Web)/models/staff.dart';
import 'package:riviere/Modules/Store%20Operator/Provider/DbProviderForStoreOperator.dart';
import 'package:riviere/Modules/store%20manager%20(Web)/modal/damgeReportModel.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

import '../../../../Constants/myColors.dart';

class DamageReportScreenForStoreOperator extends StatefulWidget {
  const DamageReportScreenForStoreOperator({Key? key}) : super(key: key);

  @override
  State<DamageReportScreenForStoreOperator> createState() =>
      _DamageReportScreenForStoreOperatorState();
}

class _DamageReportScreenForStoreOperatorState
    extends State<DamageReportScreenForStoreOperator> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<DbProviderForStoreOperator>().initializeDamageReport();
    });
  }

  // ── Build ──────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: AppBar(
        backgroundColor: whiteFFFF,
        toolbarHeight: height / 12.7,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios, size: 15),
        ),
        title: Center(
          child: Text(
            'Damage Report',
            style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w500),
          ),
        ),
        actions: const [SizedBox(width: 48)],
      ),
      body: Consumer<DbProviderForStoreOperator>(
        builder: (context, p, _) {
          return Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildTabBar(p),
                const SizedBox(height: 15),
                _buildFilters(p,context),
                const SizedBox(height: 20),
                Expanded(child: _buildDataTable(p)),
              ],
            ),
          );
        },
      ),
    );
  }

  // ── Tab Bar ────────────────────────────────────────────────────────────
  Widget _buildTabBar(DbProviderForStoreOperator p) {
    return Row(
      children: [
        _tabButton(p, 'Route', 0),
        const SizedBox(width: 12),
        _tabButton(p, 'Sales Executive', 1),
      ],
    );
  }

  Widget _tabButton(DbProviderForStoreOperator p, String label, int index) {
    final active = p.damageSelectedTabIndex == index;
    return Expanded(
      child: InkWell(
        onTap: () => p.setDamageTab(index),
        child: Container(
          height: 45,
          decoration: BoxDecoration(
            color: active ? const Color(0xFF3F9DBF) : Colors.white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: active ? const Color(0xFF3F9DBF) : Colors.grey[300]!,
            ),
          ),
          child: Center(
            child: Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: active ? Colors.white : Colors.grey[700],
              ),
            ),
          ),
        ),
      ),
    );
  }

  // ── Filters ────────────────────────────────────────────────────────────
  Widget _buildFilters(DbProviderForStoreOperator p,BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // Row 1 – search field + refresh icon
        Row(
          children: [
            Expanded(
              child: p.damageSelectedTabIndex == 0
                  ? _buildRouteDropdown(p)
                  : _buildStaffDropdown(p),
            ),
            const SizedBox(width: 4),
            IconButton(
              onPressed: () => p.clearDamageFilters(),
              icon: const Icon(Icons.replay, color: Color(0xFF3F9DBF)),
              tooltip: 'Clear Filters',
            ),
          ],
        ),

        const SizedBox(height: 8),

        // Row 2 – category | date range
        Row(
          children: [
            Expanded(child: _buildCategoryDropdown(p,context)),
            const SizedBox(width: 12),
            Expanded(child: _buildDatePicker(p,context)),
          ],
        ),
      ],
    );
  }

  Widget _buildRouteDropdown(DbProviderForStoreOperator p) {
    final routes = p.damageRoutes;
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Autocomplete<DamageRouteSimple>(
              key: ValueKey(
                  p.damageSelectedRoute != null ? 'route_selected' : 'route_empty'),
              initialValue: p.damageSelectedRoute != null
                  ? TextEditingValue(
                      text:
                          '${p.damageSelectedRoute!.routeNo} - ${p.damageSelectedRoute!.routeDescription}')
                  : TextEditingValue.empty,
              optionsBuilder: (value) {
                final routes = p.damageRoutes;
                if (value.text.isEmpty) return routes;
                return routes.where((r) =>
                    r.routeNo
                        .toLowerCase()
                        .contains(value.text.toLowerCase()) ||
                    r.routeDescription
                        .toLowerCase()
                        .contains(value.text.toLowerCase()));
              },
              displayStringForOption: (r) =>
                  '${r.routeNo} - ${r.routeDescription}',
              onSelected: (r) => p.setDamageRoute(r),
              fieldViewBuilder: (ctx, ctrl, fn, _) => TextField(
                controller: ctrl,
                focusNode: fn,
                decoration: const InputDecoration(
                  hintText: 'Search route...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
              optionsViewBuilder: (ctx, onSelected, options) => Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 400,
                    constraints: const BoxConstraints(maxHeight: 200),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: options.length,
                      itemBuilder: (_, i) {
                        final r = options.elementAt(i);
                        return ListTile(
                          title: Text('${r.routeNo} - ${r.routeDescription}'),
                          subtitle: Text(r.regionName),
                          onTap: () => onSelected(r),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (p.damageSelectedRoute != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              onPressed: () => p.setDamageRoute(null),
            ),
        ],
      ),
    );
  }

  Widget _buildStaffDropdown(DbProviderForStoreOperator p) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey[300]!),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Row(
        children: [
          Expanded(
            child: Autocomplete<StaffModel>(
              key: ValueKey(
                  p.damageSelectedStaff?.staffId ?? 'empty_staff'),
              initialValue: p.damageSelectedStaff != null
                  ? TextEditingValue(
                      text:
                          '${p.damageSelectedStaff!.staffName} - ${p.damageSelectedStaff!.staffPhoneNumber}')
                  : TextEditingValue.empty,
              optionsBuilder: (value) {
                if (value.text.isEmpty) return p.damageStaffList;
                return p.damageStaffList.where((s) =>
                    s.staffName
                        .toLowerCase()
                        .contains(value.text.toLowerCase()) ||
                    s.staffPhoneNumber.contains(value.text));
              },
              displayStringForOption: (s) =>
                  '${s.staffName} - ${s.staffPhoneNumber}',
              onSelected: (s) => p.setDamageStaff(s),
              fieldViewBuilder: (ctx, ctrl, fn, _) => TextField(
                controller: ctrl,
                focusNode: fn,
                decoration: const InputDecoration(
                  hintText: 'Search executive...',
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12),
                ),
              ),
              optionsViewBuilder: (ctx, onSelected, options) => Align(
                alignment: Alignment.topLeft,
                child: Material(
                  elevation: 4,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 400,
                    constraints: const BoxConstraints(maxHeight: 200),
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: options.length,
                      itemBuilder: (_, i) {
                        final s = options.elementAt(i);
                        return ListTile(
                          title: Text(s.staffName),
                          subtitle: Text(
                              '${s.staffPhoneNumber} - ${s.staffRegion}'),
                          onTap: () => onSelected(s),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ),
          if (p.damageSelectedStaff != null)
            IconButton(
              icon: const Icon(Icons.close, size: 18),
              onPressed: () => p.setDamageStaff(null),
            ),
        ],
      ),
    );
  }

  Widget _buildCategoryDropdown(DbProviderForStoreOperator p,BuildContext context) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text('Category',
            style: TextStyle(fontSize: isWeb?16:10, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            border: Border.all(color: Colors.grey[300]!),
            borderRadius: BorderRadius.circular(8),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              isExpanded: true,
              value: p.damageSelectedCategory,
              items: p.damageCategoryOptions
                  .map((c) => DropdownMenuItem(value: c, child: Text(c)))
                  .toList(),
              onChanged: (v) {
                if (v != null) p.setDamageCategory(v);
              },
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDatePicker(DbProviderForStoreOperator p,BuildContext) {
    var width=MediaQuery.of(context).size.width;
    var height=MediaQuery.of(context).size.height;
    final size = MediaQuery.of(context).size;
    final isWeb = size.width > 600;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
         Text('Date Range',
            style: TextStyle(fontSize: isWeb?16:10, fontWeight: FontWeight.w600)),
        const SizedBox(height: 4),
        InkWell(
          onTap: () async {
            PickerDateRange? pickedRange;
            await showDialog(
              barrierDismissible: false,
              context: context,
              builder: (dialogCtx) => StatefulBuilder(
                builder: (ctx, setDs) => AlertDialog(
                  title: const Text('Select Date Range'),
                  content: SizedBox(
                    width: 300,
                    height: 350,
                    child: SfDateRangePicker(
                      selectionMode: DateRangePickerSelectionMode.range,
                      initialSelectedRange:
                          p.damageStartDate != null && p.damageEndDate != null
                              ? PickerDateRange(
                                  p.damageStartDate!, p.damageEndDate!)
                              : null,
                      minDate: DateTime(2020),
                      maxDate: DateTime.now(),
                      onSelectionChanged: (args) =>
                          setDs(() => pickedRange = args.value),
                    ),
                  ),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(dialogCtx),
                      child: const Text('Cancel'),
                    ),
                    ElevatedButton(
                      onPressed: (pickedRange != null &&
                              pickedRange!.startDate != null)
                          ? () {
                              Navigator.pop(dialogCtx);
                              final start = pickedRange!.startDate!;
                              final end =
                                  pickedRange!.endDate ?? pickedRange!.startDate!;
                              p.setDamageDateRange(start, end);
                            }
                          : null,
                      child: const Text('OK'),
                    ),
                  ],
                ),
              ),
            );
          },
          child: Container(
            padding: const EdgeInsets.symmetric(vertical: 15),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey[300]!),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  p.damageStartDate != null
                      ? '${DateFormat('dd/MM/yyyy').format(p.damageStartDate!)} - ${p.damageEndDate == null ? 'End date' : DateFormat('dd/MM/yyyy').format(p.damageEndDate!)}'
                      : 'Select date Range',
                  style: TextStyle(
                    fontSize: isWeb?16:10,
                    color: p.damageStartDate != null && p.damageEndDate != null
                        ? Colors.black87
                        : Colors.grey[600],
                  ),
                ),
                SizedBox(width: 5,),
                Icon(Icons.calendar_today,
                    size: 18, color: Colors.grey[600]),
              ],
            ),
          ),
        ),
      ],
    );
  }

  // ── Data Table ─────────────────────────────────────────────────────────
  Widget _buildDataTable(DbProviderForStoreOperator p) {
    if (p.isDamageLoading) {
      return const Center(
        child: CircularProgressIndicator(color: Color(0xFF3F9DBF)),
      );
    }

    if (p.vehicleDamageList.isEmpty && p.customerDamageList.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.inbox, size: 64, color: Colors.grey[400]),
            const SizedBox(height: 16),
            Text('No damage records found',
                style: TextStyle(fontSize: 16, color: Colors.grey[600])),
          ],
        ),
      );
    }

    final scrollCtrl = ScrollController();

    return Scrollbar(
      controller: scrollCtrl,
      thumbVisibility: true,
      trackVisibility: true,
      thickness: 8,
      child: SingleChildScrollView(
        controller: scrollCtrl,
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTableHeader(p),
              ...p.vehicleDamageList.asMap().entries.map(
                      (e) => _buildVehicleRow(p, e.key + 1, e.value)),
              ...p.customerDamageList.asMap().entries.map((e) =>
                  _buildCustomerRow(
                      p, p.vehicleDamageList.length + e.key + 1, e.value)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTableHeader(DbProviderForStoreOperator p) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF3F9DBF).withOpacity(0.1),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(8),
          topRight: Radius.circular(8),
        ),
      ),
      child: Row(
        children: [
          _headerCell('SL No', 60),
          _headerCell('Date & Time', 160),
          _headerCell(p.damageSelectedTabIndex == 0 ? 'Route' : 'Staff', 100),
          if (p.damageSelectedCategory != 'Vehicle Damage')
            _headerCell('Customer Name', 200),
          _headerCell('Type', 250),
          _headerCell('Damage Items', 400),
          _headerCell('Quantity', 80),
        ],
      ),
    );
  }

  Widget _headerCell(String label, double width) {
    return SizedBox(
      width: width,
      child: Text(label,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
    );
  }

  Widget _buildVehicleRow(
      DbProviderForStoreOperator p, int slNo, VehicleDamageModel d) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[300]!))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 60, child: Text(slNo.toString())),
          SizedBox(
            width: 160,
            child:
                Text(DateFormat('dd/MM/yyyy\nhh:mm a').format(d.addedDate)),
          ),
          SizedBox(
            width: 100,
            child: Text(p.damageSelectedTabIndex == 0
                ? (d.routeNumber.isNotEmpty ? d.routeNumber[0] : '-')
                : (d.addedByName ?? 'Executive')),
          ),
          if (p.damageSelectedCategory != 'Vehicle Damage')
            SizedBox(width: 200, child: Text(d.customerData.customerName)),
          SizedBox(
            width: 250,
            child: Text('Vehicle Damage',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.orange[900],
                    fontWeight: FontWeight.w600)),
          ),
          SizedBox(
            width: 400,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: d.damageItems.map((item) {
                final name =
                    item.productName.replaceAll('Filled Damage Bottle - ', '');
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text('Filled 5 Gallon Bottles - $name'),
                );
              }).toList(),
            ),
          ),
          SizedBox(
            width: 80,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: d.damageItems
                  .map((item) => Padding(
                        padding: const EdgeInsets.only(bottom: 4),
                        child: Text(item.quantity.toString()),
                      ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerRow(
      DbProviderForStoreOperator p, int slNo, CustomerDamageModel d) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: Colors.grey[300]!))),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 60, child: Text(slNo.toString())),
          SizedBox(
            width: 160,
            child:
                Text(DateFormat('dd/MM/yyyy\nhh:mm a').format(d.addedDate)),
          ),
          SizedBox(
            width: 100,
            child: Text(p.damageSelectedTabIndex == 0
                ? (d.routeNumber.isNotEmpty ? d.routeNumber[0] : '-')
                : (d.addedByName ?? 'Executive')),
          ),
          SizedBox(width: 200, child: Text(d.customerData.customerName)),
          SizedBox(
            width: 250,
            child: Text('Customer Damage',
                style: TextStyle(
                    fontSize: 12,
                    color: Colors.red[900],
                    fontWeight: FontWeight.w600)),
          ),
          const SizedBox(
              width: 400, child: Text('Filled 5 Gallon Bottles')),
          SizedBox(
            width: 80,
            child: Text(d.filledFiveGallonBottle.toString()),
          ),
        ],
      ),
    );
  }
}
