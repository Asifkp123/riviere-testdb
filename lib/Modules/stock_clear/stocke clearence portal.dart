import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:excel/excel.dart' as xl;
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/stock_clear/stock_clearence_provider.dart';

import '../../Constants/myColors.dart';

class StockClearPortal extends StatelessWidget {
  const StockClearPortal({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 7, // ✅ 7 Tabs (All 6 original tabs + 1 Verify tab)
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          actions: [
            Image.asset(
              "assets/images/Logo.png",
              scale: 3,
            ),
            const SizedBox(
              width: 30,
            )
          ],
          title: Text("Clearance Portal",
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w600, color: blue3F9D)),
          backgroundColor: Colors.white,
          foregroundColor: Colors.white,
          bottom: TabBar(
            isScrollable: true,
            labelStyle: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, color: blue3F9D),
            indicatorColor: blue3F9D,
            tabs: const [
              Tab(text: "Stock Clear"),
              Tab(text: "Sale Clear"),
              Tab(text: "Customer Clear"),
              Tab(text: "Fixed OTP"),
              Tab(text: "Excel Import"),
              Tab(text: "Damage"),
              Tab(text: "Verify Import"), // ⭐ 7th Tab
            ],
          ),
        ),
        body: const TabBarView(children: [
          ClearanceForm(tabIndex: 0),
          ClearanceForm(tabIndex: 1),
          ClearanceForm(tabIndex: 2),
          ClearanceForm(tabIndex: 3),
          ClearanceForm(tabIndex: 4),
          ClearanceForm(tabIndex: 5),
          ClearanceForm(tabIndex: 6), // ⭐ 7th Tab View
        ]),
      ),
    );
  }
}

class ClearanceForm extends StatelessWidget {
  final int tabIndex;
  const ClearanceForm({super.key, required this.tabIndex});

  @override
  Widget build(BuildContext context) {
    if (tabIndex == 6) {
      return const _ExcelVerificationTabContent();
    }

    return Consumer<StockClearProvider>(builder: (ctx, prov, child) {
      return Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (tabIndex == 3) ...[
                  _buildLabel("Mobile Number"),
                  _buildTextField(
                    controller: prov.fixedOtpMobileController,
                    hint: "Enter Mobile Number",
                    onChanged: (val) => prov.setFixedOtpMobile(val),
                    isPhone: true,
                  ),
                  const SizedBox(height: 20),
                  _buildLabel("Fixed OTP"),
                  _buildTextField(
                    controller: prov.fixedOtpValueController,
                    hint: "Enter 6-digit OTP",
                    onChanged: (val) => prov.setFixedOtpValue(val),
                    isPhone: true,
                    maxLength: 6,
                  ),
                  const SizedBox(height: 40),
                  _buildSubmitFixedOtpButton(context, prov),
                ] else if (tabIndex == 2) ...[
                  _buildLabel("Region"),
                  _buildDropdown(
                    hint: "Select Region",
                    value: prov.selectedRegionId,
                    items: prov.regionsList
                        .map((e) => {
                      'id': e['id'].toString(),
                      'name': e['name'].toString()
                    })
                        .toList(),
                    onChanged: (val) => prov.setRegion(val),
                  ),
                  const SizedBox(height: 20),
                  _buildLabel("Route"),
                  _buildDropdown(
                    hint: "Select Route",
                    value: prov.selectedRouteId,
                    items: prov.routesList
                        .map((e) => {
                      'id': e['id'].toString(),
                      'name': e['name'].toString()
                    })
                        .toList(),
                    onChanged: (val) => prov.setRoute(val),
                  ),
                  const SizedBox(height: 40),
                  _buildSubmitButton(context, prov, "customers"),
                ] else if (tabIndex == 4) ...[
                  _buildLabel("Region"),
                  _buildDropdown(
                    hint: "Select Region",
                    value: prov.selectedRegionId,
                    items: prov.regionsList
                        .map((e) => {
                      'id': e['id'].toString(),
                      'name': e['name'].toString()
                    })
                        .toList(),
                    onChanged: (val) => prov.setRegion(val),
                  ),
                  const SizedBox(height: 20),
                  _buildLabel("Route"),
                  _buildDropdown(
                    hint: "Select Route",
                    value: prov.selectedRouteId,
                    items: prov.routesList
                        .map((e) => {
                      'id': e['id'].toString(),
                      'name': e['name'].toString()
                    })
                        .toList(),
                    onChanged: (val) => prov.setRoute(val),
                  ),
                  const SizedBox(height: 30),
                  InkWell(
                    onTap: () => prov.pickExcelFile(),
                    child: Container(
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                        color: Colors.grey.shade50,
                      ),
                      child: Center(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.file_upload, color: blue3F9D),
                            const SizedBox(width: 10),
                            Text(
                              prov.pickedExcelFile == null
                                  ? "Pick Excel Sheet (.xlsx)"
                                  : "Selected: ${prov.pickedExcelFile!.name}",
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 40),
                  Center(
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (prov.selectedRouteId != null && prov.pickedExcelFile != null)
                            ? blue3F9D
                            : Colors.grey.shade400,
                        minimumSize: const Size(200, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: (prov.selectedRouteId != null && prov.pickedExcelFile != null)
                          ? () => prov.executeExcelImport(context)
                          : null,
                      child: Text(
                        "Import Excel Data",
                        style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w500),
                      ),
                    ),
                  ),
                ] else if (tabIndex == 5) ...[
                  const _DamageTabContent(),
                ]

                /// ✅ STOCK & SALE CLEAR (ORIGINAL UNCHANGED)
                else ...[
                    if (tabIndex == 1) ...[
                      _buildLabel("Select Date"),
                      _buildDatePicker(context, prov),
                      const SizedBox(height: 20),
                    ],
                    _buildLabel("Region"),
                    _buildDropdown(
                      hint: "Select Region",
                      value: prov.selectedRegionId,
                      items: prov.regionsList
                          .map((e) => {
                        'id': e['id'].toString(),
                        'name': e['name'].toString()
                      })
                          .toList(),
                      onChanged: (val) => prov.setRegion(val),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      children: [
                        Expanded(
                          child: _buildDynamicDropdown(
                            "Route",
                            prov.selectedRouteId,
                            prov.routesList,
                                (v) => prov.setRoute(v),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _buildDynamicDropdown(
                            "Executive",
                            prov.selectedExecutiveId,
                            prov.executivesList,
                                (v) => prov.setExecutive(v),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 30),
                    if (prov.selectedRouteId != null ||
                        prov.selectedExecutiveId != null)
                      _buildInfoCard(prov),
                    const SizedBox(height: 40),
                    _buildSubmitButton(
                      context,
                      prov,
                      tabIndex == 0 ? "stock" : "sale",
                    ),
                  ],
              ],
            ),
          ),
          if (prov.isLoading)
            Container(
              color: Colors.black54,
              child: Center(
                child: Container(
                  width: 320,
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withAlpha(38),
                        blurRadius: 12,
                        spreadRadius: 3,
                      )
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 50,
                        width: 50,
                        child: CircularProgressIndicator(
                          strokeWidth: 3.5,
                          value: prov.clearanceProgress > 0.0 ? prov.clearanceProgress : null,
                          valueColor: const AlwaysStoppedAnimation<Color>(blue3F9D),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        prov.clearanceStatus.isNotEmpty ? prov.clearanceStatus : "Processing clearance...",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                          color: const Color(0xFF002244),
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        "${(prov.clearanceProgress * 100).toStringAsFixed(0)}%",
                        style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                          color: blue3F9D,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: prov.clearanceProgress,
                          minHeight: 6,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: const AlwaysStoppedAnimation<Color>(blue3F9D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      );
    });
  }

  Widget _buildLabel(String t) => Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(t,
          style:
          GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)));

  Widget _buildDatePicker(BuildContext context, StockClearProvider prov) {
    return InkWell(
      onTap: () async {
        DateTime? p = await showDatePicker(
            context: context,
            initialDate: prov.selectedDate,
            firstDate: DateTime(2020),
            lastDate: DateTime(2100));
        if (p != null) prov.setDate(p);
      },
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: BoxDecoration(
            border: Border.all(color: Colors.grey.shade300),
            borderRadius: BorderRadius.circular(8)),
        child:
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
          Text("${prov.selectedDate.toLocal()}".split(' ')[0],
              style: GoogleFonts.poppins()),
          const Icon(Icons.calendar_today, size: 20, color: Colors.grey)
        ]),
      ),
    );
  }

  Widget _buildDynamicDropdown(String label, String? val,
      List<Map<String, dynamic>> list, Function(String?) onCh) {
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      _buildLabel(label),
      _buildDropdown(
          hint: "Select",
          value: val,
          items: list
              .map((e) =>
          {'id': e['id'].toString(), 'name': e['name'].toString()})
              .toList(),
          onChanged: onCh),
    ]);
  }

  Widget _buildDropdown(
      {required String hint,
        required String? value,
        required List<Map<String, String>> items,
        required Function(String?) onChanged}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
          color: clFFFFFF,
          border: Border.all(color: Colors.grey.shade300),
          borderRadius: BorderRadius.circular(8)),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: value,
          isExpanded: true,
          hint: Text(hint,
              style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
          items: items
              .map((e) => DropdownMenuItem(
              value: e['id'],
              child: Text(e['name']!,
                  style: GoogleFonts.poppins(fontSize: 14))))
              .toList(),
          onChanged: onChanged,
        ),
      ),
    );
  }

  Widget _buildInfoCard(StockClearProvider prov) {
    bool isRoute = prov.selectedRouteId != null;

    String displayId =
    isRoute ? prov.selectedRouteId! : prov.selectedExecutiveId!;
    String displayName = isRoute
        ? prov.selectedRouteName ?? ""
        : prov.selectedExecutiveName ?? "";
    String title = isRoute ? "Route Details" : "Executive Details";

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
          color: const Color(0xFFE3F2FD),
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: const Color(0xFFBBDEFB))),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(title,
            style: GoogleFonts.poppins(
                fontWeight: FontWeight.bold, color: const Color(0xFF002244))),
        const Divider(),
        Text("ID: $displayId",
            style:
            GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
        Text(isRoute ? "Number: $displayName" : "Name: $displayName",
            style:
            GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
      ]),
    );
  }

  Widget _buildSubmitButton(
      BuildContext context, StockClearProvider prov, String tabName) {
    bool isSelectionMade;

    if (tabName == "customers") {
      isSelectionMade = prov.selectedRouteId != null;
    } else {
      isSelectionMade =
          prov.selectedRouteId != null || prov.selectedExecutiveId != null;
    }
    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isSelectionMade ? blue3F9D : Colors.grey.shade400,
          minimumSize: const Size(200, 50),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed:
        isSelectionMade ? () => _confirm(context, prov, tabName) : null,
        child: Text(
          "Confirm clearance",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required Function(String) onChanged,
    bool isPhone = false,
    int? maxLength,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: TextField(
        controller: controller,
        onChanged: onChanged,
        textAlign: TextAlign.left,
        textDirection: TextDirection.ltr,
        keyboardType: isPhone ? TextInputType.number : TextInputType.text,
        inputFormatters: isPhone ? [
          FilteringTextInputFormatter.digitsOnly,
        ] : null,
        maxLength: maxLength,
        decoration: InputDecoration(
          counterText: "",
          hintText: hint,
          hintStyle: GoogleFonts.poppins(
            color: Colors.grey,
            fontSize: 13,
          ),
          contentPadding:
          const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          border: InputBorder.none,
        ),
      ),
    );
  }

  Widget _buildSubmitFixedOtpButton(
      BuildContext context, StockClearProvider prov) {
    bool isReady =
        prov.fixedOtpMobile.isNotEmpty && prov.fixedOtpValue.isNotEmpty;

    return Center(
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: isReady ? blue3F9D : Colors.grey.shade400,
          minimumSize: const Size(200, 50),
          shape:
          RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        onPressed: isReady ? () => prov.submitFixedOtp(context) : null,
        child: Text(
          "Set Fixed OTP",
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }

  void _confirm(BuildContext context, StockClearProvider prov, String tabName) {
    showDialog(
        context: context,
        builder: (c) => AlertDialog(
          title: Text("Confirm Clearance",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
          content: Text(
              tabName == "customers"
                  ? "Are you sure you want to clear all customers, service agreements, buildings, and locations for this route?"
                  : "Are you sure you want to clear this $tabName record?",
              style: GoogleFonts.poppins()),
          actions: [
            TextButton(
                onPressed: () => Navigator.pop(c),
                child: Text("Cancel",
                    style: GoogleFonts.poppins(color: blue3F9D))),
            ElevatedButton(
                onPressed: () {
                  Navigator.pop(c);
                  prov.executeClearance(context, tabIndex);
                },
                child: Text("Confirm",
                    style: GoogleFonts.poppins(color: blue3F9D))),
          ],
        ));
  }
}

// --------------------------------------------------------------------------
// ⭐ 7th TAB: EXCEL IMPORT VERIFICATION (ONLY CHECKS BY CUSTOMER CODE)
// --------------------------------------------------------------------------
class _ExcelVerificationTabContent extends StatefulWidget {
  const _ExcelVerificationTabContent();

  @override
  State<_ExcelVerificationTabContent> createState() =>
      _ExcelVerificationTabContentState();
}

class _ExcelVerificationTabContentState
    extends State<_ExcelVerificationTabContent> {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final TextEditingController _searchController = TextEditingController();

  bool _isAnalyzing = false;
  double _progress = 0.0;
  String _statusMsg = '';
  String? _fileName;

  List<_VerifiedCustomerItem> _allParsedRows = [];
  List<_VerifiedCustomerItem> _displayedRows = [];
  String _filterStatus = 'ALL'; // 'ALL', 'MISSING', 'SYNCED'

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_filterRows);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _pickAndReconcile(StockClearProvider prov) async {
    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['xlsx', 'xls'],
        withData: true,
      );

      if (result == null || result.files.isEmpty) return;

      final fileBytes = result.files.first.bytes;
      if (fileBytes == null) {
        _showToast('Failed to read Excel file bytes', isError: true);
        return;
      }

      setState(() {
        _isAnalyzing = true;
        _fileName = result.files.first.name;
        _progress = 0.1;
        _statusMsg = 'Parsing Excel sheet...';
        _allParsedRows.clear();
      });

      // 1. Parse Excel
      final parsed = await _parseExcel(fileBytes, prov.selectedRouteName ?? '');

      if (parsed.isEmpty) {
        setState(() => _isAnalyzing = false);
        _showToast('No customer data rows found in Excel', isError: true);
        return;
      }

      // 2. Query Firestore & Cross-check ONLY by CUSTOMER_CODE
      await _crossMatchOnlyByCustomerCode(parsed, prov.selectedRouteName ?? '');

      setState(() {
        _allParsedRows = parsed;
        _isAnalyzing = false;
        _filterRows();
      });

      _showToast('Verification completed! Total ${parsed.length} rows checked.');
    } catch (e) {
      setState(() => _isAnalyzing = false);
      _showToast('Error during verification: $e', isError: true);
    }
  }

  Future<List<_VerifiedCustomerItem>> _parseExcel(Uint8List bytes, String defaultRoute) async {
    final excel = xl.Excel.decodeBytes(bytes);
    final List<_VerifiedCustomerItem> items = [];

    if (excel.tables.isEmpty) return items;
    final sheetName = excel.tables.keys.first;
    final table = excel.tables[sheetName];
    if (table == null || table.rows.isEmpty) return items;

    final headerRow = table.rows[0];
    final Map<String, int> colMap = {};
    for (int c = 0; c < headerRow.length; c++) {
      final key = headerRow[c]?.value?.toString().trim().toUpperCase() ?? '';
      if (key.isNotEmpty) colMap[key] = c;
    }

    String readVal(List<xl.Data?> r, List<String> aliases) {
      for (final a in aliases) {
        final norm = a.trim().toUpperCase();
        if (colMap.containsKey(norm)) {
          final idx = colMap[norm]!;
          if (idx < r.length && r[idx]?.value != null) {
            return r[idx]!.value.toString().trim();
          }
        }
      }
      return '';
    }

    for (int i = 1; i < table.rows.length; i++) {
      final r = table.rows[i];
      if (r.isEmpty) continue;

      final code = readVal(r, ['CODE', 'Code', 'CUSTOMER CODE', 'CUST CODE', 'CUST_CODE']);
      final name = readVal(r, ['CUST.NAME', 'CUST. NAME', 'CUSTNAME', 'CUSTOMER NAME', 'Customer Name']);

      final phones = <String>[];
      for (int m = 1; m <= 4; m++) {
        final p = readVal(r, ['MOBILE $m', 'Mobile $m', 'MOBILE$m']).replaceAll(RegExp(r'[\s-]'), '');
        if (p.isNotEmpty) phones.add(p);
      }
      if (phones.isEmpty) {
        final fb = readVal(r, ['MOBILE #', 'MOBILE#', 'MOBILE', 'PHONE', 'Mobile']).replaceAll(RegExp(r'[\s-]'), '');
        if (fb.isNotEmpty) phones.add(fb);
      }

      final building = readVal(r, ['BUILDING', 'Building', 'BLDG NAME', 'Bldg Name']);
      final bldNo = readVal(r, ['BLD.NO', 'BLD NO', 'BLDG NO', 'Bldg No']);
      final room = readVal(r, ['ROOM#', 'ROOM #', 'ROOM', 'Room']);
      final floor = readVal(r, ['FLR', 'FLOOR', 'Floor']);
      final location = readVal(r, ['LOCAT.', 'LOCAT', 'LOCATION', 'Location']);
      final route = readVal(r, ['ROUTE', 'Route']);
      final price = double.tryParse(readVal(r, ['CUST _ PRICE', 'CUST_PRICE', 'CUST PRICE', 'PRICE', 'Rate'])) ?? 6.5;
      final deposit = int.tryParse(readVal(r, ['BD', 'DEPOSIT'])) ?? 0;
      final facility = int.tryParse(readVal(r, ['BN', 'FACILITY'])) ?? 0;
      final cat = readVal(r, ['CUST- CATEGORY', 'CUST CATEGORY', 'CUSTOMER CATEGORY']);
      final day = readVal(r, ['DAY', 'Day', 'DELIVERY DAY']);

      if (name.isEmpty && code.isEmpty && phones.isEmpty && building.isEmpty) continue;

      items.add(_VerifiedCustomerItem(
        excelRow: i + 1,
        code: code,
        name: name.isNotEmpty ? name : (phones.isNotEmpty ? phones.first : 'Customer-$i'),
        phone: phones.isNotEmpty ? phones.first : '',
        allPhones: phones,
        building: building.isNotEmpty ? building : bldNo,
        buildingNo: bldNo.isNotEmpty ? bldNo : building,
        room: room,
        floor: floor,
        location: location,
        route: route.isNotEmpty ? route : defaultRoute,
        price: price,
        depositBottles: deposit,
        facilityBottles: facility,
        category: cat.isNotEmpty ? cat : 'Residence Customer',
        day: day,
      ));
    }
    return items;
  }

  /// ⭐ ONLY CHECKS WITH CUSTOMER CODE
  Future<void> _crossMatchOnlyByCustomerCode(List<_VerifiedCustomerItem> items, String routeName) async {
    setState(() {
      _progress = 0.3;
      _statusMsg = 'Fetching customers from Firestore (Route: $routeName)...';
    });

    Query query = _firestore.collection('CUSTOMERS');
    if (routeName.isNotEmpty) {
      query = query.where('ROUTE_NUMBER', isEqualTo: routeName);
    }

    final snap = await query.get();
    final docs = snap.docs;

    // Index DB by CUSTOMER_CODE only
    final Set<String> dbCustomerCodes = {};
    for (final d in docs) {
      final data = d.data() as Map<String, dynamic>;
      final cd = (data['CUSTOMER_CODE'] ?? '').toString().trim();
      if (cd.isNotEmpty) {
        dbCustomerCodes.add(cd.toUpperCase());
      }
    }

    setState(() {
      _progress = 0.6;
      _statusMsg = 'Verifying Customer Codes with database...';
    });

    for (final item in items) {
      final codeUpper = item.code.trim().toUpperCase();

      if (codeUpper.isEmpty) {
        item.status = 'MISSING';
        item.note = 'Customer Code is empty in Excel';
      } else if (dbCustomerCodes.contains(codeUpper)) {
        item.status = 'SYNCED';
        item.note = 'Found in DB with Code: ${item.code}';
      } else {
        item.status = 'MISSING';
        item.note = 'Code "${item.code}" not found in DB';
      }
    }
  }

  Future<void> _importMissingRecords(StockClearProvider prov) async {
    final missing = _allParsedRows.where((r) => r.status == 'MISSING').toList();
    if (missing.isEmpty) {
      _showToast('No missing records to add');
      return;
    }

    final confirm = await showDialog<bool>(
      context: context,
      builder: (c) => AlertDialog(
        title: Text("Import Missing Customers", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        content: Text("Do you want to add ${missing.length} missing customer records directly to Firestore?",
            style: GoogleFonts.poppins()),
        actions: [
          TextButton(onPressed: () => Navigator.pop(c, false), child: Text("Cancel", style: GoogleFonts.poppins(color: Colors.grey))),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: blue3F9D),
            onPressed: () => Navigator.pop(c, true),
            child: Text("Import Now", style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );

    if (confirm != true) return;

    setState(() {
      _isAnalyzing = true;
      _statusMsg = 'Importing ${missing.length} records into Firestore...';
      _progress = 0.0;
    });

    WriteBatch batch = _firestore.batch();
    int batchCount = 0;
    int imported = 0;

    for (int i = 0; i < missing.length; i++) {
      final row = missing[i];
      final custId = 'CT${DateTime.now().millisecondsSinceEpoch}_$i';
      final agreeId = 'Nw$custId';

      final custRef = _firestore.collection('CUSTOMERS').doc(custId);
      final agreeRef = _firestore.collection('SERVICE_AGREEMENTS').doc(agreeId);

      batch.set(custRef, {
        'CUSTOMER_ID': custId,
        'CUSTOMER_CODE': row.code,
        'CUSTOMER_NAME': row.name,
        'CUSTOMER_NAME_LOWERCASE': row.name.toLowerCase(),
        'CUSTOMER_PHONE': row.phone,
        'CUSTOMER_PHONE_NUMBERS': row.allPhones,
        'BUILDING_NAME': row.building,
        'BUILDING_NUMBER': row.buildingNo,
        'ROOM_NUMBER': row.room,
        'FLOOR': row.floor,
        'LOCATION': row.location,
        'ROUTE_NUMBER': prov.selectedRouteName ?? row.route,
        'ROUTE_ID': prov.selectedRouteId ?? '',
        'REGION_ID': prov.selectedRegionId ?? '',
        'CUSTOMER_PRICE': row.price,
        'CUSTOMER_CATEGORY': row.category,
        'DELIVERY_DAY': row.day.isNotEmpty ? [row.day] : ['Friday'],
        'FIVE_GALLON_BOTTLE': {
          'DEPOSIT': row.depositBottles,
          'FACILITY': row.facilityBottles,
          'TOTAL_PRICE': (row.depositBottles * 20.0) + (row.facilityBottles * row.price),
          'TOTAL_COUNT': row.depositBottles + row.facilityBottles,
        },
        'ADDED_DATE': FieldValue.serverTimestamp(),
        'CUSTOMER_STATUS': 'ACTIVE',
      });

      batch.set(agreeRef, {
        'BILL_ID': '${prov.selectedRouteName ?? row.route}_$custId',
        'CUSTOMER_ID': custId,
        'CUSTOMER_NAME': row.name,
        'ADDED_DATE': FieldValue.serverTimestamp(),
      });

      batchCount += 2;
      imported++;

      if (batchCount >= 400) {
        await batch.commit();
        batch = _firestore.batch();
        batchCount = 0;
      }
    }

    if (batchCount > 0) {
      await batch.commit();
    }

    await _crossMatchOnlyByCustomerCode(_allParsedRows, prov.selectedRouteName ?? '');

    setState(() {
      _isAnalyzing = false;
      _filterRows();
    });

    _showToast('Successfully imported $imported customers! ✅');
  }

  void _filterRows() {
    final q = _searchController.text.toLowerCase().trim();
    setState(() {
      _displayedRows = _allParsedRows.where((r) {
        final matchesStatus = switch (_filterStatus) {
          'MISSING' => r.status == 'MISSING',
          'SYNCED' => r.status == 'SYNCED',
          _ => true,
        };
        final matchesQuery = q.isEmpty ||
            r.code.toLowerCase().contains(q) ||
            r.name.toLowerCase().contains(q) ||
            r.phone.contains(q) ||
            r.building.toLowerCase().contains(q);

        return matchesStatus && matchesQuery;
      }).toList();
    });
  }

  void _showToast(String msg, {bool isError = false}) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg, style: GoogleFonts.poppins()),
        backgroundColor: isError ? Colors.red.shade700 : Colors.green.shade700,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Consumer<StockClearProvider>(builder: (ctx, prov, child) {
      final total = _allParsedRows.length;
      final missingCount = _allParsedRows.where((r) => r.status == 'MISSING').length;
      final syncedCount = _allParsedRows.where((r) => r.status == 'SYNCED').length;

      return SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Region & Route Selection
            Text("Region", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: prov.selectedRegionId,
                  isExpanded: true,
                  hint: Text("Select Region", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                  items: prov.regionsList
                      .map((e) => DropdownMenuItem(
                    value: e['id'].toString(),
                    child: Text(e['name'].toString(), style: GoogleFonts.poppins(fontSize: 14)),
                  ))
                      .toList(),
                  onChanged: (val) => prov.setRegion(val),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Text("Route", style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: prov.selectedRouteId,
                  isExpanded: true,
                  hint: Text("Select Route", style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                  items: prov.routesList
                      .map((e) => DropdownMenuItem(
                    value: e['id'].toString(),
                    child: Text(e['name'].toString(), style: GoogleFonts.poppins(fontSize: 14)),
                  ))
                      .toList(),
                  onChanged: (val) => prov.setRoute(val),
                ),
              ),
            ),
            const SizedBox(height: 24),

            // Excel Upload Button
            InkWell(
              onTap: _isAnalyzing ? null : () => _pickAndReconcile(prov),
              child: Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(10),
                  color: const Color(0xFFF8FAFC),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.qr_code_scanner, color: blue3F9D, size: 28),
                    const SizedBox(width: 12),
                    Text(
                      _fileName == null ? "Select Excel Sheet to Check Customer Codes" : "Re-check: $_fileName",
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: const Color(0xFF002244)),
                    ),
                  ],
                ),
              ),
            ),

            if (_isAnalyzing) ...[
              const SizedBox(height: 16),
              LinearProgressIndicator(value: _progress > 0 ? _progress : null, color: blue3F9D),
              const SizedBox(height: 8),
              Text(_statusMsg, style: GoogleFonts.poppins(fontSize: 13, color: Colors.blueGrey)),
            ],

            if (_allParsedRows.isNotEmpty) ...[
              const SizedBox(height: 24),
              // KPI Stat Summary Cards (Total, Missing, Synced)
              Row(
                children: [
                  _buildStatTile('Total Excel Rows', total.toString(), Colors.blueGrey, 'ALL'),
                  const SizedBox(width: 12),
                  _buildStatTile('Not in DB ❌', missingCount.toString(), Colors.red.shade700, 'MISSING'),
                  const SizedBox(width: 12),
                  _buildStatTile('Added in DB ✅', syncedCount.toString(), Colors.green.shade700, 'SYNCED'),
                ],
              ),
              const SizedBox(height: 20),

              // Search & Import Actions
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _searchController,
                      decoration: InputDecoration(
                        hintText: "Search Customer Code, Name, Phone...",
                        hintStyle: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                        prefixIcon: const Icon(Icons.search, size: 20),
                        contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                    ),
                  ),
                  if (missingCount > 0) ...[
                    const SizedBox(width: 12),
                    ElevatedButton.icon(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFE11D48),
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                      ),
                      onPressed: _isAnalyzing ? null : () => _importMissingRecords(prov),
                      icon: const Icon(Icons.cloud_upload_outlined, size: 18),
                      label: Text("Import Missing ($missingCount)", style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
                    ),
                  ],
                ],
              ),
              const SizedBox(height: 16),

              Text("Results (${_displayedRows.length})", style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
              const SizedBox(height: 10),

              if (_displayedRows.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: Text("No records match filter", style: GoogleFonts.poppins(color: Colors.grey))),
                )
              else
                ..._displayedRows.map((item) => _buildRowItemCard(item)),
            ],
          ],
        ),
      );
    });
  }

  Widget _buildStatTile(String label, String value, Color color, String filterKey) {
    final isSelected = _filterStatus == filterKey;
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            _filterStatus = filterKey;
            _filterRows();
          });
        },
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.08),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: isSelected ? color : Colors.transparent, width: 2),
          ),
          child: Column(
            children: [
              Text(value, style: GoogleFonts.poppins(fontSize: 20, fontWeight: FontWeight.bold, color: color)),
              const SizedBox(height: 2),
              Text(label, textAlign: TextAlign.center, style: GoogleFonts.poppins(fontSize: 12, color: color, fontWeight: FontWeight.w500)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildRowItemCard(_VerifiedCustomerItem item) {
    final bool isSynced = item.status == 'SYNCED';
    final Color badgeColor = isSynced ? Colors.green.shade700 : Colors.red.shade700;
    final String badgeText = isSynced ? 'SYNCED IN DB ✅' : 'NOT IN DB ❌';

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: badgeColor.withOpacity(0.35)),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text("Row #${item.excelRow}", style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 3,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text("Code: ", style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey.shade700)),
                    Text(item.code.isEmpty ? 'MISSING CODE' : item.code,
                        style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 14, color: item.code.isEmpty ? Colors.red : blue3F9D)),
                  ],
                ),
                const SizedBox(height: 2),
                Text(item.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w500, fontSize: 13)),
                Text("Phone: ${item.phone}", style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
          ),
          Expanded(
            flex: 2,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text("🏢 ${item.building} (Rm: ${item.room})", style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
                Text("📍 ${item.location}", style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade600)),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: badgeColor.withOpacity(0.12),
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(badgeText, style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: badgeColor)),
          ),
        ],
      ),
    );
  }
}

class _VerifiedCustomerItem {
  final int excelRow;
  final String code;
  final String name;
  final String phone;
  final List<String> allPhones;
  final String building;
  final String buildingNo;
  final String room;
  final String floor;
  final String location;
  final String route;
  final double price;
  final int depositBottles;
  final int facilityBottles;
  final String category;
  final String day;

  String status; // 'MISSING' or 'SYNCED'
  String note;

  _VerifiedCustomerItem({
    required this.excelRow,
    required this.code,
    required this.name,
    required this.phone,
    required this.allPhones,
    required this.building,
    required this.buildingNo,
    required this.room,
    required this.floor,
    required this.location,
    required this.route,
    required this.price,
    required this.depositBottles,
    required this.facilityBottles,
    required this.category,
    required this.day,
    this.status = 'MISSING',
    this.note = '',
  });
}

// --------------------------------------------------------------------------
// Existing Damage Tab Widget (ORIGINAL UNCHANGED)
// --------------------------------------------------------------------------
class _DamageTabContent extends StatefulWidget {
  const _DamageTabContent();

  @override
  State<_DamageTabContent> createState() => _DamageTabContentState();
}

class _DamageTabContentState extends State<_DamageTabContent> {
  bool _fetchedOnce = false;

  @override
  Widget build(BuildContext context) {
    return Consumer<StockClearProvider>(builder: (ctx, prov, child) {
      if (!_fetchedOnce) {
        _fetchedOnce = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          prov.fetchDamageRecords();
        });
      }

      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text("Filter Date",
              style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          InkWell(
            onTap: () async {
              DateTime? p = await showDatePicker(
                context: context,
                initialDate: prov.damageDate,
                firstDate: DateTime(2020),
                lastDate: DateTime(2100),
              );
              if (p != null) prov.setDamageDate(p);
            },
            child: Container(
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade300),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("${prov.damageDate.toLocal()}".split(' ')[0],
                      style: GoogleFonts.poppins()),
                  const Icon(Icons.calendar_today, size: 20, color: Colors.grey),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          Text("Region",
              style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
          const SizedBox(height: 8),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(8),
            ),
            child: DropdownButtonHideUnderline(
              child: DropdownButton<String>(
                value: prov.damageRegionId,
                isExpanded: true,
                hint: Text("Select Region",
                    style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                items: prov.regionsList
                    .map((e) => DropdownMenuItem(
                  value: e['id'].toString(),
                  child: Text(e['name'].toString(),
                      style: GoogleFonts.poppins(fontSize: 14)),
                ))
                    .toList(),
                onChanged: (val) => prov.setDamageRegion(val),
              ),
            ),
          ),
          const SizedBox(height: 20),

          Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Route",
                        style: GoogleFonts.poppins(
                            fontSize: 14, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: prov.damageRouteId,
                          isExpanded: true,
                          hint: Text("Select",
                              style:
                              GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                          items: prov.damageRoutesList
                              .map((e) => DropdownMenuItem(
                            value: e['id'].toString(),
                            child: Text(e['name'].toString(),
                                style: GoogleFonts.poppins(fontSize: 14)),
                          ))
                              .toList(),
                          onChanged: (val) => prov.setDamageRoute(val),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text("Executive",
                        style: GoogleFonts.poppins(
                            fontSize: 14, fontWeight: FontWeight.w500)),
                    const SizedBox(height: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: prov.damageExecutiveId,
                          isExpanded: true,
                          hint: Text("Select",
                              style:
                              GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
                          items: prov.damageExecutivesList
                              .map((e) => DropdownMenuItem(
                            value: e['id'].toString(),
                            child: Text(e['name'].toString(),
                                style: GoogleFonts.poppins(fontSize: 14)),
                          ))
                              .toList(),
                          onChanged: (val) => prov.setDamageExecutive(val),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 30),
          const Divider(),
          const SizedBox(height: 10),

          Text("Damage List (${prov.damageRecords.length})",
              style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
          const SizedBox(height: 12),

          if (prov.damageLoading)
            const Padding(
              padding: EdgeInsets.symmetric(vertical: 40),
              child: Center(child: CircularProgressIndicator()),
            )
          else if (prov.damageRecords.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 30),
              child: Center(
                child: Text("No damage records found",
                    style: GoogleFonts.poppins(color: Colors.grey)),
              ),
            )
          else
            ...prov.damageRecords
                .map((record) => _buildDamageCard(context, prov, record)),
        ],
      );
    });
  }

  Widget _buildDamageCard(
      BuildContext context, StockClearProvider prov, Map<String, dynamic> record) {
    final filledCount = prov.getFilledBottleCount(record);
    final addedByLabel = prov.getDamageAddedByLabel(record);
    final addedByType = record['ADDED_BY_TYPE']?.toString() ?? "";

    String dateStr = "";
    final ts = record['ADDED_DATE'];
    if (ts is Timestamp) {
      final d = ts.toDate();
      dateStr =
      "${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} "
          "${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}";
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(addedByLabel,
                    style:
                    GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
                const SizedBox(height: 4),
                if (addedByType.isNotEmpty)
                  Text(addedByType,
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                const SizedBox(height: 4),
                if (dateStr.isNotEmpty)
                  Text(dateStr,
                      style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                decoration: BoxDecoration(
                  color: const Color(0xFFE3F2FD),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text("Filled: $filledCount",
                    style: GoogleFonts.poppins(
                        fontSize: 13, fontWeight: FontWeight.w600, color: blue3F9D)),
              ),
              const SizedBox(height: 8),
              InkWell(
                onTap: () => _confirmDelete(context, prov, record['docId'].toString()),
                child: const Icon(Icons.delete_outline, color: Colors.red, size: 22),
              ),
            ],
          ),
        ],
      ),
    );
  }

  void _confirmDelete(BuildContext context, StockClearProvider prov, String docId) {
    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Text("Delete Damage Record",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        content: Text("Are you sure you want to delete this damage record?",
            style: GoogleFonts.poppins()),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text("Cancel", style: GoogleFonts.poppins(color: blue3F9D)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            onPressed: () {
              Navigator.pop(c);
              prov.deleteDamageRecord(context, docId);
            },
            child: Text("Delete", style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}


// import 'package:cloud_firestore/cloud_firestore.dart';




// import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:google_fonts/google_fonts.dart';
// import 'package:provider/provider.dart';
// import 'package:riviere/Modules/stock_clear/stock_clearence_provider.dart';
//
// import '../../Constants/myColors.dart';
//
// class StockClearPortal extends StatelessWidget {
//   const StockClearPortal({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return DefaultTabController(
//       length: 6,
//       child: Scaffold(
//         backgroundColor: Colors.white,
//         appBar: AppBar(
//           actions: [
//             Image.asset(
//               "assets/images/Logo.png",
//               scale: 3,
//             ),
//             const SizedBox(
//               width: 30,
//             )
//           ],
//           title: Text("Clearance Portal",
//               style: GoogleFonts.poppins(
//                   fontWeight: FontWeight.w600, color: blue3F9D)),
//           backgroundColor: Colors.white,
//           foregroundColor: Colors.white,
//           bottom: TabBar(
//             labelStyle: GoogleFonts.poppins(
//                 fontWeight: FontWeight.w500, color: blue3F9D),
//             indicatorColor: blue3F9D,
//             tabs: const [
//               Tab(
//                 text: "Stock Clear",
//               ),
//               Tab(
//                 text: "Sale Clear",
//               ),
//               Tab(
//                 text: "Customer Clear",
//               ),
//               Tab(
//                 text: "Fixed OTP",
//               ),
//               Tab(
//                 text: "Excel Import",
//               ),
//               Tab(text: "Damage"),
//             ],
//           ),
//         ),
//         body: const TabBarView(children: [
//           ClearanceForm(tabIndex: 0),
//           ClearanceForm(tabIndex: 1),
//           ClearanceForm(tabIndex: 2),
//           ClearanceForm(tabIndex: 3),
//           ClearanceForm(tabIndex: 4),
//           ClearanceForm(tabIndex: 5),
//         ]),
//       ),
//     );
//   }
// }
//
// class ClearanceForm extends StatelessWidget {
//   final int tabIndex;
//   const ClearanceForm({super.key, required this.tabIndex});
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<StockClearProvider>(builder: (ctx, prov, child) {
//       return Stack(
//         children: [
//           SingleChildScrollView(
//             padding: const EdgeInsets.all(16.0),
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 if (tabIndex == 3) ...[
//                   _buildLabel("Mobile Number"),
//                   _buildTextField(
//                     controller: prov.fixedOtpMobileController,
//                     hint: "Enter Mobile Number",
//                     onChanged: (val) => prov.setFixedOtpMobile(val),
//                     isPhone: true,
//                   ),
//                   const SizedBox(height: 20),
//                   _buildLabel("Fixed OTP"),
//                   _buildTextField(
//                     controller: prov.fixedOtpValueController,
//                     hint: "Enter 6-digit OTP",
//                     onChanged: (val) => prov.setFixedOtpValue(val),
//                     isPhone: true,
//                     maxLength: 6,
//                   ),
//                   const SizedBox(height: 40),
//                   _buildSubmitFixedOtpButton(context, prov),
//                 ] else if (tabIndex == 2) ...[
//                   _buildLabel("Region"),
//                   _buildDropdown(
//                     hint: "Select Region",
//                     value: prov.selectedRegionId,
//                     items: prov.regionsList
//                         .map((e) => {
//                       'id': e['id'].toString(),
//                       'name': e['name'].toString()
//                     })
//                         .toList(),
//                     onChanged: (val) => prov.setRegion(val),
//                   ),
//                   const SizedBox(height: 20),
//                   _buildLabel("Route"),
//                   _buildDropdown(
//                     hint: "Select Route",
//                     value: prov.selectedRouteId,
//                     items: prov.routesList
//                         .map((e) => {
//                               'id': e['id'].toString(),
//                               'name': e['name'].toString()
//                             })
//                         .toList(),
//                     onChanged: (val) => prov.setRoute(val),
//                   ),
//                   const SizedBox(height: 40),
//                   _buildSubmitButton(context, prov, "customers"),
//                 ] else if (tabIndex == 4) ...[
//                   _buildLabel("Region"),
//                   _buildDropdown(
//                     hint: "Select Region",
//                     value: prov.selectedRegionId,
//                     items: prov.regionsList
//                         .map((e) => {
//                               'id': e['id'].toString(),
//                               'name': e['name'].toString()
//                             })
//                         .toList(),
//                     onChanged: (val) => prov.setRegion(val),
//                   ),
//                   const SizedBox(height: 20),
//                   _buildLabel("Route"),
//                   _buildDropdown(
//                     hint: "Select Route",
//                     value: prov.selectedRouteId,
//                     items: prov.routesList
//                         .map((e) => {
//                               'id': e['id'].toString(),
//                               'name': e['name'].toString()
//                             })
//                         .toList(),
//                     onChanged: (val) => prov.setRoute(val),
//                   ),
//                   const SizedBox(height: 20),
//                   // _buildLabel("Default Section"),
//                   // _buildDropdown(
//                   //   hint: "Select Section",
//                   //   value: prov.importSection,
//                   //   items: const [
//                   //     {'id': 'Section A', 'name': 'Section A'},
//                   //     {'id': 'Section B', 'name': 'Section B'},
//                   //   ],
//                   //   onChanged: (val) => prov.setImportSection(val ?? 'Section A'),
//                   // ),
//                   // const SizedBox(height: 20),
//                   // _buildLabel("Street Name (Optional)"),
//                   // _buildTextField(
//                   //   controller: prov.importStreetNameController,
//                   //   hint: "Enter Street Name",
//                   //   onChanged: (val) {},
//                   //   isPhone: false,
//                   // ),
//                   const SizedBox(height: 30),
//                   InkWell(
//                     onTap: () => prov.pickExcelFile(),
//                     child: Container(
//                       padding: const EdgeInsets.all(24),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade300),
//                         borderRadius: BorderRadius.circular(8),
//                         color: Colors.grey.shade50,
//                       ),
//                       child: Center(
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.center,
//                           children: [
//                             const Icon(Icons.file_upload, color: blue3F9D),
//                             const SizedBox(width: 10),
//                             Text(
//                               prov.pickedExcelFile == null
//                                   ? "Pick Excel Sheet (.xlsx)"
//                                   : "Selected: ${prov.pickedExcelFile!.name}",
//                               style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ),
//                   ),
//                   const SizedBox(height: 40),
//                   Center(
//                     child: ElevatedButton(
//                       style: ElevatedButton.styleFrom(
//                         backgroundColor: (prov.selectedRouteId != null && prov.pickedExcelFile != null)
//                             ? blue3F9D
//                             : Colors.grey.shade400,
//                         minimumSize: const Size(200, 50),
//                         shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//                       ),
//                       onPressed: (prov.selectedRouteId != null && prov.pickedExcelFile != null)
//                           ? () => prov.executeExcelImport(context)
//                           : null,
//                       child: Text(
//                         "Import Excel Data",
//                         style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w500),
//                       ),
//                     ),
//                   ),
//                 ]
//                 else if (tabIndex == 5) ...[
//                     const _DamageTabContent(),
//                   ]
//
//                 /// ✅ STOCK & SALE CLEAR (EXISTING UI)
//                 else ...[
//                   if (tabIndex == 1) ...[
//                     _buildLabel("Select Date"),
//                     _buildDatePicker(context, prov),
//                     const SizedBox(height: 20),
//                   ],
//                   _buildLabel("Region"),
//                   _buildDropdown(
//                     hint: "Select Region",
//                     value: prov.selectedRegionId,
//                     items: prov.regionsList
//                         .map((e) => {
//                               'id': e['id'].toString(),
//                               'name': e['name'].toString()
//                             })
//                         .toList(),
//                     onChanged: (val) => prov.setRegion(val),
//                   ),
//                   const SizedBox(height: 20),
//                   Row(
//                     children: [
//                       Expanded(
//                         child: _buildDynamicDropdown(
//                           "Route",
//                           prov.selectedRouteId,
//                           prov.routesList,
//                           (v) => prov.setRoute(v),
//                         ),
//                       ),
//                       const SizedBox(width: 12),
//                       Expanded(
//                         child: _buildDynamicDropdown(
//                           "Executive",
//                           prov.selectedExecutiveId,
//                           prov.executivesList,
//                           (v) => prov.setExecutive(v),
//                         ),
//                       ),
//                     ],
//                   ),
//                   const SizedBox(height: 30),
//                   if (prov.selectedRouteId != null ||
//                       prov.selectedExecutiveId != null)
//                     _buildInfoCard(prov),
//                   const SizedBox(height: 40),
//                   _buildSubmitButton(
//                     context,
//                     prov,
//                     tabIndex == 0 ? "stock": "sale",
//                   ),
//                 ],
//               ],
//             ),
//           ),
//           if (prov.isLoading)
//             Container(
//               color: Colors.black54,
//               child: Center(
//                 child: Container(
//                   width: 320,
//                   padding: const EdgeInsets.all(24),
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(16),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.black.withAlpha(38),
//                         blurRadius: 12,
//                         spreadRadius: 3,
//                       )
//                     ],
//                   ),
//                   child: Column(
//                     mainAxisSize: MainAxisSize.min,
//                     children: [
//                       SizedBox(
//                         height: 50,
//                         width: 50,
//                         child: CircularProgressIndicator(
//                           strokeWidth: 3.5,
//                           value: prov.clearanceProgress > 0.0 ? prov.clearanceProgress : null,
//                           valueColor: const AlwaysStoppedAnimation<Color>(blue3F9D),
//                         ),
//                       ),
//                       const SizedBox(height: 20),
//                       Text(
//                         prov.clearanceStatus.isNotEmpty ? prov.clearanceStatus : "Processing clearance...",
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.w600,
//                           fontSize: 14,
//                           color: const Color(0xFF002244),
//                         ),
//                         textAlign: TextAlign.center,
//                       ),
//                       const SizedBox(height: 12),
//                       Text(
//                         "${(prov.clearanceProgress * 100).toStringAsFixed(0)}%",
//                         style: GoogleFonts.poppins(
//                           fontWeight: FontWeight.bold,
//                           fontSize: 22,
//                           color: blue3F9D,
//                         ),
//                       ),
//                       const SizedBox(height: 16),
//                       ClipRRect(
//                         borderRadius: BorderRadius.circular(4),
//                         child: LinearProgressIndicator(
//                           value: prov.clearanceProgress,
//                           minHeight: 6,
//                           backgroundColor: Colors.grey.shade200,
//                           valueColor: const AlwaysStoppedAnimation<Color>(blue3F9D),
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             ),
//         ],
//       );
//     });
//   }
//
//   Widget _buildLabel(String t) => Padding(
//       padding: const EdgeInsets.only(bottom: 8),
//       child: Text(t,
//           style:
//               GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)));
//
//   Widget _buildDatePicker(BuildContext context, StockClearProvider prov) {
//     return InkWell(
//       onTap: () async {
//         DateTime? p = await showDatePicker(
//             context: context,
//             initialDate: prov.selectedDate,
//             firstDate: DateTime(2020),
//             lastDate: DateTime(2100));
//         if (p != null) prov.setDate(p);
//       },
//       child: Container(
//         padding: const EdgeInsets.all(15),
//         decoration: BoxDecoration(
//             border: Border.all(color: Colors.grey.shade300),
//             borderRadius: BorderRadius.circular(8)),
//         child:
//             Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
//           Text("${prov.selectedDate.toLocal()}".split(' ')[0],
//               style: GoogleFonts.poppins()),
//           const Icon(Icons.calendar_today, size: 20, color: Colors.grey)
//         ]),
//       ),
//     );
//   }
//
//   Widget _buildDynamicDropdown(String label, String? val,
//       List<Map<String, dynamic>> list, Function(String?) onCh) {
//     return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//       _buildLabel(label),
//       _buildDropdown(
//           hint: "Select",
//           value: val,
//           items: list
//               .map((e) =>
//                   {'id': e['id'].toString(), 'name': e['name'].toString()})
//               .toList(),
//           onChanged: onCh),
//     ]);
//   }
//
//   Widget _buildDropdown(
//       {required String hint,
//       required String? value,
//       required List<Map<String, String>> items,
//       required Function(String?) onChanged}) {
//     return Container(
//       padding: const EdgeInsets.symmetric(horizontal: 12),
//       decoration: BoxDecoration(
//           color: clFFFFFF,
//           border: Border.all(color: Colors.grey.shade300),
//           borderRadius: BorderRadius.circular(8)),
//       child: DropdownButtonHideUnderline(
//         child: DropdownButton<String>(
//           value: value,
//           isExpanded: true,
//           hint: Text(hint,
//               style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
//           items: items
//               .map((e) => DropdownMenuItem(
//                   value: e['id'],
//                   child: Text(e['name']!,
//                       style: GoogleFonts.poppins(fontSize: 14))))
//               .toList(),
//           onChanged: onChanged,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildInfoCard(StockClearProvider prov) {
//     bool isRoute = prov.selectedRouteId != null;
//
//     // Determine which data to display
//     String displayId =
//         isRoute ? prov.selectedRouteId! : prov.selectedExecutiveId!;
//     String displayName = isRoute
//         ? prov.selectedRouteName ?? ""
//         : prov.selectedExecutiveName ?? "";
//     String title = isRoute ? "Route Details" : "Executive Details";
//
//     return Container(
//       padding: const EdgeInsets.all(16),
//       decoration: BoxDecoration(
//           color: const Color(0xFFE3F2FD),
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(color: const Color(0xFFBBDEFB))),
//       child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
//         Text(title,
//             style: GoogleFonts.poppins(
//                 fontWeight: FontWeight.bold, color: const Color(0xFF002244))),
//         const Divider(),
//         Text("ID: $displayId",
//             style:
//                 GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
//         Text(isRoute ? "Number: $displayName" : "Name: $displayName",
//             style:
//                 GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.w500)),
//       ]),
//     );
//   }
//
//   Widget _buildSubmitButton(
//       BuildContext context, StockClearProvider prov, String tabName) {
//     // Check if a selection has been made
//     bool isSelectionMade;
//
//     if (tabName == "customers") {
//       isSelectionMade = prov.selectedRouteId != null;
//     } else {
//       isSelectionMade =
//           prov.selectedRouteId != null || prov.selectedExecutiveId != null;
//     }
//     return Center(
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           // Use a grey color when disabled, otherwise your blue3F9D
//           backgroundColor: isSelectionMade ? blue3F9D : Colors.grey.shade400,
//           minimumSize: const Size(200, 50),
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         ),
//         // If no selection is made, onPressed is null, which disables the button
//         onPressed:
//             isSelectionMade ? () => _confirm(context, prov, tabName) : null,
//         child: Text(
//           "Confirm clearance",
//           style: GoogleFonts.poppins(
//             color: Colors.white,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//     );
//   }
//
//   Widget _buildTextField({
//     required TextEditingController controller,
//     required String hint,
//     required Function(String) onChanged,
//     bool isPhone = false,
//     int? maxLength,
//   }) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(8),
//         border: Border.all(color: Colors.grey.shade300),
//       ),
//       child: TextField(
//         controller: controller,
//         onChanged: onChanged,
//         textAlign: TextAlign.left,
//         textDirection: TextDirection.ltr,
//         keyboardType: isPhone ? TextInputType.number : TextInputType.text,
//         inputFormatters: isPhone ? [
//           FilteringTextInputFormatter.digitsOnly,
//         ] : null,
//         maxLength: maxLength,
//         decoration: InputDecoration(
//           counterText: "",
//           hintText: hint,
//           hintStyle: GoogleFonts.poppins(
//             color: Colors.grey,
//             fontSize: 13,
//           ),
//           contentPadding:
//               const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
//           border: InputBorder.none,
//         ),
//       ),
//     );
//   }
//
//   Widget _buildSubmitFixedOtpButton(
//       BuildContext context, StockClearProvider prov) {
//     bool isReady =
//         prov.fixedOtpMobile.isNotEmpty && prov.fixedOtpValue.isNotEmpty;
//
//     return Center(
//       child: ElevatedButton(
//         style: ElevatedButton.styleFrom(
//           backgroundColor: isReady ? blue3F9D : Colors.grey.shade400,
//           minimumSize: const Size(200, 50),
//           shape:
//               RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
//         ),
//         onPressed: isReady ? () => prov.submitFixedOtp(context) : null,
//         child: Text(
//           "Set Fixed OTP",
//           style: GoogleFonts.poppins(
//             color: Colors.white,
//             fontWeight: FontWeight.w500,
//           ),
//         ),
//       ),
//     );
//   }
//
//   void _confirm(BuildContext context, StockClearProvider prov, String tabName) {
//     showDialog(
//         context: context,
//         builder: (c) => AlertDialog(
//               // constraints: BoxConstraints(maxHeight: 300,maxWidth: 300),
//               title: Text("Confirm Clearance",
//                   style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
//               content: Text(
//                   tabName == "customers"
//                       ? "Are you sure you want to clear all customers, service agreements, buildings, and locations for this route?"
//                       : "Are you sure you want to clear this $tabName record?",
//                   style: GoogleFonts.poppins()),
//               actions: [
//                 TextButton(
//                     onPressed: () => Navigator.pop(c),
//                     child: Text("Cancel",
//                         style: GoogleFonts.poppins(color: blue3F9D))),
//                 ElevatedButton(
//                     onPressed: () {
//                       Navigator.pop(c);
//                       prov.executeClearance(context, tabIndex);
//                     },
//                     child: Text("Confirm",
//                         style: GoogleFonts.poppins(color: blue3F9D))),
//               ],
//             ));
//   }
// }
// /// ✅ DAMAGE TAB CONTENT (NEW WIDGET - ADDED)
// class _DamageTabContent extends StatefulWidget {
//   const _DamageTabContent();
//
//   @override
//   State<_DamageTabContent> createState() => _DamageTabContentState();
// }
//
// class _DamageTabContentState extends State<_DamageTabContent> {
//   bool _fetchedOnce = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<StockClearProvider>(builder: (ctx, prov, child) {
//       if (!_fetchedOnce) {
//         _fetchedOnce = true;
//         WidgetsBinding.instance.addPostFrameCallback((_) {
//           prov.fetchDamageRecords();
//         });
//       }
//
//       return Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Text("Filter Date",
//               style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
//           const SizedBox(height: 8),
//           InkWell(
//             onTap: () async {
//               DateTime? p = await showDatePicker(
//                 context: context,
//                 initialDate: prov.damageDate,
//                 firstDate: DateTime(2020),
//                 lastDate: DateTime(2100),
//               );
//               if (p != null) prov.setDamageDate(p);
//             },
//             child: Container(
//               padding: const EdgeInsets.all(15),
//               decoration: BoxDecoration(
//                 border: Border.all(color: Colors.grey.shade300),
//                 borderRadius: BorderRadius.circular(8),
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Text("${prov.damageDate.toLocal()}".split(' ')[0],
//                       style: GoogleFonts.poppins()),
//                   const Icon(Icons.calendar_today, size: 20, color: Colors.grey),
//                 ],
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//
//           Text("Region",
//               style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)),
//           const SizedBox(height: 8),
//           Container(
//             padding: const EdgeInsets.symmetric(horizontal: 12),
//             decoration: BoxDecoration(
//               border: Border.all(color: Colors.grey.shade300),
//               borderRadius: BorderRadius.circular(8),
//             ),
//             child: DropdownButtonHideUnderline(
//               child: DropdownButton<String>(
//                 value: prov.damageRegionId,
//                 isExpanded: true,
//                 hint: Text("Select Region",
//                     style: GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
//                 items: prov.regionsList
//                     .map((e) => DropdownMenuItem(
//                   value: e['id'].toString(),
//                   child: Text(e['name'].toString(),
//                       style: GoogleFonts.poppins(fontSize: 14)),
//                 ))
//                     .toList(),
//                 onChanged: (val) => prov.setDamageRegion(val),
//               ),
//             ),
//           ),
//           const SizedBox(height: 20),
//
//           Row(
//             children: [
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Route",
//                         style: GoogleFonts.poppins(
//                             fontSize: 14, fontWeight: FontWeight.w500)),
//                     const SizedBox(height: 8),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 12),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade300),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: DropdownButtonHideUnderline(
//                         child: DropdownButton<String>(
//                           value: prov.damageRouteId,
//                           isExpanded: true,
//                           hint: Text("Select",
//                               style:
//                               GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
//                           items: prov.damageRoutesList
//                               .map((e) => DropdownMenuItem(
//                             value: e['id'].toString(),
//                             child: Text(e['name'].toString(),
//                                 style: GoogleFonts.poppins(fontSize: 14)),
//                           ))
//                               .toList(),
//                           onChanged: (val) => prov.setDamageRoute(val),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//               const SizedBox(width: 12),
//               Expanded(
//                 child: Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Text("Executive",
//                         style: GoogleFonts.poppins(
//                             fontSize: 14, fontWeight: FontWeight.w500)),
//                     const SizedBox(height: 8),
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 12),
//                       decoration: BoxDecoration(
//                         border: Border.all(color: Colors.grey.shade300),
//                         borderRadius: BorderRadius.circular(8),
//                       ),
//                       child: DropdownButtonHideUnderline(
//                         child: DropdownButton<String>(
//                           value: prov.damageExecutiveId,
//                           isExpanded: true,
//                           hint: Text("Select",
//                               style:
//                               GoogleFonts.poppins(color: Colors.grey, fontSize: 13)),
//                           items: prov.damageExecutivesList
//                               .map((e) => DropdownMenuItem(
//                             value: e['id'].toString(),
//                             child: Text(e['name'].toString(),
//                                 style: GoogleFonts.poppins(fontSize: 14)),
//                           ))
//                               .toList(),
//                           onChanged: (val) => prov.setDamageExecutive(val),
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ],
//           ),
//
//           const SizedBox(height: 30),
//           const Divider(),
//           const SizedBox(height: 10),
//
//           Text("Damage List (${prov.damageRecords.length})",
//               style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600)),
//           const SizedBox(height: 12),
//
//           if (prov.damageLoading)
//             const Padding(
//               padding: EdgeInsets.symmetric(vertical: 40),
//               child: Center(child: CircularProgressIndicator()),
//             )
//           else if (prov.damageRecords.isEmpty)
//             Padding(
//               padding: const EdgeInsets.symmetric(vertical: 30),
//               child: Center(
//                 child: Text("No damage records found",
//                     style: GoogleFonts.poppins(color: Colors.grey)),
//               ),
//             )
//           else
//             ...prov.damageRecords
//                 .map((record) => _buildDamageCard(context, prov, record)),
//         ],
//       );
//     });
//   }
//
//   Widget _buildDamageCard(
//       BuildContext context, StockClearProvider prov, Map<String, dynamic> record) {
//     final filledCount = prov.getFilledBottleCount(record);
//     final addedByLabel = prov.getDamageAddedByLabel(record);
//     final addedByType = record['ADDED_BY_TYPE']?.toString() ?? "";
//
//     String dateStr = "";
//     final ts = record['ADDED_DATE'];
//     if (ts is Timestamp) {
//       final d = ts.toDate();
//       dateStr =
//       "${d.day.toString().padLeft(2, '0')}/${d.month.toString().padLeft(2, '0')}/${d.year} "
//           "${d.hour.toString().padLeft(2, '0')}:${d.minute.toString().padLeft(2, '0')}";
//     }
//
//     return Container(
//       margin: const EdgeInsets.only(bottom: 12),
//       padding: const EdgeInsets.all(14),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         border: Border.all(color: Colors.grey.shade300),
//         borderRadius: BorderRadius.circular(10),
//       ),
//       child: Row(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Expanded(
//             child: Column(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Text(addedByLabel,
//                     style:
//                     GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 14)),
//                 const SizedBox(height: 4),
//                 if (addedByType.isNotEmpty)
//                   Text(addedByType,
//                       style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
//                 const SizedBox(height: 4),
//                 if (dateStr.isNotEmpty)
//                   Text(dateStr,
//                       style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
//               ],
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             children: [
//               Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
//                 decoration: BoxDecoration(
//                   color: const Color(0xFFE3F2FD),
//                   borderRadius: BorderRadius.circular(8),
//                 ),
//                 child: Text("Filled: $filledCount",
//                     style: GoogleFonts.poppins(
//                         fontSize: 13, fontWeight: FontWeight.w600, color: blue3F9D)),
//               ),
//               const SizedBox(height: 8),
//               InkWell(
//                 onTap: () => _confirmDelete(context, prov, record['docId'].toString()),
//                 child: const Icon(Icons.delete_outline, color: Colors.red, size: 22),
//               ),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
//
//   void _confirmDelete(BuildContext context, StockClearProvider prov, String docId) {
//     showDialog(
//       context: context,
//       builder: (c) => AlertDialog(
//         title: Text("Delete Damage Record",
//             style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
//         content: Text("Are you sure you want to delete this damage record?",
//             style: GoogleFonts.poppins()),
//         actions: [
//           TextButton(
//             onPressed: () => Navigator.pop(c),
//             child: Text("Cancel", style: GoogleFonts.poppins(color: blue3F9D)),
//           ),
//           ElevatedButton(
//             style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
//             onPressed: () {
//               Navigator.pop(c);
//               prov.deleteDamageRecord(context, docId);
//             },
//             child: Text("Delete", style: GoogleFonts.poppins(color: Colors.white)),
//           ),
//         ],
//       ),
//     );
//   }
// }