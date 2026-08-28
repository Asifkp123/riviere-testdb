import 'package:cloud_firestore/cloud_firestore.dart';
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
      length: 6,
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
            labelStyle: GoogleFonts.poppins(
                fontWeight: FontWeight.w500, color: blue3F9D),
            indicatorColor: blue3F9D,
            tabs: const [
              Tab(
                text: "Stock Clear",
              ),
              Tab(
                text: "Sale Clear",
              ),
              Tab(
                text: "Customer Clear",
              ),
              Tab(
                text: "Fixed OTP",
              ),
              Tab(
                text: "Excel Import",
              ),
              Tab(text: "Damage"),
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
                  const SizedBox(height: 20),
                  // _buildLabel("Default Section"),
                  // _buildDropdown(
                  //   hint: "Select Section",
                  //   value: prov.importSection,
                  //   items: const [
                  //     {'id': 'Section A', 'name': 'Section A'},
                  //     {'id': 'Section B', 'name': 'Section B'},
                  //   ],
                  //   onChanged: (val) => prov.setImportSection(val ?? 'Section A'),
                  // ),
                  // const SizedBox(height: 20),
                  // _buildLabel("Street Name (Optional)"),
                  // _buildTextField(
                  //   controller: prov.importStreetNameController,
                  //   hint: "Enter Street Name",
                  //   onChanged: (val) {},
                  //   isPhone: false,
                  // ),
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
                ]
                else if (tabIndex == 5) ...[
                    const _DamageTabContent(),
                  ]

                /// ✅ STOCK & SALE CLEAR (EXISTING UI)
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
                    tabIndex == 0 ? "stock": "sale",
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

    // Determine which data to display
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
    // Check if a selection has been made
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
          // Use a grey color when disabled, otherwise your blue3F9D
          backgroundColor: isSelectionMade ? blue3F9D : Colors.grey.shade400,
          minimumSize: const Size(200, 50),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
        // If no selection is made, onPressed is null, which disables the button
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
              // constraints: BoxConstraints(maxHeight: 300,maxWidth: 300),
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
/// ✅ DAMAGE TAB CONTENT (NEW WIDGET - ADDED)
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