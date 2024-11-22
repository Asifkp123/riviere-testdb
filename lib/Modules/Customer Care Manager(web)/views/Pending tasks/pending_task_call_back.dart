import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../widgets/widget_for_customer_care_manager.dart';

class PendingTaskCallBack extends StatelessWidget {
  const PendingTaskCallBack({super.key});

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
              "SL.No", "Region", "Route", "Customer Name",
              "Customer ID", "Phone Number", "Customer Message", "Date", "Time",
              "Forwarded By", "Remarks", "Called By", "Date", "Time",
              "Status"
            ];

            final rowData = [
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Called"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Pending"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Called"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Pending"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Pending"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Called"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Called"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Called"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Called"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Pending"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Pending"
              ],
              [
                "1", "Dubai", "106", "Kareem", "14526",
                "+971 2-8765432", "----------", "08/12/2024", "10:30 AM", "Rajesh Patel",
                "----------", "Rajesh Kumar", "12/11/2024", "11:00 AM",
                "Called"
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
        }
         else {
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
