import 'package:flutter/material.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/views/vehicleStatusScreen/vehicleStatus_Screen.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';

import '../../Constants/fontSize.dart';
import '../../Constants/fontWeights.dart';
import '../../Constants/myColors.dart';
import '../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../Widgets/calendarWidgets/rightCalendarTextfield_Widget.dart';
import '../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../Widgets/textWidget/texts_Widget.dart';
//import '../Salesman/views/vehicleStatusScreen/vehicleStatusScreen.dart';

class InventoryScreen extends StatelessWidget {
  const InventoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Inventory',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Expanded(
                  child: Container(
                      padding: const EdgeInsets.only(left: 12, top: 2),
                      height: height / 17.5,
                      width: width / 2.2,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_month_outlined,
                            color: blue3F9D,
                            size: 15,
                          ),
                          Text_Widget(
                            text: ' From Date',
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: grey8181,
                          )
                        ],
                      )),
                ),
                SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Container(
                      padding: const EdgeInsets.only(left: 12, top: 2),
                      height: height / 17.5,
                      width: width / 2.2,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(14),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          Icon(
                            Icons.calendar_month_outlined,
                            color: blue3F9D,
                            size: 15,
                          ),
                          Text_Widget(
                            text: ' To Date',
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: grey8181,
                          )
                        ],
                      )),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: whiteFFFF,
                    ),
                    child: Text_Widget(text: 'All', fontSize: font12),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: whiteFFFF,
                      ),
                      child: Center(
                          child: Text_Widget(text: 'Route', fontSize: font12)),
                    ),
                  ),
                  SizedBox(
                    width: 8,
                  ),
                  Expanded(
                    child: Container(
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: const BoxDecoration(
                        borderRadius: BorderRadius.all(Radius.circular(8)),
                        color: whiteFFFF,
                      ),
                      child: Center(
                          child:
                              Text_Widget(text: 'Warehouse', fontSize: font12)),
                    ),
                  )
                ],
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Container(
                    height: height / 20.4,
                    width: width / 2.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                    ),
                    child: const DropDownButton_Widget(
                      label: "Route", fontSize: 14,
                      textColor: black0000,
                      fontWeight: FontWeight.w500,
                      items: ['Route 103', 'B', 'C'],
                      // hint:'Rainbow Water LLC' ,
                    ),
                  ),
                ),
                SizedBox(
                  width: 8,
                ),
                Expanded(
                  child: Container(
                    height: height / 20.4,
                    width: width / 2.2,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6),
                      color: whiteFFFF,
                    ),
                    child: const DropDownButton_Widget(
                      label: "Filled 5 Gallon", fontSize: 14,
                      textColor: black0000,
                      fontWeight: FontWeight.w500,
                      items: ['Filled 5 Gallon Bottle ', 'B', 'C'],
                      // hint:'Rainbow Water LLC' ,
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: IconTextButton_Widget(
                  image: 'assets/icons/search_Icon.png',
                  label: 'Search',
                  borderRadius: 8,
                  backgroundColor: blue3F9D,
                  width: width / 1.1,
                  onPressed: () {}),
            ),
            const Divider(
              color: whiteE6E6,
              thickness: 1,
            ),
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width: width / 2.25,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: blueEDFF,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: 'Opening Balance',
                          fontSize: font10,
                          fontweight: wt500,
                        ),
                        Text_Widget(
                          text: '150',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: width / 2.25,
                    padding:
                        const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.all(Radius.circular(8)),
                      color: blueEDFF,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: 'Closing Balance',
                          fontSize: font10,
                          fontweight: wt500,
                        ),
                        Text_Widget(
                          text: '80',
                          fontSize: font14,
                          fontweight: wt500,
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
            DataTable(
              dividerThickness: 0,
              columnSpacing: 53,
              border: TableBorder.all(
                color: whiteF7F7,
              ),
              columns: [
                DataColumn(
                  label: Text_Widget(
                    text: 'Date',
                    fontSize: font16,
                    fontweight: wt500,
                    color: whiteFFFF,
                  ),
                ),
                DataColumn(
                  label: Text_Widget(
                    text: 'Time',
                    fontSize: font16,
                    fontweight: wt500,
                    color: whiteFFFF,
                  ),
                ),
                DataColumn(
                  label: Text_Widget(
                    text: 'Particular',
                    fontSize: font16,
                    fontweight: wt500,
                    color: whiteFFFF,
                  ),
                ),
              ],
              rows: [
                DataRow(cells: [
                  DataCell(
                    Text_Widget(
                      text: '30/09/2024',
                      fontSize: font14,
                    ),
                  ),
                  DataCell(Text_Widget(
                    text: '10:30 AM',
                    fontSize: font14,
                  )),
                  DataCell(Text_Widget(
                    text: 'Route 102',
                    fontSize: font14,
                  )),
                ]),
                DataRow(cells: [
                  DataCell(Text_Widget(
                    text: '30/09/2024',
                    fontSize: font14,
                  )),
                  DataCell(Text_Widget(
                    text: '12:30 PM',
                    fontSize: font14,
                  )),
                  DataCell(Text_Widget(
                    text: 'Route 104',
                    fontSize: font14,
                  )),
                ]),
                DataRow(cells: [
                  DataCell(Text_Widget(
                    text: '29/09/2024',
                    fontSize: font14,
                  )),
                  DataCell(Text_Widget(
                    text: '11:30 AM',
                    fontSize: font14,
                  )),
                  DataCell(Text_Widget(
                    text: 'Route 156',
                    fontSize: font14,
                  )),
                ]),
              ],
              headingRowColor: WidgetStateProperty.resolveWith(
                (states) => blue8ED0,
              ),
              dataRowColor: WidgetStateProperty.resolveWith(
                (states) => whiteFFFF,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
