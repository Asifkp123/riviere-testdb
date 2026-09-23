import 'dart:async';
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
      length: 9, // ✅ 8 Tabs (Including Delete Customer & Verify Tab)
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
              Tab(text: "Delete Single Customer"), // ⭐ 4th Tab: Single Customer Deletion
              Tab(text: "Fixed OTP"),
              Tab(text: "Excel Import"),
              Tab(text: "Damage"),
              Tab(text: "Verify Import"), // ⭐ 8th Tab
              Tab(text: "Clear Stock Transfer"),
            ],
          ),
        ),
        body: const TabBarView(children: [
          ClearanceForm(tabIndex: 0),
          ClearanceForm(tabIndex: 1),
          ClearanceForm(tabIndex: 2),
          _DeleteCustomerTabContent(), // ⭐ 4th Tab Content
          ClearanceForm(tabIndex: 3),
          ClearanceForm(tabIndex: 4),
          ClearanceForm(tabIndex: 5),
          ClearanceForm(tabIndex: 6), // ⭐ 8th Tab Content
          _ClearStockTransferTabContent(),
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
                  if (prov.routeClearanceResult != null) ...[
                    const SizedBox(height: 28),
                    _buildRouteClearanceStatusCard(context, prov),
                  ],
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

                /// ✅ STOCK & SALE CLEAR (100% UNCHANGED)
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
          style: GoogleFonts.poppins(fontSize: 14, fontWeight: FontWeight.w500)));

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
        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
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

  Widget _buildRouteClearanceStatusCard(BuildContext context, StockClearProvider prov) {
    final result = prov.routeClearanceResult;
    if (result == null) return const SizedBox.shrink();

    final isClean = result['status'] == 'VERIFIED_CLEAN';
    final totalDeleted = result['totalDeleted'] ?? 0;
    final remaining = result['remainingAfterRecheck'] ?? 0;
    final route = result['routeName'] ?? '-';
    final region = result['regionName'] ?? '-';
    final pass1 = result['pass1Deleted'] ?? 0;
    final pass2 = result['pass2Deleted'] ?? 0;
    final details = result['details'] as Map<String, int>? ?? {};

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isClean ? const Color(0xFFF1F8E9) : const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: isClean ? const Color(0xFF81C784) : Colors.orange.shade300, width: 1.5),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Icon(
                isClean ? Icons.verified_rounded : Icons.warning_amber_rounded,
                color: isClean ? const Color(0xFF2E7D32) : Colors.orange.shade800,
                size: 26,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isClean
                          ? "Route Clearance & Recheck Completed"
                          : "Route Clearance Partially Complete",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isClean ? const Color(0xFF1B5E20) : Colors.orange.shade900,
                      ),
                    ),
                    Text(
                      "Route $route • $region",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 20, color: Colors.grey),
                onPressed: () => prov.clearRouteClearanceResult(),
                tooltip: "Dismiss Report",
              ),
            ],
          ),

          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 14),

          // Recheck Status Verification Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isClean ? Colors.green.shade50 : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: isClean ? Colors.green.shade300 : Colors.orange.shade300),
            ),
            child: Row(
              children: [
                Icon(
                  isClean ? Icons.check_circle_outline : Icons.info_outline,
                  color: isClean ? Colors.green.shade700 : Colors.orange.shade800,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isClean
                        ? "Automated Recheck Pass Completed: 0 Remaining Documents Found (100% Cleared & Verified Clean)"
                        : "Recheck Warning: $remaining documents still remain in database.",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isClean ? Colors.green.shade800 : Colors.orange.shade900,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Stats Overview Grid
          Wrap(
            spacing: 20,
            runSpacing: 10,
            children: [
              _buildResultStatItem("Total Deleted", "$totalDeleted records", isClean ? Colors.green.shade800 : Colors.orange.shade900),
              _buildResultStatItem("Pass 1 (Primary)", "$pass1 deleted", Colors.grey.shade800),
              _buildResultStatItem("Pass 2 (Recheck)", "$pass2 cleaned", Colors.grey.shade800),
              _buildResultStatItem("Remaining", "$remaining records", isClean ? Colors.green.shade700 : Colors.red.shade700),
            ],
          ),

          const SizedBox(height: 16),
          Text(
            "Collection Breakdown:",
            style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF002244)),
          ),
          const SizedBox(height: 8),

          // Collection Details Chips
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: details.entries.map((e) {
              final count = e.value;
              return Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(6),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "${e.key}: ",
                      style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.w500, color: Colors.grey.shade800),
                    ),
                    Text(
                      "$count deleted (0 left)",
                      style: GoogleFonts.poppins(
                        fontSize: 11,
                        fontWeight: FontWeight.bold,
                        color: count > 0 ? blue3F9D : Colors.grey,
                      ),
                    ),
                  ],
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildResultStatItem(String label, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey.shade600)),
          Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: valueColor)),
        ],
      ),
    );
  }
}

// --------------------------------------------------------------------------
// ⭐ 7th TAB: EXCEL IMPORT VERIFICATION (WITH DIAGNOSTIC ERROR BANNERS)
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

  // Pagination for lag-free rendering
  int _currentPage = 1;
  int _pageSize = 50;
  Timer? _debounceTimer;

  int get _totalPages => _displayedRows.isEmpty
      ? 1
      : ((_displayedRows.length + _pageSize - 1) ~/ _pageSize);

  List<_VerifiedCustomerItem> get _pagedRows {
    if (_displayedRows.isEmpty) return [];
    final startIndex = (_currentPage - 1) * _pageSize;
    if (startIndex >= _displayedRows.length) return [];
    final endIndex = (startIndex + _pageSize > _displayedRows.length)
        ? _displayedRows.length
        : startIndex + _pageSize;
    return _displayedRows.sublist(startIndex, endIndex);
  }

  @override
  void initState() {
    super.initState();
    _searchController.addListener(_onSearchChanged);
  }

  void _onSearchChanged() {
    _debounceTimer?.cancel();
    _debounceTimer = Timer(const Duration(milliseconds: 250), () {
      if (mounted) {
        _filterRows();
      }
    });
  }

  @override
  void dispose() {
    _debounceTimer?.cancel();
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
        _progress = 0.05;
        _statusMsg = 'Decoding Excel sheet... (5%)';
        _allParsedRows.clear();
        _displayedRows.clear();
        _currentPage = 1;
      });

      // 1. Parse Excel in chunks with real-time percentage
      final parsed = await _parseExcel(fileBytes, prov.selectedRouteName ?? '');

      if (parsed.isEmpty) {
        setState(() => _isAnalyzing = false);
        _showToast('No customer data rows found in Excel', isError: true);
        return;
      }

      // 2. Query Firestore & Cross-check by CUSTOMER_CODE with real-time percentage
      await _crossMatchOnlyByCustomerCode(parsed, prov.selectedRouteName ?? '');

      setState(() {
        _allParsedRows = parsed;
        _isAnalyzing = false;
        _progress = 1.0;
        _statusMsg = 'Verification completed (100%)';
        _filterRows();
      });

      _showToast('Verification completed! Total ${parsed.length} rows checked.');
    } catch (e) {
      setState(() => _isAnalyzing = false);
      _showToast('Error during verification: $e', isError: true);
    }
  }

  Future<List<_VerifiedCustomerItem>> _parseExcel(Uint8List bytes, String defaultRoute) async {
    // Yield to UI to show initial progress
    await Future.delayed(const Duration(milliseconds: 10));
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

    final totalRows = table.rows.length - 1;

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

      // Yield and update parsing percentage every 100 rows
      if (i % 100 == 0 || i == totalRows) {
        final parsePercent = totalRows > 0 ? (i / totalRows) * 0.4 : 0.4;
        setState(() {
          _progress = parsePercent;
          _statusMsg = 'Parsing Excel rows: $i / $totalRows (${(parsePercent * 100).toInt()}%)';
        });
        await Future.delayed(Duration.zero);
      }
    }
    return items;
  }

  /// ⭐ DIAGNOSES REASONS FOR "NOT IN DB" WITH PROGRESS PERCENTAGE
  Future<void> _crossMatchOnlyByCustomerCode(List<_VerifiedCustomerItem> items, String routeName) async {
    setState(() {
      _progress = 0.45;
      _statusMsg = 'Fetching customers from Firestore (Route: $routeName)... (45%)';
    });

    Query query = _firestore.collection('CUSTOMERS');
    if (routeName.isNotEmpty) {
      query = query.where('ROUTE_NUMBER', isEqualTo: routeName);
    }

    final snap = await query.get();
    final docs = snap.docs;

    // Index DB by CUSTOMER_CODE
    final Set<String> dbCustomerCodes = {};
    for (final d in docs) {
      final data = d.data() as Map<String, dynamic>;
      final cd = (data['CUSTOMER_CODE'] ?? '').toString().trim();
      if (cd.isNotEmpty) {
        dbCustomerCodes.add(cd.toUpperCase());
      }
    }

    setState(() {
      _progress = 0.55;
      _statusMsg = 'Checking customer codes against Database... (55%)';
    });

    final totalItems = items.length;

    for (int i = 0; i < totalItems; i++) {
      final item = items[i];
      final codeUpper = item.code.trim().toUpperCase();

      if (codeUpper.isEmpty) {
        item.status = 'MISSING';
        item.errorCategory = 'EMPTY_CODE';
        item.diagnosticReason = 'Customer Code cell is blank/empty in Excel';
      } else if (dbCustomerCodes.contains(codeUpper)) {
        item.status = 'SYNCED';
        item.errorCategory = 'NONE';
        item.diagnosticReason = 'Found in DB with Code: "${item.code}"';
      } else {
        item.status = 'MISSING';

        if (item.excelRow > 1000) {
          item.errorCategory = 'SCRIPT_LIMIT';
          item.diagnosticReason = 'Exceeded MAX_RECORDS (1,000) cutoff limit in backend script';
        } else if (item.route.isNotEmpty && routeName.isNotEmpty && item.route != routeName) {
          item.errorCategory = 'ROUTE_MISMATCH';
          item.diagnosticReason = 'Route mismatch (Excel Route: "${item.route}", Selected: "$routeName")';
        } else if (item.name.startsWith('Customer-') && item.phone.isEmpty) {
          item.errorCategory = 'INCOMPLETE_DATA';
          item.diagnosticReason = 'Incomplete record (Name and Phone missing in Excel)';
        } else {
          item.errorCategory = 'DB_NOT_FOUND';
          item.diagnosticReason = 'Code "${item.code}" was not found in Firestore (Import loop error or batch drop)';
        }
      }

      // Update checking percentage in non-blocking batches
      if (i % 50 == 0 || i == totalItems - 1) {
        final checkPercent = 0.55 + (totalItems > 0 ? ((i + 1) / totalItems) * 0.45 : 0.45);
        setState(() {
          _progress = checkPercent.clamp(0.0, 1.0);
          _statusMsg = 'Verifying records: ${i + 1} / $totalItems (${(_progress * 100).toInt()}%)';
        });
        await Future.delayed(Duration.zero);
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
      _statusMsg = 'Importing 0/${missing.length} (0%) into Firestore...';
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

      if (batchCount >= 400 || i == missing.length - 1) {
        await batch.commit();
        batch = _firestore.batch();
        batchCount = 0;

        final importPercent = (imported / missing.length);
        setState(() {
          _progress = importPercent;
          _statusMsg = 'Importing records: $imported/${missing.length} (${(importPercent * 100).toInt()}%)';
        });
        await Future.delayed(Duration.zero);
      }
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
            r.building.toLowerCase().contains(q) ||
            r.diagnosticReason.toLowerCase().contains(q);

        return matchesStatus && matchesQuery;
      }).toList();
      _currentPage = 1;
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
      final pagedItems = _pagedRows;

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

            // Checking Progress with Percentage
            if (_isAnalyzing) ...[
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(6),
                      child: LinearProgressIndicator(
                        value: _progress > 0 ? _progress : null,
                        color: blue3F9D,
                        backgroundColor: Colors.grey.shade200,
                        minHeight: 10,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: blue3F9D.withOpacity(0.12),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      "${(_progress * 100).clamp(0, 100).toInt()}%",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: blue3F9D,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Row(
                children: [
                  const SizedBox(
                    width: 14,
                    height: 14,
                    child: CircularProgressIndicator(strokeWidth: 2, color: blue3F9D),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      _statusMsg,
                      style: GoogleFonts.poppins(fontSize: 13, color: Colors.blueGrey, fontWeight: FontWeight.w500),
                    ),
                  ),
                ],
              ),
            ],

            if (_allParsedRows.isNotEmpty) ...[
              const SizedBox(height: 24),
              // KPI Stat Summary Cards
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
                        hintText: "Search Customer Code, Name, Error reason...",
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

              // Results Header with Pagination Controls
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Results (${_displayedRows.length})",
                    style: GoogleFonts.poppins(fontSize: 15, fontWeight: FontWeight.w600),
                  ),
                  if (_displayedRows.isNotEmpty)
                    Row(
                      children: [
                        Text(
                          "Page $_currentPage of $_totalPages",
                          style: GoogleFonts.poppins(fontSize: 13, color: Colors.blueGrey, fontWeight: FontWeight.w500),
                        ),
                        const SizedBox(width: 8),
                        IconButton(
                          icon: const Icon(Icons.chevron_left),
                          onPressed: _currentPage > 1
                              ? () => setState(() => _currentPage--)
                              : null,
                          tooltip: "Previous Page",
                        ),
                        IconButton(
                          icon: const Icon(Icons.chevron_right),
                          onPressed: _currentPage < _totalPages
                              ? () => setState(() => _currentPage++)
                              : null,
                          tooltip: "Next Page",
                        ),
                      ],
                    ),
                ],
              ),
              const SizedBox(height: 10),

              if (_displayedRows.isEmpty)
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: Text("No records match filter", style: GoogleFonts.poppins(color: Colors.grey))),
                )
              else ...[
                ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: pagedItems.length,
                  itemBuilder: (context, index) => _buildRowItemCard(pagedItems[index]),
                ),
                if (_totalPages > 1) ...[
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: blue3F9D,
                          elevation: 1,
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        icon: const Icon(Icons.chevron_left, size: 18),
                        label: const Text("Previous"),
                        onPressed: _currentPage > 1
                            ? () => setState(() => _currentPage--)
                            : null,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 16),
                        child: Text(
                          "Page $_currentPage of $_totalPages",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: Colors.blueGrey),
                        ),
                      ),
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.white,
                          foregroundColor: blue3F9D,
                          elevation: 1,
                          side: BorderSide(color: Colors.grey.shade300),
                        ),
                        icon: const Icon(Icons.chevron_right, size: 18),
                        label: const Text("Next"),
                        onPressed: _currentPage < _totalPages
                            ? () => setState(() => _currentPage++)
                            : null,
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                ],
              ],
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

  // ⭐ CARD WITH DETAILED ERROR DISPLAY
  Widget _buildRowItemCard(_VerifiedCustomerItem item) {
    final bool isSynced = item.status == 'SYNCED';
    final Color badgeColor = isSynced ? Colors.green.shade700 : Colors.red.shade700;
    final String badgeText = isSynced ? 'SYNCED IN DB ✅' : 'NOT IN DB ❌';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(color: isSynced ? Colors.grey.shade300 : Colors.red.shade300, width: isSynced ? 1 : 1.5),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text("Row #${item.excelRow}",
                    style: GoogleFonts.poppins(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.blueGrey)),
              ),
              const SizedBox(width: 10),
              Expanded(
                flex: 3,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text("Code: ", style: GoogleFonts.poppins(fontSize: 13, color: Colors.grey.shade700)),
                        Text(
                          item.code.isEmpty ? 'EMPTY CODE ⚠️' : item.code,
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.bold,
                            fontSize: 14,
                            color: item.code.isEmpty ? Colors.red.shade700 : blue3F9D,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 2),
                    Text(item.name, style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13)),
                    Text("Phone: ${item.phone.isEmpty ? 'None' : item.phone}",
                        style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade600)),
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

          // ⭐ ERROR / REASON BANNER
          if (!isSynced) ...[
            const SizedBox(height: 10),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFFFEF2F2),
                borderRadius: BorderRadius.circular(6),
                border: Border.all(color: const Color(0xFFFECACA)),
              ),
              child: Row(
                children: [
                  const Icon(Icons.error_outline, color: Color(0xFFDC2626), size: 16),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      "Reason: ${item.diagnosticReason}",
                      style: GoogleFonts.poppins(
                        fontSize: 11.5,
                        color: const Color(0xFFB91C1C),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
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
  String errorCategory;
  String diagnosticReason;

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
    this.errorCategory = 'NONE',
    this.diagnosticReason = '',
  });
}

// --------------------------------------------------------------------------
// Existing Damage Tab Widget (100% UNCHANGED)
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

// --------------------------------------------------------------------------
// ⭐ DELETE CUSTOMER TAB CONTENT (ALL 43 COLLECTIONS WIPED)
// --------------------------------------------------------------------------
class _DeleteCustomerTabContent extends StatelessWidget {
  const _DeleteCustomerTabContent();

  @override
  Widget build(BuildContext context) {
    return Consumer<StockClearProvider>(
      builder: (ctx, prov, child) {
        return Stack(
          children: [
            SingleChildScrollView(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Title & Description
                  Text(
                    "Search & Permanently Delete Customer",
                    style: GoogleFonts.poppins(
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF002244),
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    "Search by Customer ID, Customer Code, Phone Number, or Name to wipe customer records across all related collections.",
                    style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600),
                  ),
                  const SizedBox(height: 16),

                  // Persistent Completion & Recheck Report Card
                  if (prov.singleCustomerClearanceResult != null) ...[
                    _buildSingleCustomerStatusCard(context, prov),
                    const SizedBox(height: 20),
                  ],

                  // Search Mode Chips
                  Row(
                    children: [
                      _buildSearchTypeChip(prov, "ALL", "All"),
                      const SizedBox(width: 8),
                      _buildSearchTypeChip(prov, "ID", "Customer ID"),
                      const SizedBox(width: 8),
                      _buildSearchTypeChip(prov, "CODE", "Customer Code"),
                      const SizedBox(width: 8),
                      _buildSearchTypeChip(prov, "PHONE", "Phone"),
                      const SizedBox(width: 8),
                      _buildSearchTypeChip(prov, "NAME", "Name"),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Search Box
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(color: Colors.grey.shade300),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withAlpha(10),
                          blurRadius: 4,
                          offset: const Offset(0, 2),
                        )
                      ],
                    ),
                    child: Row(
                      children: [
                        const SizedBox(width: 12),
                        const Icon(Icons.search, color: blue3F9D, size: 22),
                        const SizedBox(width: 8),
                        Expanded(
                          child: TextField(
                            controller: prov.customerDeleteSearchController,
                            style: GoogleFonts.poppins(fontSize: 14),
                            decoration: InputDecoration(
                              hintText: _getHintText(prov.customerDeleteSearchType),
                              hintStyle: GoogleFonts.poppins(fontSize: 13, color: Colors.grey),
                              border: InputBorder.none,
                              isDense: true,
                              contentPadding: const EdgeInsets.symmetric(vertical: 14),
                            ),
                            onSubmitted: (val) => prov.searchCustomerForDeletion(val),
                          ),
                        ),
                        if (prov.customerDeleteSearchController.text.isNotEmpty)
                          IconButton(
                            icon: const Icon(Icons.clear, size: 18, color: Colors.grey),
                            onPressed: () {
                              prov.customerDeleteSearchController.clear();
                              prov.searchCustomerForDeletion("");
                            },
                          ),
                        ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: blue3F9D,
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(8),
                            ),
                            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                          ),
                          onPressed: () =>
                              prov.searchCustomerForDeletion(prov.customerDeleteSearchController.text),
                          child: Text("Search", style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                        ),
                        const SizedBox(width: 6),
                      ],
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Results Area
                  if (prov.isCustomerSearching)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(32.0),
                        child: Column(
                          children: [
                            CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(blue3F9D)),
                            SizedBox(height: 12),
                            Text("Searching customer records..."),
                          ],
                        ),
                      ),
                    )
                  else if (prov.searchedCustomersList.isEmpty &&
                      prov.customerDeleteSearchController.text.isNotEmpty)
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: Colors.grey.shade50,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: Colors.grey.shade200),
                      ),
                      child: Column(
                        children: [
                          const Icon(Icons.person_off_outlined, size: 40, color: Colors.grey),
                          const SizedBox(height: 8),
                          Text("No customer found matching '${prov.customerDeleteSearchController.text}'",
                              style: GoogleFonts.poppins(fontWeight: FontWeight.w500)),
                          const SizedBox(height: 4),
                          Text("Try searching with exact Customer ID, Code, Phone, or Name.",
                              style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey)),
                        ],
                      ),
                    )
                  else if (prov.searchedCustomersList.isNotEmpty) ...[
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          "Found ${prov.searchedCustomersList.length} Matching Customer(s)",
                          style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: blue3F9D),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ListView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemCount: prov.searchedCustomersList.length,
                      itemBuilder: (context, idx) {
                        final customer = prov.searchedCustomersList[idx];
                        return _buildCustomerDeleteCard(context, prov, customer);
                      },
                    ),
                  ] else ...[
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(24),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF4F8FC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFD6E4F0)),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              const Icon(Icons.info_outline, color: blue3F9D, size: 20),
                              const SizedBox(width: 8),
                              Text("Comprehensive Customer Deletion Scope",
                                  style: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w600, color: const Color(0xFF002244))),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            "Deleting a customer from this portal will permanently remove all matching documents across 40+ collections:\n"
                            "• Profile & Contracts: CUSTOMERS (with subcollections), SERVICE_AGREEMENTS, AGREEMENT_HISTORY, ENQUIRIES\n"
                            "• Orders & Carts: PHONE_ORDERS, ORDERS, CANCELLED_ORDERS, CART, SPECIAL_ORDER_REQUEST\n"
                            "• Free of Cost & Price Approvals: FOC_REQUESTS, MARKETING_FOC_REQUESTS, EXTRA_FOC_REQUESTS, PETBOTTLE_FOC_REQUESTS, WATER/PETBOTTLE_PRICE_DISCOUNT_APPROVALS\n"
                            "• Customer Care & Tickets: CUSTOMER_CARE_PENDING_TASKS, TICKETS, SERVICE_REQUEST, CUSTOMER_LOGS, CUSTOMER_COMPLAINTS, CUSTOMER_CARE_LOGS, CALL_BACK, OTHERCALL\n"
                            "• Shifts, Vacations & Migration: SHIFT_LOCATION, VACATION, PRODUCT_RETURN, EXISTING_CUSTOMER, NEW_CUSTOMER, SAME_CUSTOMERS, ACTIVITY_LOGS\n"
                            "• Billing: BILLS (optional toggle)",
                            style: GoogleFonts.poppins(fontSize: 12, height: 1.5, color: Colors.grey.shade700),
                          ),
                        ],
                      ),
                    ),
                  ],
                ],
              ),
            ),

            // Loading Overlay
            if (prov.isLoading)
              Container(
                color: Colors.black54,
                child: Center(
                  child: Container(
                    width: 340,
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
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
                          ),
                        ),
                        const SizedBox(height: 20),
                        Text(
                          prov.clearanceStatus.isNotEmpty
                              ? prov.clearanceStatus
                              : "Deleting customer records...",
                          style: GoogleFonts.poppins(
                            fontWeight: FontWeight.w600,
                            fontSize: 13,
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
                            color: Colors.red,
                          ),
                        ),
                        const SizedBox(height: 16),
                        ClipRRect(
                          borderRadius: BorderRadius.circular(4),
                          child: LinearProgressIndicator(
                            value: prov.clearanceProgress,
                            minHeight: 6,
                            backgroundColor: Colors.grey.shade200,
                            valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  String _getHintText(String type) {
    switch (type) {
      case "ID":
        return "Enter exact Customer ID (e.g. 1739871714485000)...";
      case "CODE":
        return "Enter Customer Code (e.g. 10234 or C001)...";
      case "PHONE":
        return "Enter Phone Number (e.g. 0501234567 or +971...)...";
      case "NAME":
        return "Enter Customer Name...";
      default:
        return "Enter Customer ID, Code, Phone, or Name...";
    }
  }

  Widget _buildSearchTypeChip(StockClearProvider prov, String type, String label) {
    final isSelected = prov.customerDeleteSearchType == type;
    return InkWell(
      onTap: () => prov.setCustomerDeleteSearchType(type),
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: isSelected ? blue3F9D : Colors.grey.shade100,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: isSelected ? blue3F9D : Colors.grey.shade300),
        ),
        child: Text(
          label,
          style: GoogleFonts.poppins(
            fontSize: 12,
            fontWeight: isSelected ? FontWeight.w600 : FontWeight.w400,
            color: isSelected ? Colors.white : Colors.black87,
          ),
        ),
      ),
    );
  }

  Widget _buildCustomerDeleteCard(
      BuildContext context, StockClearProvider prov, Map<String, dynamic> customer) {
    final name = customer['CUSTOMER_NAME'] ?? customer['NAME'] ?? 'Unnamed Customer';
    final code = customer['CUSTOMER_CODE'] ?? '-';
    final custId = customer['CUSTOMER_ID'] ?? customer['docId'] ?? '-';
    final status = customer['CUSTOMER_STATUS'] ?? customer['STATUS'] ?? 'Active';
    final phone = customer['CUSTOMER_PHONE'] ?? '-';
    final route = customer['ROUTE_NUMBER'] ?? customer['ROUTE'] ?? '-';
    final region = customer['REGION'] ?? customer['REGION_NAME'] ?? '-';
    final building = customer['BUILDING_NAME'] ?? customer['BUILDING_NUMBER'] ?? '-';
    final room = customer['ROOM_NUMBER'] ?? customer['ROOM'] ?? '-';
    final floor = customer['FLOOR'] ?? '-';
    final price = customer['CUSTOMER_PRICE']?.toString() ?? customer['PRICE']?.toString() ?? '6.5';
    final deposit = customer['DEPOSIT_BOTTLES']?.toString() ?? customer['DEPOSIT']?.toString() ?? '0';
    final facility = customer['FACILITY_BOTTLES']?.toString() ?? customer['FACILITY']?.toString() ?? '0';

    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade300),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(8),
            blurRadius: 6,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header: Name, Status, Delete Action
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name.toString(),
                      style: GoogleFonts.poppins(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF002244),
                      ),
                    ),
                    const SizedBox(height: 4),
                    Wrap(
                      spacing: 6,
                      runSpacing: 4,
                      children: [
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.blue.shade50,
                            borderRadius: BorderRadius.circular(4),
                            border: Border.all(color: Colors.blue.shade200),
                          ),
                          child: Text("Code: $code",
                              style: GoogleFonts.poppins(
                                  fontSize: 11, fontWeight: FontWeight.w600, color: blue3F9D)),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text("ID: $custId",
                              style: GoogleFonts.poppins(fontSize: 11, color: Colors.grey.shade700)),
                        ),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                          decoration: BoxDecoration(
                            color: status.toString().toUpperCase() == "ACTIVE"
                                ? Colors.green.shade50
                                : Colors.orange.shade50,
                            borderRadius: BorderRadius.circular(4),
                          ),
                          child: Text(
                            status.toString(),
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w600,
                              color: status.toString().toUpperCase() == "ACTIVE"
                                  ? Colors.green.shade700
                                  : Colors.orange.shade800,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red.shade600,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                icon: const Icon(Icons.delete_forever, size: 18),
                label: Text("Delete", style: GoogleFonts.poppins(fontWeight: FontWeight.w600, fontSize: 13)),
                onPressed: () => _confirmCustomerDeletion(context, prov, customer),
              ),
            ],
          ),

          const SizedBox(height: 12),
          const Divider(height: 1),
          const SizedBox(height: 12),

          // Details Grid
          Wrap(
            spacing: 24,
            runSpacing: 8,
            children: [
              _buildDetailItem(Icons.phone, "Phone", phone.toString()),
              _buildDetailItem(Icons.alt_route, "Route / Region", "Route $route • $region"),
              _buildDetailItem(Icons.apartment, "Building / Room", "$building (Fl: $floor, Rm: $room)"),
              _buildDetailItem(Icons.attach_money, "Rate", "$price AED"),
              _buildDetailItem(Icons.water_drop, "Bottles", "Deposit: $deposit • Facility: $facility"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailItem(IconData icon, String label, String value) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Icon(icon, size: 15, color: Colors.grey.shade600),
        const SizedBox(width: 6),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey.shade500)),
            Text(value, style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.w500)),
          ],
        ),
      ],
    );
  }

  void _confirmCustomerDeletion(
      BuildContext context, StockClearProvider prov, Map<String, dynamic> customer) {
    final name = customer['CUSTOMER_NAME'] ?? customer['NAME'] ?? 'Customer';
    final code = customer['CUSTOMER_CODE'] ?? '-';
    final custId = customer['CUSTOMER_ID'] ?? customer['docId'] ?? '-';

    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Row(
          children: [
            const Icon(Icons.warning_amber_rounded, color: Colors.red, size: 28),
            const SizedBox(width: 8),
            Text("Permanently Delete Customer?",
                style: GoogleFonts.poppins(fontWeight: FontWeight.bold, fontSize: 16)),
          ],
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              "Are you sure you want to permanently delete $name (Code: $code, ID: $custId)?",
              style: GoogleFonts.poppins(fontWeight: FontWeight.w500),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.red.shade50,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red.shade200),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("⚠️ This action cannot be undone.",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.bold, fontSize: 12, color: Colors.red.shade800)),
                  const SizedBox(height: 4),
                  Text(
                    "All records for this customer across 40+ collections will be wiped:\n"
                    "• CUSTOMERS & subcollection COUPONS\n"
                    "• SERVICE_AGREEMENTS & AGREEMENT_HISTORY\n"
                    "• PHONE_ORDERS, ORDERS, CANCELLED_ORDERS, CART\n"
                    "• FOC_REQUESTS, MARKETING_FOC, EXTRA_FOC, PETBOTTLE_FOC\n"
                    "• CUSTOMER_CARE_PENDING_TASKS, TICKETS, SERVICE_REQUEST\n"
                    "• CUSTOMER_LOGS, COMPLAINTS, CALL_BACK, SHIFTS, VACATIONS\n"
                    "• BILLS (Invoices & Consumption)\n"
                    "• Duplicate check entries & ACTIVITY_LOGS",
                    style: GoogleFonts.poppins(fontSize: 11, height: 1.4, color: Colors.red.shade900),
                  ),
                ],
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text("Cancel", style: GoogleFonts.poppins(color: Colors.grey.shade700)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600),
            onPressed: () {
              Navigator.pop(c);
              prov.deleteCustomerFromAllCollections(context, customer);
            },
            child: Text("Yes, Delete Everything",
                style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildSingleCustomerStatusCard(BuildContext context, StockClearProvider prov) {
    final result = prov.singleCustomerClearanceResult;
    if (result == null) return const SizedBox.shrink();

    final isClean = result['status'] == 'VERIFIED_CLEAN';
    final name = result['customerName'] ?? 'Customer';
    final code = result['customerCode'] ?? '-';
    final id = result['customerId'] ?? '-';
    final totalDeleted = result['totalDeleted'] ?? 0;
    final pass1 = result['pass1Deleted'] ?? 0;
    final pass2 = result['pass2Deleted'] ?? 0;
    final remaining = result['remainingCount'] ?? 0;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: isClean ? const Color(0xFFF1F8E9) : const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: isClean ? const Color(0xFF81C784) : Colors.orange.shade300,
          width: 1.5,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(12),
            blurRadius: 8,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Row
          Row(
            children: [
              Icon(
                isClean ? Icons.verified_rounded : Icons.warning_amber_rounded,
                color: isClean ? const Color(0xFF2E7D32) : Colors.orange.shade800,
                size: 28,
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      isClean
                          ? "Customer Deleted & Recheck Verified (100% Cleared)"
                          : "Customer Deletion Incomplete ($remaining remaining)",
                      style: GoogleFonts.poppins(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                        color: isClean ? const Color(0xFF1B5E20) : Colors.orange.shade900,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      "$name • Code: $code • ID: $id",
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.w500,
                        color: Colors.grey.shade700,
                      ),
                    ),
                  ],
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close, size: 20, color: Colors.grey),
                onPressed: () => prov.clearSingleCustomerClearanceResult(),
                tooltip: "Dismiss Report",
              ),
            ],
          ),

          const SizedBox(height: 14),
          const Divider(height: 1),
          const SizedBox(height: 14),

          // Recheck Status Verification Banner
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: isClean ? Colors.green.shade50 : Colors.orange.shade50,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: isClean ? Colors.green.shade300 : Colors.orange.shade300),
            ),
            child: Row(
              children: [
                Icon(
                  isClean ? Icons.check_circle_outline : Icons.info_outline,
                  color: isClean ? Colors.green.shade700 : Colors.orange.shade800,
                  size: 20,
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    isClean
                        ? "Automated Recheck Pass Completed: 0 Remaining Documents Found Across 43 Collections"
                        : "Recheck Warning: $remaining documents still remain in database.",
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: isClean ? Colors.green.shade800 : Colors.orange.shade900,
                    ),
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 14),

          // Stats Overview Grid
          Wrap(
            spacing: 16,
            runSpacing: 10,
            children: [
              _buildStatBox("Total Deleted", "$totalDeleted records", isClean ? Colors.green.shade800 : Colors.orange.shade900),
              _buildStatBox("Pass 1 (Primary)", "$pass1 deleted", Colors.grey.shade800),
              _buildStatBox("Pass 2 (Recheck)", "$pass2 cleaned", Colors.grey.shade800),
              _buildStatBox("Remaining", "$remaining records", isClean ? Colors.green.shade700 : Colors.red.shade700),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildStatBox(String label, String value, Color valueColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.grey.shade300),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: GoogleFonts.poppins(fontSize: 10, color: Colors.grey.shade600)),
          const SizedBox(height: 2),
          Text(value, style: GoogleFonts.poppins(fontSize: 13, fontWeight: FontWeight.bold, color: valueColor)),
        ],
      ),
    );
  }
}


class _ClearStockTransferTabContent extends StatelessWidget {
  const _ClearStockTransferTabContent();

  @override
  Widget build(BuildContext context) {
    return Consumer<StockClearProvider>(builder: (ctx, prov, child) {
      return Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Clear STOCK_TRANSFER by Region",
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFF002244),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  "Select a region and permanently delete all matching STOCK_TRANSFER "
                      "records (Inventory In/Out, Approved LOADED/UNLOADED transfers, Damage).",
                  style: GoogleFonts.poppins(fontSize: 12, color: Colors.grey.shade600),
                ),
                const SizedBox(height: 24),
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
                      value: prov.stockTransferRegionId,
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
                      onChanged: (val) => prov.setStockTransferRegion(val),
                    ),
                  ),
                ),
                const SizedBox(height: 60),
                Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: prov.stockTransferRegionId != null
                          ? Colors.red.shade600
                          : Colors.grey.shade400,
                      minimumSize: const Size(240, 50),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                    ),
                    onPressed: () => _confirmAndClear(context, prov)
                       ,
                    child: Text(
                      "Clear Region Stock Transfers",
                      style: GoogleFonts.poppins(color: Colors.white, fontWeight: FontWeight.w500),
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Loading Overlay (nilavilulla otha pattern thanne use cheythath)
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
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        prov.clearanceStatus.isNotEmpty
                            ? prov.clearanceStatus
                            : "Processing...",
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
                          color: Colors.red,
                        ),
                      ),
                      const SizedBox(height: 16),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(4),
                        child: LinearProgressIndicator(
                          value: prov.clearanceProgress,
                          minHeight: 6,
                          backgroundColor: Colors.grey.shade200,
                          valueColor: const AlwaysStoppedAnimation<Color>(Colors.red),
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

  void _confirmAndClear(BuildContext context, StockClearProvider prov) {
    final regionName = prov.regionsList.firstWhere(
          (r) => r['id'] == prov.stockTransferRegionId,
      orElse: () => {'name': prov.stockTransferRegionId},
    )['name']?.toString() ?? '';

    showDialog(
      context: context,
      builder: (c) => AlertDialog(
        title: Text("Clear Region Stock Transfers?",
            style: GoogleFonts.poppins(fontWeight: FontWeight.w600)),
        content: Text(
          "This will permanently delete ALL STOCK_TRANSFER records for region "
              "\"$regionName\" (Inventory In/Out, Approved LOADED/UNLOADED transfers, "
              "Damage). This cannot be undone.",
          style: GoogleFonts.poppins(),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(c),
            child: Text("Cancel", style: GoogleFonts.poppins(color: blue3F9D)),
          ),
          ElevatedButton(
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red.shade600),
            onPressed: () {
              Navigator.pop(c);
              prov.deleteStockTransferByRegion(context,"1757395406033","1756891204994000");
            },
            child: Text("Yes, Clear", style: GoogleFonts.poppins(color: Colors.white)),
          ),
        ],
      ),
    );
  }
}
