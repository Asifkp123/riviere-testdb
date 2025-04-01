import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../Controllers/pendingTasksProvider.dart';
import '../../Controllers/testPaginationProvider.dart'; // Assuming this is where PaginationProviderTest is defined

class PendingTaskCallBackForCC extends StatefulWidget {
  const PendingTaskCallBackForCC({super.key});

  @override
  _PendingTaskCallBackForCCState createState() => _PendingTaskCallBackForCCState();
}

class _PendingTaskCallBackForCCState extends State<PendingTaskCallBackForCC> {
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
        child: Consumer<PendingTasksProvider>(
          builder: (context, val, _) {
            final headings = [
              "SL.No", "Region", "Route", "Customer Name",
              "Customer ID", "Phone Number", "Customer Message", "Date", "Time",
              "Forwarded By", "Remarks", "Called By", "Date", "Time",
              "Status"
            ];

            // Map pendingTasks to table rows
            final List<TableRow> dataRows = [];
            for (int index = 0; index < val.pendingTaskList.length; index++) {
              final task = val.pendingTaskList[index];
              final rowData = [
                "${index + 1}", // SL.No
                task.customerRegion,
                task.customerRoute,
                task.customerName,
                task.customerId,
                task.customerPhoneNumber,
                task.customerMessage.isEmpty ? "----------" : task.customerMessage,
                task.date,
                task.time,
                task.forwardedByName,
                task.complaintBrief.isEmpty ? "----------" : task.complaintBrief,
                task.forwardedByName, // Placeholder for Called By
                task.date, // Placeholder for called date
                task.time, // Placeholder for called time
                "Pending" // Placeholder for Status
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
        color: isHeading
            ? blueDDF3
            : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        Widget content;

        if (cell == "Pending") {
          content = Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
            decoration: BoxDecoration(
              color: blueECFF,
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
        } else if (cell == "Called") {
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

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }
}