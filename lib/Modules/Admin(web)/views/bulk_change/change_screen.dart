import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/views/bulk_change/widgets.dart';

class ChangeScreen extends StatelessWidget {
  const ChangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(
      builder: (context, provider, _) {
        return Scaffold(
          backgroundColor: Colors.white,
          body: Padding(
            padding: const EdgeInsets.all(20),
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 🔹 Header
                  Row(
                    children: [
                      const Icon(Icons.arrow_back),
                      const SizedBox(width: 8),
                      Text(
                        "Change",
                        style: GoogleFonts.poppins(
                            fontSize: 20, fontWeight: FontWeight.w600),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 FROM SECTION
                  Text("From",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: [
                      _field("Region",
                          child: CustomPopupDropdown(
                              title: "Region",
                              items: provider.regions,
                              selectedValue: provider.selectedRegionFrom,
                              onSelect: (v) => provider.selectValue(
                                  'regionFrom', v))),
                      _field("Route",
                          child: _textField(provider.selectedRouteFrom)),
                      _field("Location",
                          child: _textField(provider.selectedLocationFrom)),
                      _field("Sales Executive",
                          child: _textField("Rashid")),
                      _field("Salesman",
                          child: _textField(provider.selectedSalesmanFrom)),
                      _field("Building",
                          child: _textField(provider.selectedBuildingFrom)),
                      _field("Service Day",
                          child: CustomPopupDropdown(
                              title: "Service Day",
                              items: provider.serviceDays,
                              selectedValue: provider.selectedServiceDayFrom,
                              onSelect: (v) => provider.selectValue(
                                  'serviceDayFrom', v))),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // 🔹 TO SECTION
                  Text("To",
                      style: GoogleFonts.poppins(
                          fontWeight: FontWeight.w600, fontSize: 16)),
                  const SizedBox(height: 10),
                  Wrap(
                    spacing: 15,
                    runSpacing: 15,
                    children: [
                      _field("Region",
                          child: CustomPopupDropdown(
                              title: "Region",
                              items: provider.regions,
                              selectedValue: provider.selectedRegionTo,
                              onSelect: (v) =>
                                  provider.selectValue('regionTo', v))),
                      _field("Route",
                          child: _textField(provider.selectedRouteTo)),
                      _field("Location",
                          child: _textField(provider.selectedLocationTo)),
                      _field("Sales Executive",
                          child: _textField("Rashid")),
                      _field("Salesman",
                          child: _textField(provider.selectedSalesmanTo)),
                      _field("Building",
                          child: _textField(provider.selectedBuildingTo)),
                      _field("Service Day",
                          child: CustomPopupDropdown(
                              title: "Service Day",
                              items: provider.serviceDays,
                              selectedValue: provider.selectedServiceDayTo,
                              onSelect: (v) =>
                                  provider.selectValue('serviceDayTo', v))),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Search & Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      ElevatedButton.icon(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xff2C3F9D),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(25)),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 20, vertical: 10),
                        ),
                        onPressed: provider.search,
                        icon: const Icon(Icons.search, color: Colors.white),
                        label: Text("Search",
                            style: GoogleFonts.poppins(color: Colors.white)),
                      ),
                      const SizedBox(width: 10),
                      IconButton(
                        onPressed: (){},
                        icon: const Icon(Icons.refresh),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),

                  // 🔹 Table
                  _buildDataTable(),
                  const SizedBox(height: 30),

                  Align(
                    alignment: Alignment.centerRight,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xff2C3F9D),
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(25)),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 30, vertical: 12),
                      ),
                      onPressed: provider.change,
                      child: Text("Change",
                          style: GoogleFonts.poppins(
                              color: Colors.white,
                              fontWeight: FontWeight.w600)),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _field(String title, {required Widget child}) {
    return SizedBox(
      width: 220,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title,
              style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w400, fontSize: 13)),
          const SizedBox(height: 4),
          child,
        ],
      ),
    );
  }

  Widget _textField(String value) {
    return Container(
      height: 40,
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8),
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha: 0.2),
            blurRadius: 4,
            offset: const Offset(0, 1),
          ),
        ],
      ),
      child: Text(value,
          style: GoogleFonts.poppins(fontSize: 14, color: Colors.black)),
    );
  }

  Widget _buildDataTable() {
    final headers = [
      "SL",
      "Region",
      "Routes",
      "Customer Type",
      "Customer Name",
      "Customer ID",
      "Phone Number",
      "Service Day",
      "DSR Bottles",
      "Price"
    ];

    final rows = List.generate(8, (i) {
      return [
        "${i + 1}",
        "Dubai",
        "107",
        "Residence",
        "Aminah Zahir",
        "J48759655",
        "055 748 3347",
        "Monday",
        "5",
        "6.5 AED"
      ];
    });

    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Table(
        border: TableBorder.symmetric(
          inside: BorderSide(color: Colors.grey.shade300),
        ),
        columnWidths: const {
          0: FixedColumnWidth(50),
        },
        children: [
          TableRow(
            decoration: const BoxDecoration(color: Color(0xffEAF2FF)),
            children: headers
                .map(
                  (h) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(h,
                    style: GoogleFonts.poppins(
                        fontWeight: FontWeight.w600, fontSize: 13)),
              ),
            )
                .toList(),
          ),
          ...rows.map(
                (r) => TableRow(
              children: r
                  .map((cell) => Padding(
                padding: const EdgeInsets.all(8.0),
                child: Text(cell,
                    style: GoogleFonts.poppins(fontSize: 13)),
              ))
                  .toList(),
            ),
          ),
        ],
      ),
    );
  }
}
