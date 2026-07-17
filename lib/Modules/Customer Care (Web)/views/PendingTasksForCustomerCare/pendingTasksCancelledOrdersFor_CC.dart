import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../Controllers/testPaginationProvider.dart'; // Changed to PaginationProviderTest

class PendingTaskCancelledOrdersForCC extends StatefulWidget {
  const PendingTaskCancelledOrdersForCC({super.key});

  @override
  _PendingTaskCancelledOrdersForCCState createState() => _PendingTaskCancelledOrdersForCCState();
}

class _PendingTaskCancelledOrdersForCCState extends State<PendingTaskCancelledOrdersForCC> {
  @override
  void initState() {
    super.initState();
    // Call fetchPendingTasks when the widget is first initialized
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<PaginationProviderTest>(context, listen: false).fetchPendingTasks();
    });
  }

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;

    return Flexible(
      fit: FlexFit.tight,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: Consumer<PaginationProviderTest>( // Changed to PaginationProviderTest
          builder: (context, val, _) {
            final headings = [
              "SL.No", "Region", "Route", "Agent Name", "Customer Type", "Customer Name",
              "Customer ID", "Mobile Number", "Service Day", "DSR Bottles", "Building Name",
              "Floor Number", "Room Number", "5 Gallon Bottle", "Dispenser", "Payment Type",
              "Urgent Order", "Date of Order", "Time of Order", "Customer Message",
              "Assigned To", "Date of Delivery", "Delivery Status", "Cancelled By", "Role",
              "Call", "Follow-Up Status", "Follow Up By"
            ];

            final List<TableRow> dataRows = [];
            for (int index = 0; index < val.paginatedTasks.length; index++) {
              final task = val.paginatedTasks[index];
              final rowData = [
                "${index + 1}", // SL.No
                task.customerRegion,
                task.customerRoute,
                task.forwardedByName, // Using forwardedByName for Agent Name
                "Residence Customer", // Placeholder (update if you have customer type data)
                task.customerName,
                task.customerId,
                task.customerPhone,
                "Monday", // Placeholder (update if you have service day data)
                "2", // Placeholder (update if you have DSR bottles data)
               // " task.buildingName.isEmpty" ? "----------" :" task.buildingName",
              false ? "----------" :" task.buildingName",
                // "task.floorNumber.isEmpty" ? "----------" : "task.floorNumber",
                false ? "----------" : "task.floorNumber",
                // task.roomNumber.isEmpty ? "----------" : "task.roomNumber",
                false ? "----------" : "task.roomNumber",
                "1", // Placeholder (update if you have 5 Gallon Bottle data)
                "1", // Placeholder (update if you have Dispenser data)
                "Cash", // Placeholder (update if you have Payment Type data)
                "Urgent Order", // Placeholder (update if you have Urgent Order data)
                task.date,
                task.time,
                task.customerMessage.isEmpty ? "------------" : task.customerMessage,
                "Salesman", // Placeholder (update if you have Assigned To data)
                task.date, // Using same date for delivery (update if separate data exists)
                "Cancelled", // Placeholder (update if you have Delivery Status data)
                task.customerName, // Using customerName for Cancelled By (update if separate data exists)
                task.role,
                "Call", // Placeholder action
                "Pending", // Placeholder (update if you have Follow-Up Status data)
                task.forwardedByName, // Using forwardedByName for Follow Up By (update if separate data exists)
              ];
              dataRows.add(
                _buildTableRow(
                  rowData,
                  isHeading: false,
                  isOddRow: index % 2 == 1,
                ),
              );
            }

            return SingleChildScrollView(
              scrollDirection: Axis.vertical,
              child: Table(
                border: const TableBorder.symmetric(
                  inside: BorderSide(color: Colors.transparent, width: 1),
                ),
                columnWidths: {
                  for (int i = 0; i < headings.length; i++) i: const FixedColumnWidth(150),
                },
                children: [
                  _buildTableRow(headings, isHeading: true),
                  ...dataRows,
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  TableRow _buildTableRow(
      List<String> cells, {
        required bool isHeading,
        bool isOddRow = false,
      }) {
    return TableRow(
      decoration: BoxDecoration(
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        Widget content;

        if (!isHeading) {
          if (cell == "Delivery Status" || cell == "Follow-Up Status") {
            content = Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/web/icons/filtericon.png',
                  color: Colors.red,
                ),
                const SizedBox(width: 8),
                Text(
                  cell,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: black1111,
                  ),
                ),
              ],
            );
          } else if (cell == "Pending") {
            content = Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: redCBC8,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                cell,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              ),
            );
          } else if (cell == "Completed") {
            content = Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: greenFFC7,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                cell,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              ),
            );
          } else if (cell == "Cancelled") {
            content = Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
              decoration: BoxDecoration(
                color: redCBC8,
                borderRadius: BorderRadius.circular(18),
              ),
              child: Text(
                cell,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: black1111,
                ),
              ),
            );
          } else if (cell == "Call") {
            content = GestureDetector(
              onTap: () {
                // Handle Call action
              },
              child: Container(
                alignment: Alignment.center,
                padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                decoration: BoxDecoration(
                  color: blue8ED0,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  "Call",
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: whiteFFFF,
                  ),
                ),
              ),
            );
          } else {
            content = Text(
              cell,
              textAlign: TextAlign.center,
              softWrap: false,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            );
          }
        } else {
          content = Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: wt600,
              fontSize: font12,
              color: black1111,
            ),
          );
        }

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }
}
