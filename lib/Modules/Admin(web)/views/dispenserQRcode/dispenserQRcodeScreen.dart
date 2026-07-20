import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/Widgets/custom_autocomplete_search.dart';
import '../../controllers/admin_controllers.dart';
import '../../controllers/admin_web_controller.dart';

class DispenserQRCodeScreen extends StatelessWidget {
   DispenserQRCodeScreen({super.key});
  List<String> allColumns = [
    'QR Code Count',
    'Date',
  ];
   List<List<String>> allRows = [
     ['5', '12/08/2024'],
     ['4', '12/08/2024'],
     ['8', '12/08/2024'],
     ['10', '12/08/2024'],
     ['30', '12/08/2024'],
     ['10', '12/08/2024'],
     ['20', '12/08/2024'],
     ['30', '12/08/2024'],
     ['10', '12/08/2024'],
   ];

   Widget _buildDataTable(
       List<String> columns, List<List<String>> rows, BuildContext context) {
     var width = MediaQuery.of(context).size.width*0.75;

     // Calculate total for the first column (QR Code Count)
     int totalQrCodeCount = rows.fold(0, (sum, row) => sum + int.parse(row[0]));

     return SizedBox(
       width: double.infinity,
       child: SingleChildScrollView(
         scrollDirection: Axis.horizontal,
         child: ConstrainedBox(
           constraints: BoxConstraints(minWidth: width),
           child: Theme(
             data: Theme.of(context).copyWith(
               dataTableTheme: DataTableThemeData(
                 headingTextStyle: const TextStyle(
                   fontSize: 14,
                   fontWeight: FontWeight.w500,
                   color: Colors.white,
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
                         color: black1111,
                         fontSize: 14,
                         fontWeight: FontWeight.w600),
                   ),
                 ),
                 ...columns.map((column) => DataColumn(
                   label: Text(
                     column,
                     style: const TextStyle(
                         color: black1111,
                         fontSize: 14,
                         fontWeight: FontWeight.w600),
                   ),
                 )),
               ],
               rows: [
                 ...List.generate(
                   rows.length,
                       (index) => DataRow(
                     color: MaterialStateProperty.all(
                       index.isEven ? Colors.white : whiteF5F5,
                     ),
                     cells: [
                       DataCell(Text(
                         '${index + 1}',
                         style: const TextStyle(
                             color: Color(0xFF545454),
                             fontSize: 14,
                             fontWeight: FontWeight.w600),
                       )),
                       ...rows[index].map((cell) => DataCell(Text(
                         cell,
                         style: const TextStyle(
                             color: Color(0xFF545454),
                             fontSize: 14,
                             fontWeight: FontWeight.w600),
                       ))),
                     ],
                   ),
                 ),
                 // Adding Total Row (Without SL Column)
                 DataRow(
                   color: MaterialStateProperty.all(Colors.grey[300]),
                   cells: [
                     DataCell(Text(
                       "Total",
                       style: const TextStyle(
                           color: Colors.black,
                           fontSize: 14,
                           fontWeight: FontWeight.bold),
                     )),
                     DataCell(Text(
                       totalQrCodeCount.toString(),
                       style: const TextStyle(
                           color: Colors.black,
                           fontSize: 14,
                           fontWeight: FontWeight.bold),
                     )),
                     const DataCell(Text("Ajman",style: const TextStyle(
                         color: Colors.black,
                         fontSize: 14,
                         fontWeight: FontWeight.bold)), // Placeholder for Date column
                     )],
                 ),
               ],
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

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<AdminProviderTwo>(context);
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(12),
                topRight: Radius.circular(12),
              ),
            ),
            child: Consumer<AdminWebProvider>(
              builder: (context, filterProvider, child) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Container(
                      padding:
                      EdgeInsets.symmetric(vertical: 12, horizontal: 8),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 2,
                            offset: const Offset(
                                0, 4), // changes position of shadow
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: "Dispenser QR Code",
                            fontSize: 22,
                            fontweight: wt500,
                          ),
                          InkWell(
                            onTap: () {
                              callNext(generateQRcodeScreen(), context);
                            },
                            child: Container(
                              padding: EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 30),
                              decoration: BoxDecoration(
                                  color: blue3F9D,
                                  borderRadius: BorderRadius.circular(27)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    'assets/web/adminImages/qr_code.png',
                                    scale: 4,
                                    color: whiteFFFF,
                                  ),
                                  sizedBoxWT5,
                                  Text_Widget(
                                    text: 'Generate QR',
                                    fontSize: 15,
                                    fontweight: FontWeight.w500,
                                    color: whiteF4F4,
                                  )
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16.0),
                      child: Row(
                        children: [
                          Expanded(
                            flex: 14,
                            child: Row(
                              children: [
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectFromDate(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors
                                            .white, // Replace with your actual color
                                        border: Border.all(
                                            color: Colors
                                                .grey), // Replace with your actual color
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: grey5454,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider
                                                .formattedSelectedFromDate,
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),
                                Expanded(
                                  flex: 1,
                                  child: InkWell(
                                    onTap: () {
                                      homeProvider.selectToDate(context);
                                    },
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: Colors
                                            .white, // Replace with your actual color
                                        border: Border.all(
                                            color: Colors
                                                .grey), // Replace with your actual color
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                        MainAxisAlignment.center,
                                        children: [
                                          Icon(
                                            Icons.calendar_month,
                                            color: grey5454,
                                            size: 24,
                                          ),
                                          SizedBox(width: 5),
                                          Text(
                                            homeProvider
                                                .formattedSelectedToDate,
                                            style: TextStyle(
                                              fontSize: 15,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                                SizedBox(width: 16.0),

                                Expanded(
                                    flex: 1,
                                    child: CustomAutocomplete(
                                      showTitle: false,
                                      title: "",
                                      hintText: "Select Region",
                                      options: const [
                                                'All',
                                                'Dubai',
                                                'Sharjah',
                                                'Al Ain',
                                                'Ajman',
                                                'Abu Dhabi'
                                      ],
                                      onSelected: (String selection) {},
                                      borderRadius: 30,
                                      borderColor: grey,
                                    )),
                                SizedBox(width: 16.0),
                                Expanded(
                                    flex: 1,
                                    child: CustomAutocomplete(
                                      showTitle: false,
                                      title: "",
                                      hintText: "Select Route",
                                      options: const [
                                        '101',
                                        '102',
                                        '103',
                                        '104',
                                        '105',
                                        '106'
                                      ],
                                      onSelected: (String selection) {},
                                      borderRadius: 30,
                                      borderColor: grey,
                                    )),
                                SizedBox(width: 16.0),
                                Expanded(
                                    flex: 1,
                                    child: CustomAutocomplete(
                                      showTitle: false,
                                      title: "",
                                      hintText: "Select Product",
                                      options: const [
                                        'All',
                                        'Five Gallon Bottle',
                                        '220 ml x 1 Carton',
                                        '330 ml x 24 Pcs',
                                        '500 ml x 24 Pcs',
                                        '1.5 Ltr x 12 Pcs',
                                        'Hot & Cool Dispenser',
                                        'Bottle Rack',
                                        'Manual Pump',
                                        'Tissue 1 x 5 150 Douple Ply',
                                        'Mini Water Dispenser'
                                      ],
                                      onSelected: (String selection) {},
                                      borderRadius: 30,
                                      borderColor: grey,
                                    )),

                              ],
                            ),
                          ),

                          SizedBox(width: 10.0),
                          // Expanded(flex: 2, child: SizedBox()),
                          Row(
                            children: [
                              Container(
                                padding: EdgeInsets.symmetric(
                                    vertical: 12, horizontal: 15),
                                decoration: BoxDecoration(
                                    color: blue3F9D,
                                    borderRadius: BorderRadius.circular(27)),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.search,
                                      color: whiteFFFF,
                                    ),
                                    sizedBoxWT5,
                                    Text_Widget(
                                      text: 'Search',
                                      fontSize: 15,
                                      fontweight: FontWeight.w500,
                                      color: whiteF4F4,
                                    )
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10.0),
                              Container(
                                  height: 50,
                                  width: 50,
                                  padding: EdgeInsets.all(10),
                                  decoration: BoxDecoration(
                                    border: Border.all(color: grey),
                                    shape: BoxShape.circle,
                                  ),
                                  child: Center(
                                    child: Icon(
                                      Icons.replay,
                                      size: 30,
                                      color: black0000,
                                    ),
                                  )),
                            ],
                          ),
                          sizedBoxWT10,
                          Container(
                            padding: EdgeInsets.symmetric(
                                vertical: 12, horizontal: 30),
                            decoration: BoxDecoration(
                                color: blue3F9D,
                                borderRadius: BorderRadius.circular(27)),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Image.asset(
                                  'assets/icons/excel.png',
                                  scale: 4,
                                  color: whiteFFFF,
                                ),
                                sizedBoxWT5,
                                Text_Widget(
                                  text: 'Download',
                                  fontSize: 15,
                                  fontweight: FontWeight.w500,
                                  color: whiteF4F4,
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT10,

                    // Data Table
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child:_buildDataTable(allColumns, allRows, context)
                    ),
                    // Pagination
                    Padding(
                      padding: const EdgeInsets.all(16),
                      child: _buildPagination(),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }



}

class generateQRcodeScreen extends StatelessWidget {
  generateQRcodeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Consumer<AdminProvider>(builder: (context2, addBuilding, child) {
      return Scaffold(
        backgroundColor: whiteFFFF,
        body: Column(
          mainAxisAlignment: MainAxisAlignment.center,

          children: [
            Row(
              children: [
                Center(
                  child: Container(
                    width: 415,
                    height: 250,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1), // Shadow color
                          spreadRadius: 2, // Spread radius
                          blurRadius: 5, // Blur radius
                          offset: Offset(0, 1), // Changes the position of the shadow
                        ),
                      ],
                    ),
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        Appbar_Widget(
                          title: 'Dispenser QR Code',
                          fontSize: 22,
                          fontWeight: wt600,
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text_Widget(
                                  text: '   Number of QR Codes',
                                  fontSize: 12,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              ),
                              sizedBoxHT5,
                              Container(
                                child: TextField(
                                  decoration: InputDecoration(
                                    filled: true,
                                    fillColor: greyEBEB,
                                    border: OutlineInputBorder(
                                        borderSide: BorderSide.none,
                                        borderRadius: BorderRadius.circular(8)),
                                    hintText: '1',
                                    hintStyle: TextStyle(color: grey9B9B)
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT20,
                        Row(
                          children: [
                            Expanded(
                              child:
                              PrimaryButton_Widget(
                                text: 'Generate',
                                onPressed: () {

                                },
                              ),

                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
                Center(
                  child: Container(
                    width: 415,
                    height: 250,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: whiteFFFF,
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.1), // Shadow color
                          spreadRadius: 2, // Spread radius
                          blurRadius: 5, // Blur radius
                          offset: Offset(0, 1), // Changes the position of the shadow
                        ),
                      ],
                    ),
                    padding: EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,

                      children: [
                        Appbar_Widget(
                          title: 'Dispenser QR Code',
                          fontSize: 22,
                          fontWeight: wt600,
                        ),
                        sizedBoxHT10,
                        Expanded(
                          child: Column(
                            children: [
                              Align(
                                alignment: Alignment.centerLeft,
                                child: Text_Widget(
                                  text: '   Number of QR Codes',
                                  fontSize: 12,
                                  fontweight: wt400,
                                  color: grey5454,
                                ),
                              ),
                              sizedBoxHT5,
                              Container(
                                child: TextField(
                                  decoration: InputDecoration(
                                      filled: true,
                                      fillColor: greyEBEB,
                                      border: OutlineInputBorder(
                                          borderSide: BorderSide.none,
                                          borderRadius: BorderRadius.circular(8)),
                                      hintText: '1',
                                      hintStyle: TextStyle(color: grey9B9B)
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT20,
                        Row(
                          children: [
                            Expanded(
                              child:
                              PrimaryButton_Widget(
                                text: 'Generate',
                                onPressed: () {

                                },
                              ),

                            )
                          ],
                        )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      );
    }
    );
  }
}
