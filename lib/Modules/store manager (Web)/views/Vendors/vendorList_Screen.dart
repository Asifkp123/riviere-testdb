import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/store_manager_web_controller.dart';

class VendorsListScreen extends StatelessWidget {
  const VendorsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    List<String> allColumns = [
      'Name',
      'Description',
    ];

    return Scaffold(
      body: Column(
        children: [
          Container(
            padding: EdgeInsets.symmetric(vertical: 10,horizontal: 10),
            width: width,
            height: 100,
            decoration: const BoxDecoration(
              color: clFFFFFF
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Consumer<StoreManagerWebProvider>(
                  builder: (context,storeManPro,_) {
                    return InkWell(
                      onTap: (){
                        storeManPro.clearVendors();
                        showDialog(
                          context: context,
                          builder: (context) => const CreateVendorDialog(),
                        );
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(vertical: 11,horizontal: 16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: blue3F9D,
                        ),
                        child: Text("Add Vendor",
                        style: GoogleFonts.poppins(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: clFFFFFF
                        ),),
                      ),
                    );
                  }
                ),
              ],
            ),
          ),
          _buildDataTable(allColumns,context),
        ],
      ),
    );
  }
}
Widget _buildDataTable(List<String> columns,BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  final double tableWidth = MediaQuery.of(context).size.width -200;

  return SizedBox(
    height: height * 0.55,
    child: SingleChildScrollView(
      scrollDirection: Axis.vertical,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: ConstrainedBox(
          constraints: BoxConstraints(
            minWidth: width/1.2,
            minHeight: height * 0.55,
          ),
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
                columnSpacing: 2,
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
                  label: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: Text(
                      column,
                      style: const TextStyle(
                          color: black1111,
                          fontSize: 14,
                          fontWeight: FontWeight.w600),
                    ),
                  ),
                )),
              ], rows: [],
              // rows: List.generate(
              //   0,
              //       (index) {
              //
              //     final currentRow = 0;
              //     final rowLength = 0;
              //
              //
              //     return DataRow(
              //       color: MaterialStateProperty.all(
              //         // serialNumber > 0
              //         //     ? (serialNumber.isOdd ? Colors.white : whiteF5F5)
              //         //     : (index.isEven ? Colors.white : whiteF5F5),
              //       // ),
              //       cells: [
              //         DataCell(Text(
              //           isAllSection ? (index + 1).toString() : (isFirstRowOfGroup ? serialNumber.toString() : ''),
              //           style: const TextStyle(
              //               color: Color(0xFF545454),
              //               fontSize: 14,
              //               fontWeight: FontWeight.w600),
              //         )),
              //         ...List.generate(columns.length, (colIndex) {
              //           String cellValue = '';
              //
              //           if (colIndex == 0) {
              //             cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 0 ? currentRow[0] : '';
              //
              //           } else if (colIndex == 1) {
              //             cellValue = (isAllSection || isFirstRowOfGroup) && rowLength > 1 ? currentRow[1] : '';
              //
              //           } else if (colIndex < rowLength) {
              //             cellValue = currentRow[colIndex];
              //
              //           } else {
              //             print('Debug: Column $colIndex - No data available (colIndex >= rowLength)');
              //           }
              //
              //           return DataCell(Text(
              //             cellValue,
              //             style: const TextStyle(
              //                 color: Color(0xFF545454),
              //                 fontSize: 14,
              //                 fontWeight: FontWeight.w600),
              //           ));
              //         }),
              //       ],
              //     );
              //   },
              // ),
            ),
          ),
        ),
      ),
    ),
  );

}



class CreateVendorDialog extends StatelessWidget {
  const CreateVendorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: Colors.white,
      insetPadding: const EdgeInsets.symmetric(horizontal: 24),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      contentPadding: const EdgeInsets.all(16),
      content: SizedBox(
        width: 450,
        height: 320,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Appbar title
            Text(
              'Add Vendor',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 5),

            // Vendor Name Field
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Text(
                    '   Vendor Name',
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w400),
                  ),
                  const Text(' *', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Consumer<StoreManagerWebProvider>(
              builder: (context,storeManWebPro,_) {
                return TextField(
                  controller: storeManWebPro.vendorNameController,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(8)),
                    hintText: 'Vendor Name',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              }
            ),

            const SizedBox(height: 15),

            // Description Field
            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Text(
                    '   Description',
                    style: GoogleFonts.poppins(
                        fontSize: 12,
                        color: Colors.grey[700],
                        fontWeight: FontWeight.w400),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),
            Consumer<StoreManagerWebProvider>(
                builder: (context,storeManWebPro,_) {
                return TextField(
                  controller: storeManWebPro.vendorDescriptionController,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: Colors.black,
                    fontWeight: FontWeight.w500,
                  ),
                  minLines: 3,
                  maxLines: 5,
                  decoration: InputDecoration(
                    filled: true,
                    fillColor: Colors.grey[200],
                    border: OutlineInputBorder(
                        borderSide: BorderSide.none,
                        borderRadius: BorderRadius.circular(8)),
                    hintText: 'Description',
                    hintStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      color: Colors.grey,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                );
              }
            ),

            const Spacer(),

            Row(
              children: [
                Consumer<StoreManagerWebProvider>(
                  builder: (context1,storeManWebPro,_) {
                    return Expanded(
                      child: storeManWebPro.isLoadingAddVendor
                          ? const Center(
                        child: SizedBox(
                            height: 24,width: 24,
                            child: CircularProgressIndicator(color: blue3F9D)),
                      )
                          :  PrimaryButton_Widget(
                        text: 'Save',
                        onPressed: () {
                          if (storeManWebPro.vendorNameController.text =='') {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                content: Text_Widget(text: "Please Enter Vendor Name",fontSize: 14,color: whiteFFFF,fontweight: FontWeight.w400,),
                                backgroundColor: Colors.red,
                              ),
                            );
                            return;
                          }
                          storeManWebPro.addVendors(context);


                        },

                      ),
                    );
                  }
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
