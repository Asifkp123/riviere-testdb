import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';

class PendingTaskCancelledOrdersForCC extends StatelessWidget {
  const PendingTaskCancelledOrdersForCC({super.key});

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
        scrollDirection: Axis.horizontal, // Enable horizontal scrolling
        child: Consumer<MainProvider>(
          builder: (context, val, _) {
            final headings = [
              "SL.No", "Region", "Route", "Agent Name","Customer Type","Customer Name",
              "Customer ID", "Mobile Number", "Service Day", "DSR Bottles", "Building Name",
              "Floor Number", "Room Number","5 Gallon Bottle","Dispenser","Payment Type", "Urgent Order", "Date of Order", "Time of Order",
              "Customer Message","Assigned To","Date of Delivery","Delivery Status","Cancelled By","Role","Call","Follow-Up Status","Follow Up By"
            ];

            final rowData = [
              [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Pending", "Raheem",
              ],
              [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Pending", "Raheem",
              ],
              [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Pending", "Raheem",
              ],
              [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Pending", "Raheem",
              ],
              [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Pending", "Raheem",
              ],
              [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Pending", "Raheem",
              ], [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Completed", "Raheem",
              ],
              [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Completed", "Raheem",
              ], [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Completed", "Raheem",
              ], [
                "1", "Dubai", "106", "Muhammed Ch", "Residence Customer","Aflah Shadil","10265",
                "+971 2-8765432", "Monday", "2", "Shadhiya STC","12","56","1","1","Cash","Urgent Order","08/12/2024","10:30 AM", "------------",
                "Salesman","08/12/2024","Cancelled", "Aflah","Customer","Call", "Completed", "Raheem",
              ],




            ];

            final List<TableRow> dataRows = [];
            for (int index = 0; index < rowData.length; index++) {
              dataRows.add(
                _buildTableRow(
                  rowData[index],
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
                  ...dataRows, // Data rows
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

        if (!isHeading) {
          if (cell == "Delivery Status" || cell == "Follow-Up Status") {
            content = Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Image.asset(
                  'assets/icons/filtericon.png',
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