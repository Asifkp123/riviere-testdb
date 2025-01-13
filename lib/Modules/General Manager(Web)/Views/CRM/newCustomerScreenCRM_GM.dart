import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Controllers/dashboardScreenControllerForGM.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';

class NewCustomerScreenCRMGM extends StatelessWidget {
  NewCustomerScreenCRMGM({super.key});

  List<String> allColumns = [
    'Region',
    'Route',
    'Agent Name',
    'Customer Name ',
    'Customer ID',
    'Mobile Number',
    'Service Day',
    'DSR Bottles',
    'Address',
    'Building Name',
    'Floor Number',
    'Room Number ',
    'Date Of Enquiry',
    'Follow Up date',
    '5 Gallon Water',
    'Mini Dispenser',
    'Customer Status',
  ];

  List<List<String>> allRows = [
    [
      'Aflah Shadil',
      'Residence Customer',
      'Aflah Shadil',
      '10265',
      '',
      '1485',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '',
      '1485',
      '',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      'Pending',
    ],
    [
      'Aflah Shadil',
      'Residence Customer',
      'Aflah Shadil',
      '10265',
      '',
      '1485',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '',
      '1485',
      '',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      'Pending',
    ],
    [
      'Aflah Shadil',
      'Residence Customer',
      'Aflah Shadil',
      '10265',
      '',
      '1485',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '',
      '1485',
      '',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      'Active',
    ],
    [
      'Aflah Shadil',
      'Residence Customer',
      'Aflah Shadil',
      '10265',
      '',
      '1485',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '',
      '1485',
      '',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      'Active',
    ],
    [
      'Aflah Shadil',
      'Residence Customer',
      'Aflah Shadil',
      '10265',
      '',
      '1485',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      '100',
      '',
      '1485',
      '',
      '30/09/2024',
      '10:30 AM',
      'Production Unit DXB',
      'Not Active',
    ],
  ];

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenControllerForGM>(context);
    return Scaffold(
      backgroundColor: whiteFFFF,
      body: SingleChildScrollView(
        child: Column(
          children: [
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Row(
                children: [
                  InkWell(
                    onTap: () {
                      provider.backToPreviousScreen();
                    },
                    child: Container(
                      padding: EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        border: Border.all(color: greyF4F5),
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            offset: Offset(0,
                                4), // Vertical and horizontal offset (depth-0, depth-100)
                            blurRadius: 8, // Blur radius (depth-100)
                            spreadRadius:
                                -1, // Spread radius (negative value -025)
                            color: Colors.black.withOpacity(
                                0.2), // Shadow color (adjust opacity for the black shade)
                          ),
                        ],
                      ),
                      child: Icon(
                        CupertinoIcons.back as IconData?,
                        size: 25,
                        color: black0000,
                      ),
                    ),
                  ),
                  sizedBoxWT25,
                  Text_Widget(
                    text: 'New Customers',
                    fontSize: font18,
                    fontweight: wt500,
                    color: black0000,
                  )
                ],
              ),
            ),
            Container(
              margin: EdgeInsets.symmetric(horizontal: 30, vertical: 10),
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: whiteEBEB)),
              child: Column(
                children: [
                  Row(
                    children: [
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(color: grey9B9B),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0,
                                      4), // Vertical and horizontal offset (depth-0, depth-100)
                                  blurRadius: 8, // Blur radius (depth-100)
                                  spreadRadius:
                                      -1, // Spread radius (negative value -025)
                                  color: Colors.black.withOpacity(
                                      0.2), // Shadow color (adjust opacity for the black shade)
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.selectedNewEnquiryDateGM(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedEnquiryDateGM != null
                                      ? "${value.selectedEnquiryDateGM!.day} - ${value.selectedEnquiryDateGM!.month} - ${value.selectedEnquiryDateGM!.year}"
                                      : "Enquiry Date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Consumer<MainProvider>(builder: (context, value, child) {
                        return Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(25),
                              border: Border.all(color: grey9B9B),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0,
                                      4), // Vertical and horizontal offset (depth-0, depth-100)
                                  blurRadius: 8, // Blur radius (depth-100)
                                  spreadRadius:
                                      -1, // Spread radius (negative value -025)
                                  color: Colors.black.withOpacity(
                                      0.2), // Shadow color (adjust opacity for the black shade)
                                ),
                              ],
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                IconButton(
                                    onPressed: () {
                                      value.selectedNewFollowUpDateGM(context);
                                    },
                                    icon: Icon(Icons.calendar_month,
                                        color: grey5454, size: 20.6)),
                                SizedBox(width: 8),
                                Text_Widget(
                                  text: value.selectedFollowUpDateGM != null
                                      ? "${value.selectedFollowUpDateGM!.day} - ${value.selectedFollowUpDateGM!.month} - ${value.selectedFollowUpDateGM!.year}"
                                      : "Follow Up Date",
                                  color: grey5454,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                )
                              ],
                            ),
                          ),
                        );
                      }),
                      sizedBoxWT12,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: grey9B9B),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0,
                                  4), // Vertical and horizontal offset (depth-0, depth-100)
                              blurRadius: 8, // Blur radius (depth-100)
                              spreadRadius:
                                  -1, // Spread radius (negative value -025)
                              color: Colors.black.withOpacity(
                                  0.2), // Shadow color (adjust opacity for the black shade)
                            ),
                          ],
                        ),
                        child: DropDownButton_Widget(
                          height: 35,
                          items: [
                            'Dubai',
                            'Ajman',
                            'Sharjah',
                            'Abu Dhabi',
                            'Al Ain'
                          ],
                          label: 'Select Region',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT12,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: grey9B9B),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0,
                                  4), // Vertical and horizontal offset (depth-0, depth-100)
                              blurRadius: 8, // Blur radius (depth-100)
                              spreadRadius:
                                  -1, // Spread radius (negative value -025)
                              color: Colors.black.withOpacity(
                                  0.2), // Shadow color (adjust opacity for the black shade)
                            ),
                          ],
                        ),
                        child: DropDownButton_Widget(
                          height: 35,
                          items: [
                            '102',
                            '104',
                            '106',
                            '206',
                          ],
                          label: 'Select Route',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT58,
                      Expanded(
                          child: Container(
                        height: 37.8,
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(25),
                          border: Border.all(color: grey9B9B),
                          boxShadow: [
                            BoxShadow(
                              offset: Offset(0,
                                  4), // Vertical and horizontal offset (depth-0, depth-100)
                              blurRadius: 8, // Blur radius (depth-100)
                              spreadRadius:
                                  -1, // Spread radius (negative value -025)
                              color: Colors.black.withOpacity(
                                  0.2), // Shadow color (adjust opacity for the black shade)
                            ),
                          ],
                        ),
                        child: DropDownButton_Widget(
                          height: 35,
                          items: [
                            'Active',
                            'Not Active',
                            'Pending',
                          ],
                          label: 'Status',
                          textColor: black0000,
                        ),
                      )),
                      sizedBoxWT58,
                      Expanded(
                        child: Container(
                          width: 154,
                          padding: EdgeInsets.symmetric(
                            vertical: 9.5,
                          ),
                          margin: EdgeInsets.symmetric(horizontal: 8),
                          decoration: BoxDecoration(
                            color: blue3F9D, // Background color
                            borderRadius:
                                BorderRadius.circular(28), // Rounded corners
                            boxShadow: [
                              BoxShadow(
                                offset: Offset(0,
                                    4), // Vertical and horizontal offset (depth-0, depth-100)
                                blurRadius: 8, // Blur radius (depth-100)
                                spreadRadius:
                                    -1, // Spread radius (negative value -025)
                                color: Colors.black.withOpacity(
                                    0.2), // Shadow color (adjust opacity for the black shade)
                              ),
                            ],
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.search_outlined,
                                  color: whiteFFFF), // Location icon
                              SizedBox(width: 8),
                              Text_Widget(
                                text: 'Search',
                                fontSize: font14,
                                color: whiteFFFF,
                              )
                            ],
                          ),
                        ),
                      ),
                      sizedBoxWT40,
                      CircleAvatar(
                        backgroundColor: blue3F9D,
                        radius: 22,
                        child: IconButton(
                            onPressed: () {},
                            icon: Icon(
                              CupertinoIcons.restart,
                              color: whiteFFFF,
                            )),
                      )
                    ],
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 32),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            height: 37.8,
                            decoration: BoxDecoration(
                              color: transparent,
                              borderRadius: BorderRadius.circular(25),
                              boxShadow: [
                                BoxShadow(
                                  offset: Offset(0,
                                      4), // Vertical and horizontal offset (depth-0, depth-100)
                                  blurRadius: 8, // Blur radius (depth-100)
                                  spreadRadius:
                                      -1, // Spread radius (negative value -025)
                                  color: Colors.black.withOpacity(
                                      0.2), // Shadow color (adjust opacity for the black shade)
                                ),
                              ],
                            ),
                            child: SearchBar_Widget(
                              borderColor: grey9B9B,
                              borderRadius: 25,
                              label: 'Search Customer Name , Id',
                              length: 524,
                            ),
                          ),
                        ),
                        Expanded(child: sizedBoxWT10)
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          decoration: BoxDecoration(
                              color: blueDAEE,
                              borderRadius: BorderRadius.circular(8)),
                          child: Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: 'Total Enquiries',
                                  fontSize: 10,
                                  color: grey5454,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                                Text_Widget(
                                  text: "200",
                                  textOverflow: TextOverflow.ellipsis,
                                  fontSize: font16,
                                  color: blue3F9D,
                                  fontweight: wt700,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT16,
                      Expanded(
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          decoration: BoxDecoration(
                              color: blueDAEE,
                              borderRadius: BorderRadius.circular(8)),
                          child: Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: 'Active ',
                                  fontSize: 10,
                                  color: grey5454,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                                Text_Widget(
                                  text: "150",
                                  textOverflow: TextOverflow.ellipsis,
                                  fontSize: font16,
                                  color: blue3F9D,
                                  fontweight: wt700,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT16,
                      Expanded(
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          decoration: BoxDecoration(
                              color: blueDAEE,
                              borderRadius: BorderRadius.circular(8)),
                          child: Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: 'Pending',
                                  fontSize: 10,
                                  color: grey5454,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                                Text_Widget(
                                  text: "40",
                                  textOverflow: TextOverflow.ellipsis,
                                  fontSize: font16,
                                  color: blue3F9D,
                                  fontweight: wt700,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT16,
                      Expanded(
                        child: Container(
                          padding:
                              EdgeInsets.symmetric(vertical: 8, horizontal: 16),
                          decoration: BoxDecoration(
                              color: blueDAEE,
                              borderRadius: BorderRadius.circular(8)),
                          child: Flexible(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: 'Not Active',
                                  fontSize: 10,
                                  color: grey5454,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                                Text_Widget(
                                  text: "10",
                                  textOverflow: TextOverflow.ellipsis,
                                  fontSize: font16,
                                  color: blue3F9D,
                                  fontweight: wt700,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                      sizedBoxWT16,
                      ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: blue3F9D,
                          fixedSize: Size(200, 57),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Image.asset(
                              'assets/icons/downloadicon.png',
                              width: 24.0,
                              height: 24.0,
                            ),
                            sizedBoxWT8,
                            Text_Widget(
                              text: 'Download',
                              fontSize: font16,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                          ],
                        ),
                      )
                    ],
                  ),

                  Padding(
                    padding: const EdgeInsets.only(top: 16),
                    child: _buildDataTable(allColumns, allRows, context),
                  ),
                  // Pagination
                  Padding(
                    padding: const EdgeInsets.all(16),
                    child: _buildPagination(),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataTable(
      List<String> columns, List<List<String>> rows, BuildContext context) {
    final double tableWidth = MediaQuery.of(context).size.width * 2;

    return SizedBox(
      width: double.infinity,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(minWidth: tableWidth),
          child: Theme(
            data: Theme.of(context).copyWith(
              dataTableTheme: DataTableThemeData(
                headingTextStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: black0000,
                  ),
                ),
                dataTextStyle: const TextStyle(fontSize: 14),
                horizontalMargin: 12,
                columnSpacing: 20,
                dividerThickness: 0.5,
                headingRowColor: MaterialStateProperty.all(blueF3FF),
              ),
            ),
            child: DataTable(
              border: TableBorder.all(
                color: Colors.white,
                width: 1.5,
              ),
              decoration: const BoxDecoration(
                color: Colors.white,
              ),
              columns: [
                const DataColumn(
                  label: Text(
                    'SL',
                    style: TextStyle(
                        color: black0000,
                        fontSize: 12,
                        fontWeight: FontWeight.w500),
                  ),
                ),
                ...columns.map((column) {
                  Widget label;
                  if (column == '5 Gallon Water' ||
                      column == 'Mini Dispenser' ||
                      column == 'Customer Status') {
                    label = Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(column,
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: black0000,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w500),
                            )),
                        sizedBoxWT10,
                        Icon(
                          Icons.filter_list,
                          color: black0000,
                          size: 20,
                        )
                        // Image.asset(
                        //   'assets/icons/sortIcon.png',
                        //   height: 16,
                        //   width: 16,
                        // ),
                      ],
                    );
                  } else {
                    label = Text(
                      column,
                      style: const TextStyle(
                          color: black0000,
                          fontSize: 12,
                          fontWeight: FontWeight.w500),
                    );
                  }
                  return DataColumn(label: label);
                }),
              ],
              rows: List.generate(
                rows.length,
                (index) {
                  return DataRow(
                    color: MaterialStateProperty.all(
                      index.isEven ? Colors.white : whiteF5F5,
                    ),
                    cells: [
                      DataCell(Text('${index + 1}',
                          style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                color: Color(0xFF545454),
                                fontSize: 12,
                                fontWeight: FontWeight.w600),
                          ))),
                      ...rows[index].asMap().entries.map((entry) {
                        int colIndex = entry.key;
                        String cell = entry.value;

                        // Conditional rendering for "Edit" and "Status" columns
                        if (columns[colIndex] == "Edit") {
                          return DataCell(
                            Center(
                              child: InkWell(
                                onTap: () {
                                  // Add your edit logic here
                                },
                                child: Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 20, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: blue8ED0,
                                    borderRadius: BorderRadius.circular(5),
                                  ),
                                  child: Text_Widget(
                                    text: 'Edit',
                                    fontSize: font12,
                                    fontweight: wt600,
                                    color: whiteFFFF,
                                  ),
                                ),
                              ),
                            ),
                          );
                        } else if (columns[colIndex] == "Status") {
                          Color containerColor;
                          String statusText = cell;
                          Color textColor = black0000;

                          if (statusText == "Not Active") {
                            containerColor = redCBC8;
                            textColor = black1111;
                          } else if (statusText == "Active") {
                            containerColor = greenFFC7;
                          } else if (statusText == "Pending") {
                            containerColor = blueEDFF;
                          } else {
                            containerColor = Colors.grey;
                          }

                          return DataCell(
                            Center(
                              child: Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 20, vertical: 2),
                                decoration: BoxDecoration(
                                  color: containerColor,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: Text_Widget(
                                  text: statusText,
                                  fontSize: font12,
                                  fontweight: wt600,
                                  color: textColor,
                                ),
                              ),
                            ),
                          );
                        } else {
                          return DataCell(Text(cell,
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                    color: Color(0xFF545454),
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600),
                              )));
                        }
                      }),
                    ],
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildPagination() {
    return Container(
      decoration: const BoxDecoration(
        color: whiteFFFF,
        boxShadow: [
          BoxShadow(
            color: Color(0x1F000000),
            offset: Offset(0, -1),
            blurRadius: 16.6,
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          IconButton(
            icon: const Icon(Icons.chevron_left),
            onPressed: () {},
            color: Colors.grey,
          ),
          for (int i = 1; i <= 5; i++)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: TextButton(
                onPressed: () {},
                child: Text(
                  '$i',
                  style: TextStyle(
                    color: i == 1 ? const Color(0xFF3F9DE0) : Colors.grey,
                  ),
                ),
              ),
            ),
          const Text('...', style: TextStyle(color: Colors.grey)),
          TextButton(
            onPressed: () {},
            child: const Text('35', style: TextStyle(color: Colors.grey)),
          ),
          IconButton(
            icon: const Icon(Icons.chevron_right),
            onPressed: () {},
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}
