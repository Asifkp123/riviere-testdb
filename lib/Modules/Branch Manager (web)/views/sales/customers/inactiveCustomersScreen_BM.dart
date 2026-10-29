import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Admin(web)/models/adminModels.dart';
import '../../../../Customer Care (Web)/Controllers/CustomerCareWebMainProvider.dart';

class InactiveCustomersScreenBm extends StatelessWidget {
  const InactiveCustomersScreenBm({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, value, child) {
        if (value.isBackendServerNotFound) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Backend server not found'),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 4),
                ),
              );
            }
          });
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  Text_Widget(
                    text: 'Customers',
                    fontSize: font18,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                ],
              ),
            ),
            value.isLoading
                ? const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: blue0DED,
                      ),
                    ),
                  )
                : value.isBackendServerNotFound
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
                                  value.refreshBmViewCustomers(
                                    'INACTIVE',
                                    context: context,
                                  );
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
                    : value.customerList.isEmpty
                        ? const Expanded(
                            child: Center(child: Text("No customers found")))
                        : Expanded(
                            child: SizedBox(
                                width: width * 0.8,
                                child: _buildInactiveCustomerTable(
                                    value.customerList, context)),
                          ),
          ],
        );
      },
    );
  }
}

class InactiveCustomersScreenGM extends StatelessWidget {
  const InactiveCustomersScreenGM({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;

    return Consumer<CustomerCareWebMainProvider>(
      builder: (context, value, child) {
        if (value.isBackendServerNotFound) {
          WidgetsBinding.instance.addPostFrameCallback((_) {
            if (context.mounted) {
              ScaffoldMessenger.of(context).hideCurrentSnackBar();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Backend server not found'),
                  backgroundColor: Colors.red,
                  duration: Duration(seconds: 4),
                ),
              );
            }
          });
        }

        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 20),
              child: Row(
                children: [
                  Text_Widget(
                    text: 'Customers',
                    fontSize: font18,
                    fontweight: wt500,
                  ),
                  const Spacer(),
                ],
              ),
            ),
            value.isLoading
                ? const Expanded(
                    child: Center(
                      child: CircularProgressIndicator(
                        color: blue0DED,
                      ),
                    ),
                  )
                : value.isBackendServerNotFound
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
                                  value.refreshBmViewCustomersGM(
                                    'INACTIVE',
                                    context: context,
                                  );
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
                    : value.customerList.isEmpty
                        ? const Expanded(
                            child: Center(child: Text("No customers found")))
                        : Expanded(
                            child: SizedBox(
                                width: width * 0.8,
                                child: _buildInactiveCustomerTable(
                                    value.customerList, context)),
                          ),
          ],
        );
      },
    );
  }
}

Widget _buildInactiveCustomerTable(
    List<CustomerDetails> customers, BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  // Exact 18 columns in exact requested order
  final headings = [
    "SL.No",
    "Region",
    "Route",
    "Customer Category",
    "Customer Code",
    "Customer Name",
    "Phone Number",
    "Email",
    "Location",
    "Building Name",
    "Building Number",
    "Floor",
    "Room",
    "Service Day",
    "Added By",
    "Joined Date",
    "Inactive Date",
    "Status",
  ];

  final Map<int, TableColumnWidth> columnWidths = {
    0: const FixedColumnWidth(70),   // SL.No
    1: const FixedColumnWidth(130),  // Region
    2: const FixedColumnWidth(90),   // Route
    3: const FixedColumnWidth(160),  // Customer Category
    4: const FixedColumnWidth(160),  // Customer Code
    5: const FixedColumnWidth(180),  // Customer Name
    6: const FixedColumnWidth(140),  // Phone Number
    7: const FixedColumnWidth(180),  // Email
    8: const FixedColumnWidth(140),  // Location
    9: const FixedColumnWidth(160),  // Building Name
    10: const FixedColumnWidth(130), // Building Number
    11: const FixedColumnWidth(90),  // Floor
    12: const FixedColumnWidth(90),  // Room
    13: const FixedColumnWidth(260), // Service Day - expanded so all days fit without truncation
    14: const FixedColumnWidth(160), // Added By
    15: const FixedColumnWidth(130), // Joined Date
    16: const FixedColumnWidth(130), // Inactive Date
    17: const FixedColumnWidth(120), // Status
  };

  return Column(
    children: [
      Expanded(
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: SingleChildScrollView(
            scrollDirection: Axis.vertical,
            child: Table(
              border: const TableBorder.symmetric(
                borderRadius: BorderRadius.only(
                    topLeft: Radius.circular(10),
                    topRight: Radius.circular(10)),
                inside: BorderSide(color: Colors.transparent, width: 1),
              ),
              columnWidths: columnWidths,
              children: [
                _buildTableRow(headings,
                    isHeading: true, width: width, height: height),
                ...List.generate(customers.length, (index) {
                  final customer = customers[index];

                  final customerCodeDisplay = (customer.customerCode.trim().isNotEmpty &&
                          customer.customerCode.trim() != 'null')
                      ? customer.customerCode.trim()
                      : (customer.customerId.trim().isNotEmpty
                          ? customer.customerId.trim()
                          : "-");

                  // Service Day: list all days clearly without ellipsis
                  final serviceDaysDisplay = customer.serviceDay.isNotEmpty
                      ? customer.serviceDay.join(", ")
                      : "-";

                  // Joined Date: ONLY date, never show time
                  String formattedJoinedDate = customer.joinedDate.trim();
                  if (formattedJoinedDate.isNotEmpty && formattedJoinedDate != "-") {
                    formattedJoinedDate =
                        formattedJoinedDate.split(RegExp(r'[ T,]'))[0];
                    if (formattedJoinedDate.contains('-')) {
                      final parts = formattedJoinedDate.split('-');
                      if (parts.length == 3 && parts[0].length == 4) {
                        formattedJoinedDate =
                            "${parts[2].padLeft(2, '0')}/${parts[1].padLeft(2, '0')}/${parts[0]}";
                      }
                    }
                  } else {
                    formattedJoinedDate =
                        "${customer.addedDate.day.toString().padLeft(2, '0')}/${customer.addedDate.month.toString().padLeft(2, '0')}/${customer.addedDate.year}";
                  }

                  final List<String> rowData = [
                    customer.slNO.toString(),
                    customer.region.isNotEmpty ? customer.region : "-",
                    customer.routeNumber.isNotEmpty ? customer.routeNumber : "-",
                    customer.customerCategory.isNotEmpty
                        ? customer.customerCategory
                        : (customer.customerType.isNotEmpty
                            ? customer.customerType
                            : "-"),
                    customerCodeDisplay,
                    customer.customerName.isNotEmpty ? customer.customerName : "-",
                    customer.mobilenumber.isNotEmpty
                        ? customer.mobilenumber
                        : (customer.mobileNumbers.isNotEmpty
                            ? customer.mobileNumbers.first.toString()
                            : "-"),
                    customer.email.isNotEmpty ? customer.email : "-",
                    customer.location.isNotEmpty ? customer.location : "-",
                    customer.buildingName.isNotEmpty ? customer.buildingName : "-",
                    customer.buildingNumber.isNotEmpty
                        ? customer.buildingNumber
                        : "-",
                    customer.floor.isNotEmpty ? customer.floor : "-",
                    customer.roomNumber.isNotEmpty ? customer.roomNumber : "-",
                    serviceDaysDisplay,
                    customer.addedByName.isNotEmpty ? customer.addedByName : "-",
                    formattedJoinedDate,
                    customer.inactiveDate.isNotEmpty
                        ? customer.inactiveDate
                        : "-",
                    customer.status.isNotEmpty ? customer.status : "-",
                  ];

                  return _buildTableRow(rowData,
                      isHeading: false,
                      isOddRow: index % 2 == 1,
                      customer: customer,
                      width: width,
                      height: height);
                }),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}

TableRow _buildTableRow(
  List<String> cells, {
  required bool isHeading,
  bool isOddRow = false,
  CustomerDetails? customer,
  required double width,
  required double height,
}) {
  const statusValues = ["ACTIVE", "INACTIVE", "VACATION"];

  return TableRow(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
        topLeft: isHeading ? const Radius.circular(10) : const Radius.circular(0),
        topRight: isHeading ? const Radius.circular(10) : const Radius.circular(0),
      ),
      color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
    ),
    children: List.generate(cells.length, (colIdx) {
      final cell = cells[colIdx];
      Widget content;

      if (!isHeading && statusValues.contains(cell)) {
        Color badgeBg = cell == "ACTIVE"
            ? webFC7
            : cell == "VACATION"
                ? yellowFF00
                : webBC8;

        content = Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: badgeBg,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: wt500,
              fontSize: font12,
              color: black1111,
            ),
          ),
        );
      } else if (!isHeading && colIdx == 13) {
        // Service Day column: NO ELLIPSIS, fully visible with soft wrap and unlimited lines
        content = Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          child: Tooltip(
            message: cell,
            child: Text(
              cell,
              textAlign: TextAlign.center,
              softWrap: true,
              maxLines: null,
              overflow: TextOverflow.visible,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            ),
          ),
        );
      } else if (!isHeading && colIdx == 14) {
        // Added By column: show staff/executive name with tooltip
        content = Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          child: Tooltip(
            message: cell,
            child: Text(
              cell,
              textAlign: TextAlign.center,
              softWrap: true,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            ),
          ),
        );
      } else {
        content = Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 8),
          child: Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            maxLines: 2,
            style: GoogleFonts.poppins(
              fontWeight: isHeading ? wt600 : wt500,
              fontSize: font12,
              color: black1111,
            ),
          ),
        );
      }

      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 6),
        child: content,
      );
    }),
  );
}
