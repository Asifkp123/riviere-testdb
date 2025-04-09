import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/pagination_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/Controllers/home_screen_controller.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Salesman/pdfGenerate/invoicePdfForSalesMan.dart';
import '../../../Controllers/backup.dart';
import '../../../Controllers/home_screen_provider.dart';
import '../../../modalClass/modals.dart';

class CustomerNewServiceAgreementScreen extends StatelessWidget {
  final String? customerId;
  const CustomerNewServiceAgreementScreen({super.key, this.customerId});

  @override
  Widget build(BuildContext context) {
    final homeProvider = Provider.of<HomeScreenProviderForCC>(context);
    final extraProvider = Provider.of<CustomerCareWebProvider>(context);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 15;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (customerId == null)
          Row(
            children: [
              Expanded(
                flex: 14,
                child: Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(26.0),
                          color: whiteFFFF,
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withOpacity(0.1),
                              blurRadius: 10,
                              spreadRadius: 2,
                              offset: Offset(0, 1),
                            ),
                          ],
                        ),
                        child: TextField(
                          onChanged: (value) {
                            extraProvider.setSearchQuery(value);
                          },
                          decoration: InputDecoration(
                            contentPadding: EdgeInsets.symmetric(
                                horizontal: 27, vertical: 12),
                            prefixIcon: const Icon(
                              Icons.search,
                              color: grey9B9B,
                            ),
                            hintText: 'Search by name, ID, phone or salesman',
                            hintStyle: TextStyle(
                                color: grey9B9B,
                                fontSize: 15,
                                fontWeight: FontWeight.w400),
                            focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: grey9B9B),
                              borderRadius: BorderRadius.circular(26.0),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(color: grey9B9B),
                              borderRadius: BorderRadius.circular(26.0),
                            ),
                            border: OutlineInputBorder(
                              borderSide: BorderSide(color: grey9B9B),
                              borderRadius: BorderRadius.circular(26.0),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 16.0),
                    Expanded(
                      flex: 6,
                      child: SingleChildScrollView(
                        scrollDirection: Axis.horizontal,
                        child: Row(
                          children: [
                            InkWell(
                              onTap: () {
                                homeProvider.selectFromDate(context);
                              },
                              child: Container(
                                width: 160,
                                padding:
                                const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors
                                      .white, // Replace with your actual color
                                  border: Border.all(
                                      color: Colors
                                          .grey), // Replace with your actual color
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_month,
                                      color: grey5454,
                                      size: 24,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      homeProvider.formattedSelectedFromDate,
                                      style: TextStyle(
                                        fontSize: 15,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 16.0),
                            InkWell(
                              onTap: () {
                                homeProvider.selectToDate(context);
                              },
                              child: Container(
                                width: 160,
                                padding:
                                const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors
                                      .white, // Replace with your actual color
                                  border: Border.all(
                                      color: Colors
                                          .grey), // Replace with your actual color
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_month,
                                      color: grey5454,
                                      size: 24,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      homeProvider.formattedSelectedToDate,
                                      style: TextStyle(
                                        fontSize: 15,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 16.0),
                            InkWell(
                              onTap: () {
                                homeProvider.selectWeek(context);
                              },
                              child: Container(
                                width: 160,
                                padding:
                                const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: whiteFFFF,
                                  border: Border.all(color: grey9B9B),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_month,
                                      color: grey5454,
                                      size: 24,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      homeProvider.formattedSelectedWeek,
                                      style: TextStyle(fontSize: 15),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 16.0),
                            // Expanded(flex: 3, child: SizedBox()),
                            InkWell(
                              onTap: () {
                                homeProvider.selectMonth(context);
                              },
                              child: Container(
                                width: 160,
                                padding:
                                const EdgeInsets.symmetric(vertical: 12),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: Colors
                                      .white, // Replace with your actual color
                                  border: Border.all(
                                      color: Colors
                                          .grey), // Replace with your actual color
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Icon(
                                      Icons.calendar_month,
                                      color: grey5454,
                                      size: 24,
                                    ),
                                    SizedBox(width: 5),
                                    Text(
                                      homeProvider.formattedSelectedMonth,
                                      style: TextStyle(
                                        fontSize: 15,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            SizedBox(width: 16.0),
                            SizedBox(
                              width: 160,
                              child: DropdownButtonExample(
                                options: [
                                  'Selected Region',
                                  'All',
                                  'Dubai',
                                  'Sharjah',
                                  'Al Ain',
                                  'Ajman',
                                  'Abu Dhabi'
                                ],
                                initialValue: 'Selected Region',
                              ),
                            ),
                            SizedBox(width: 16.0),
                            SizedBox(
                              width: 160,
                              child: DropdownButtonExample(
                                options: [
                                  'Selected Rout',
                                  'All',
                                  'Rout 1',
                                  'Rout 2',
                                  'Rout 3'
                                ],
                                initialValue: 'Selected Rout',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              SizedBox(width: 16.0),
              // Expanded(flex: 2, child: SizedBox()),
              Row(
                children: [
                  Container(
                    width: 160,
                    padding: EdgeInsets.symmetric(vertical: 12),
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
                  const SizedBox(width: 16.0),
                  InkWell(
                    onTap: () {
                      extraProvider.resetFilters();
                      homeProvider.clearDateFilters();
                    },
                    child: Container(
                        width: 50,
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: blue3F9D,
                        ),
                        child: Icon(
                          Icons.replay,
                          size: 30,
                          color: whiteFFFF,
                        )),
                  ),
                ],
              ),
            ],
          ),
        const SizedBox(
          height: 30,
        ),
        Flexible(
          fit: FlexFit.tight,
          child: FutureBuilder<List<ServiceAgreementModel>>(
              future: customerId != null
                  ? extraProvider.fetchNewAgreements(customerId: customerId)
                  : extraProvider.fetchNewAgreements(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }

                final agreements = snapshot.data ?? [];

                if (agreements.isEmpty) {
                  return Center(child: Text("No return agreements found"));
                }

                return _buildAgreementsTable(
                  agreements,
                  context: context,
                  showFullTable: customerId == null,
                );
              }),
        ),
        if (customerId == null)
          Container(
            padding: EdgeInsets.symmetric(vertical: 8.0),
            color: Colors.blueGrey[50],
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                IconButton(
                  onPressed: extraProvider.newCurrentPage > 1
                      ? () => extraProvider.previousNewPage()
                      : null,
                  icon: Icon(Icons.keyboard_arrow_left),
                ),
                Text(
                  "Page ${extraProvider.newCurrentPage} / ${extraProvider.newTotalPages}",
                  style: TextStyle(fontSize: 16),
                ),
                IconButton(
                  onPressed: extraProvider.newCurrentPage <
                      extraProvider.newTotalPages
                      ? () => extraProvider.nextNewPage()
                      : null,
                  icon: Icon(Icons.keyboard_arrow_right),
                ),
              ],
            ),
          ),
      ],
    );
  }
  Widget _buildAgreementsTable(List<ServiceAgreementModel> agreements,
      {required BuildContext context, required bool showFullTable}) {
    final homeProvider =
    Provider.of<HomeScreenProviderForCC>(context, listen: false);
    final extraProvider = Provider.of<CustomerCareWebProvider>(context);

    // First filter by date
    var filteredAgreements = agreements.where((agreement) {
      final agreementDate =
      DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
      return homeProvider.isDateInRange(agreementDate);
    }).toList();

    // Then apply search filters
    if (extraProvider.searchQuery?.isNotEmpty ?? false) {
      final query = extraProvider.searchQuery!.toLowerCase();
      filteredAgreements = filteredAgreements.where((agreement) {
        return agreement.customerName.toLowerCase().contains(query) ||
            agreement.customerId.toLowerCase().contains(query) ||
            agreement.customerPhone.toLowerCase().contains(query) ||
            agreement.addedByName.toLowerCase().contains(query) ||
            agreement.customerType.toLowerCase().contains(query) ||
            agreement.region.toLowerCase().contains(query) ||
            agreement.route.toLowerCase().contains(query);
      }).toList();
    }

    // Apply filters
    if (extraProvider.selectedRegion != null &&
        extraProvider.selectedRegion != 'Selected Region' &&
        extraProvider.selectedRegion != 'All') {
      filteredAgreements = filteredAgreements
          .where(
              (agreement) => agreement.region == extraProvider.selectedRegion)
          .toList();
    }

    if (extraProvider.selectedRoute != null &&
        extraProvider.selectedRoute != 'Selected Rout' &&
        extraProvider.selectedRoute != 'All') {
      filteredAgreements = filteredAgreements
          .where((agreement) => agreement.route == extraProvider.selectedRoute)
          .toList();
    }

    // Update total items for pagination
    // extraProvider.setNewTotalItems(filteredAgreements.length);
    //
    // // Apply pagination
    // filteredAgreements = filteredAgreements.sublist(
    //     extraProvider.newStartIndex,
    //     extraProvider.newEndIndex > filteredAgreements.length
    //         ? filteredAgreements.length
    //         : extraProvider.newEndIndex);

    final headings = [
      "SL.No",
      "DSR",
      "Product Type",
      "Return",
      "Sales Man",
      "Sales Type",
      "Return Amount",
      "Date Agreements",
      "Time Of Agreements",
      "Remarks",
      "Pdf"
    ];

    return WillPopScope(
      onWillPop: () async => false,
      child: SingleChildScrollView(
        scrollDirection: Axis.horizontal,
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          child: Table(
            border: const TableBorder.symmetric(
              borderRadius: BorderRadius.only(
                  topLeft: Radius.circular(10), topRight: Radius.circular(10)),
              inside: BorderSide(color: Colors.transparent, width: 1),
            ),
            columnWidths: {
              for (int i = 0; i < headings.length; i++)
                i: const FixedColumnWidth(150),
            },
            children: [
              _buildTableRow(headings, isHeading: true),
              ...List.generate(filteredAgreements.length, (index) {
                final agreement = filteredAgreements[index];

                final DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(
                    agreement.addedByDateMillis);

                final String formattedDate =
                    "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";

                String formattedTime = "";
                int hour = dateTime.hour;
                String period = hour >= 12 ? "PM" : "AM";
                hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
                formattedTime =
                "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";

                String productType = "";
                String extraQuantity = "";

                if (agreement.fiveGallonBottle != null) {
                  productType = "5 Gallon Bottle";
                  extraQuantity =
                      agreement.fiveGallonBottle!["QUANTITY"]?.toString() ?? "";
                } else if (agreement.products != null &&
                    agreement.products!.isNotEmpty) {
                  final firstProductKey = agreement.products!.keys.first;
                  productType = firstProductKey;
                  extraQuantity = agreement.products![firstProductKey]
                  ["QUANTITY"]
                      ?.toString() ??
                      "";
                }

                String saleType = "";
                if (agreement.fiveGallonBottle != null) {
                  final int deposit =
                      agreement.fiveGallonBottle!["DEPOSIT"] ?? 0;
                  final int facility =
                      agreement.fiveGallonBottle!["FACILITY"] ?? 0;

                  if (deposit > 0 && facility > 0) {
                    saleType = "DEPOSIT, FACILITY";
                  } else if (deposit > 0) {
                    saleType = "DEPOSIT";
                  } else if (facility > 0) {
                    saleType = "FACILITY";
                  }
                }

                final List<String> rowData = [
                  // Calculate serial number based on current page
                  ((extraProvider.newCurrentPage - 1) *
                      CustomerCareWebProvider.itemsPerPage +
                      index +
                      1)
                      .toString(),
                  agreement.dsrBottle.toString(),
                  productType,
                  extraQuantity,
                  agreement.addedByName,
                  saleType, // Sale Type
                  "${agreement.totalPrice} AED",
                  formattedDate,
                  formattedTime,
                  "------", // Remarks field
                  "Download"
                ];

                return _buildTableRow(
                    rowData,
                    isHeading: false,
                    isOddRow: index % 2 == 1,
                    onDownloadPressed: () async {
                },


                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
TableRow _buildTableRow(
    List<String> cells, {
      required bool isHeading,
      bool isOddRow = false,
      VoidCallback? onDownloadPressed, // 👈 Add this
    }) {
  return TableRow(
    decoration: BoxDecoration(
      borderRadius: BorderRadius.only(
        topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
        topRight: isHeading ? Radius.circular(10) : Radius.circular(0),
      ),
      color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
    ),
    children: cells.map((cell) {
      Widget content;
      if (cell == 'Download') {
        content = GestureDetector(
          onTap: onDownloadPressed, // 👈 Trigger the callback
          child: Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              onTap: () async {
                // try {
                //   await AgreementPdfExport.generateAndDownloadAgreementPdf(
                //     agreement: agreement,
                //   );
                // } catch (e) {
                //   print('Error generating PDF: $e');
                // }
              },
              child: Container(
                decoration: BoxDecoration(
                    color: blue8ED0, borderRadius: BorderRadius.circular(10)),
                alignment: Alignment.center,
                padding:
                const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
                child: Text(
                  'Download',
                  textAlign: TextAlign.center,
                  softWrap: false,
                  overflow: TextOverflow.ellipsis,
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: whiteFFFF,
                  ),
                ),
              ),
            ),
          ),
        );
      } else {
        content = Container(
          alignment: Alignment.center,
          padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
          child: Text(
            cell,
            textAlign: TextAlign.center,
            softWrap: false,
            overflow: TextOverflow.ellipsis,
            style: GoogleFonts.poppins(
              fontWeight: wt500,
              fontSize: font12,
              color: black1111,
            ),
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

// TableRow _buildTableRow(
//     List<String> cells, {
//       required bool isHeading,
//       bool isOddRow = false,
//       VoidCallback? onDownloadPressed,
//     }) {
//   return TableRow(
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.only(
//           topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
//           topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
//       color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
//     ),
//     children: cells.map((cell) {
//       Widget content;
//       cell == 'Download'
//           ? content = Align(
//         alignment: Alignment.centerLeft,
//         child: Container(
//           decoration: BoxDecoration(
//               color: blue8ED0, borderRadius: BorderRadius.circular(10)),
//           alignment: Alignment.center,
//           padding:
//           const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//           child: Text(
//             'Download',
//             textAlign: TextAlign.center,
//             softWrap: false,
//             overflow: TextOverflow.ellipsis,
//             style: GoogleFonts.poppins(
//               fontWeight: wt500,
//               fontSize: font12,
//               color: whiteFFFF,
//             ),
//           ),
//         ),
//       )
//           : content = Container(
//         alignment: Alignment.center,
//         padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
//         child: Text(
//           cell,
//           textAlign: TextAlign.center,
//           softWrap: false,
//           overflow: TextOverflow.ellipsis,
//           style: GoogleFonts.poppins(
//             fontWeight: wt500,
//             fontSize: font12,
//             color: black1111,
//           ),
//         ),
//       );
//
//       return Padding(
//         padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
//         child: content,
//       );
//     }).toList(),
//   );
// }
