import 'package:flutter/material.dart';
import 'package:flutter/cupertino.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Admin(web)/controllers/admin_controllers.dart';
import '../../../SalesManager/Widgets/CustomTabBar_ForRoute.dart';
import '../../../SalesManager/views/Routes/homeScreen/statistics_view_screen.dart';

class Staticview extends StatelessWidget {
  List<String> allDays = ['Route', 'Monday', 'Tuesday', 'Wednesday','Thursday','Friday','Saturday','Sunday'];
  List<List<String>> allRows = [
    ['01', '125','89', '90','80','90','80','89'],
    ['02', '60', '50', '20','50','80','90','89'],
    ['03', '40', '60', '85','50','40','80','89'],
    ['04', '89', '89', '89','89','89','89','89'],
    ['05', '89', '89', '89','89','89','89','89'],
    ['06', '89', '89', '89','89','89','89','89'],
    ['07', '89', '89', '89','89','89','89','89'],
    ['08', '89', '89', '89','89','89','89','89'],
    ['09', '89', '89', '89','89','89','89','89'],
    ['10', '89', '89', '89','89','89','89','89'],
    ['11', '89', '89', '89','89','89','89','89'],
    ['12', '89', '89', '89','89','89','89','89'],
  ];

  Staticview({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    double responsiveWidth = width * 0.7;
    return Consumer<AdminController>(
        builder: (context1,value,child) {
          return Scaffold(body:
          SingleChildScrollView(
            child: Column(
              children: [
                Padding(
                  padding:  EdgeInsets.symmetric(horizontal: 17,vertical: 12),
                  child: Container(
                    width: width,
                    height: height,
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: CupertinoColors.inactiveGray.withOpacity(0.34)
                        )
                    ),
                    child: Padding(
                      padding:  EdgeInsets.symmetric(horizontal: 12,vertical: 6),
                      child: SingleChildScrollView(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            sizedBoxHT15,
                            Row(
                              children: [
                                Text("Routes",
                                style: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  color: Colors.black,
                                  fontSize: font15,
                                ),
                                ),
                                SizedBox(width: responsiveWidth),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 5),
                                  decoration: BoxDecoration(
                                      color: blue3F9D, borderRadius: BorderRadius.circular(30)),
                                  child: Row(
                                    children: [
                                      const Icon(
                                        Icons.add_circle_outline_outlined,
                                        color: whiteFFFF,
                                        size: 16,
                                      ),
                                      sizedBoxWT5,
                                      Text_Widget(
                                        text: 'Create Route',
                                        fontSize: 14,
                                        fontweight: wt500,
                                        color: whiteFFFF,
                                      )
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT15,
                            _buildDataTable(allDays, allRows,context),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
          );
        }
    );
  }
}Widget _buildDataTable(List<String> columns, List<List<String>> rows, BuildContext context) {
  var width = MediaQuery.of(context).size.width;

  double reducedColumnWidth = width * 0.6 / columns.length;

  return DataTable(
    dividerThickness: 0,
    border: TableBorder.all(color: whiteF7F7),
    columns: List.generate(columns.length, (index) {
      return DataColumn(
        label: SizedBox(
          width: reducedColumnWidth, // Set reduced width for each column
          child: Text_Widget(
            text: columns[index],
            fontSize: font14,
          ),
        ),
      );
    }),
    rows: List.generate(rows.length, (index) {
      Color rowColor = index.isEven ? whiteFFFF : whiteF4F4;
      return DataRow(
        color: WidgetStateProperty.resolveWith((states) => rowColor),
        cells: rows[index].map((cellData) {
          return DataCell(
            GestureDetector(
              onTap: () {
                // callNext(const RouteDetailsScreen(), context);
              },
              child: Text_Widget(
                text: cellData,
                fontSize: font14,
              ),
            ),
          );
        }).toList(),
      );
    }),
    headingRowColor: WidgetStateProperty.resolveWith((states) => blue8ED0),
  );
}
