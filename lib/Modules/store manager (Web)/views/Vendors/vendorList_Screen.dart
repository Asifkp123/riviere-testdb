import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../Controllers/store_manager_web_controller.dart';
import '../../modal/vendorModel.dart';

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
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 10),
            width: width,
            height: 100,
            decoration: const BoxDecoration(color: clFFFFFF),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Consumer<StoreManagerWebProvider>(
                    builder: (context, storeManPro, _) {
                  return InkWell(
                    onTap: () {
                      storeManPro.clearVendors();
                      showDialog(
                        context: context,
                        builder: (context) => CreateVendorDialog(
                          from: 'add',
                          editedId: '',
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          vertical: 11, horizontal: 16),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        color: blue3F9D,
                      ),
                      child: Text(
                        "Add Vendor",
                        style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                            color: clFFFFFF),
                      ),
                    ),
                  );
                }),
              ],
            ),
          ),
          _buildDataTable(allColumns, context),
        ],
      ),
    );
  }
}

Widget _buildDataTable(List<String> columns, BuildContext context) {
  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;
  final double tableWidth = MediaQuery.of(context).size.width - 200;

  return Expanded(
    child: SizedBox(
      // height: height * 0.55,
      child: SingleChildScrollView(
        scrollDirection: Axis.vertical,
        child: SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: ConstrainedBox(
            constraints: BoxConstraints(
              minWidth: width / 1.3,
              // minHeight: height * 0.55,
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
              child: Consumer<StoreManagerWebProvider>(
                  builder: (context, storeManPro, _) {
                if (storeManPro.isVendorsListLoader) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: CircularProgressIndicator(color: blue3F9D),
                    ),
                  );
                }

                if (storeManPro.vendorModelList.isEmpty) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.all(20.0),
                      child: Text(
                        'No vendors found',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w600,
                          color: Colors.grey,
                        ),
                      ),
                    ),
                  );
                }

                return DataTable(
                  border: TableBorder.all(
                    color: Colors.white,
                    width: 1.5,
                  ),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                  ),
                  dataRowMinHeight: 45,
                  dataRowMaxHeight: double.infinity,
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
                    const DataColumn(
                      label: Text(
                        '',
                        style: TextStyle(
                            color: black1111,
                            fontSize: 14,
                            fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                  rows: List.generate(
                    storeManPro.vendorModelList.length,
                    (index) {
                      final vendor = storeManPro.vendorModelList[index];
                      final serialNumber = index + 1;

                      return DataRow(
                        color: MaterialStateProperty.all(
                          serialNumber.isOdd ? Colors.white : whiteF5F5,
                        ),
                        cells: [
                          DataCell(
                            ConstrainedBox(
                              constraints: const BoxConstraints(
                                  minWidth: 40, maxWidth: 60),
                              child: Text(
                                serialNumber.toString(),
                                softWrap: true,
                                maxLines: null,
                                style: const TextStyle(
                                  color: Color(0xFF545454),
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 5),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                    minWidth: 120, maxWidth: 200),
                                child: Text(
                                  vendor.vendorName ?? '',
                                  softWrap: true,
                                  maxLines: null,
                                  style: const TextStyle(
                                    color: Color(0xFF545454),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Padding(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 5, vertical: 5),
                              child: ConstrainedBox(
                                constraints: const BoxConstraints(
                                    minWidth: 150, maxWidth: 300),
                                child: Text(
                                  vendor.description ?? "-",
                                  softWrap: true,
                                  maxLines: null,
                                  style: const TextStyle(
                                    color: Color(0xFF545454),
                                    fontSize: 14,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                            ),
                          ),
                          DataCell(
                            Padding(
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 10),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      storeManPro.fetchToEditVendor(vendor);
                                      showDialog(
                                        context: context,
                                        builder: (context) =>
                                            CreateVendorDialog(
                                          from: 'edit',
                                          editedId: vendor.id,
                                        ),
                                      );
                                    },
                                    child: Container(
                                      width: 80,
                                      height: 30,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: blueF3FF,
                                      ),
                                      child: const Center(
                                        child: Text(
                                          'Edit',
                                          style: TextStyle(
                                            color: black1111,
                                            fontSize: 14,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT15,
                                  InkWell(
                                    onTap: () {
                                      showDialog(
                                          context: context,
                                          builder: (context) =>
                                              DeleteVendorDialog(
                                                vendorId: vendor.id,
                                              ));
                                    },
                                    child: Container(
                                      width: 80,
                                      height: 30,
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 10),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(30),
                                        color: blueF3FF,
                                      ),
                                      child: const Center(
                                          child: Icon(
                                        Icons.delete_outline,
                                        color: cl000000,
                                        size: 23,
                                      )),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                );
              }),
            ),
          ),
        ),
      ),
    ),
  );
}

class CreateVendorDialog extends StatelessWidget {
  final String from;
  final String editedId;
  CreateVendorDialog({super.key, required this.from, required this.editedId});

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
              from == "edit" ? 'Edit Vendor' : 'Add Vendor',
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
                builder: (context, storeManWebPro, _) {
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
            }),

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
                builder: (context, storeManWebPro, _) {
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
            }),

            const Spacer(),

            Row(
              children: [
                Consumer<StoreManagerWebProvider>(
                    builder: (context1, storeManWebPro, _) {
                  return Expanded(
                    child: storeManWebPro.isLoadingAddVendor
                        ? const Center(
                            child: SizedBox(
                                height: 24,
                                width: 24,
                                child:
                                    CircularProgressIndicator(color: blue3F9D)),
                          )
                        : PrimaryButton_Widget(
                            text: 'Save',
                            onPressed: () {
                              if (storeManWebPro.vendorNameController.text ==
                                  '') {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text_Widget(
                                      text: "Please Enter Vendor Name",
                                      fontSize: 14,
                                      color: whiteFFFF,
                                      fontweight: FontWeight.w400,
                                    ),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                                return;
                              }
                              storeManWebPro.addVendors(
                                  context, from, editedId);
                            },
                          ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class DeleteVendorDialog extends StatelessWidget {
  final String vendorId;
  DeleteVendorDialog({super.key, required this.vendorId});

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
        width: 420,
        height: 140,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Appbar title
            Text(
              'Delete Vendor',
              style: GoogleFonts.poppins(
                fontSize: 22,
                fontWeight: FontWeight.w600,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 15),

            Align(
              alignment: Alignment.centerLeft,
              child: Row(
                children: [
                  Text(
                    "Are you sure you want to delete this vendor?",
                    style: GoogleFonts.poppins(
                        fontSize: 16,
                        color: cl000000,
                        fontWeight: FontWeight.w500),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5),

            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                      finish(context);
                    },
                    child: Container(
                      padding:
                          const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(30),
                          color: clFFFFFF,
                          border: Border.all(
                            color: Colors.red,
                          )),
                      child: Center(
                        child: Text("Cancel",
                            style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  color: cl000000,
                                  fontWeight: wt600,
                                  fontSize: 15),
                            )),
                      ),
                    ),
                  ),
                ),
                sizedBoxWT15,
                Consumer<StoreManagerWebProvider>(
                    builder: (context1, storeManWebPro, _) {
                  return Expanded(
                    child: InkWell(
                            onTap: () {
                              storeManWebPro.deleteVendor(vendorId, context);
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 10),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30),
                                color: Colors.red,
                              ),
                              child: Center(
                                child: Text("Delete",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          color: clFFFFFF,
                                          fontWeight: wt600,
                                          fontSize: 15),
                                    )),
                              ),
                            ),
                          ),
                  );
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
