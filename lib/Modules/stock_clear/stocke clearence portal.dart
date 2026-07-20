import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/stock_clear/stock_clearence_provider.dart';

import '../../Constants/myColors.dart';

class StockClearPortal extends StatelessWidget {
  const StockClearPortal({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          actions: [
            Image.asset(
              "assets/images/Logo.png",
              scale: 3,
            ),
            SizedBox(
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
            tabs: [
              Tab(
                text: "Stock Clear",
              ),
              Tab(
                text: "Sale Clear",
              ),
              Tab(
                text: "Customer Clear",
              )
            ],
          ),
        ),
        body: const TabBarView(children: [
          ClearanceForm(tabIndex: 0),
          ClearanceForm(tabIndex: 1),
          ClearanceForm(tabIndex: 2),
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
                /// ✅ CUSTOMER CLEAR (ONLY ROUTE + BUTTON)
                if (tabIndex == 2) ...[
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
