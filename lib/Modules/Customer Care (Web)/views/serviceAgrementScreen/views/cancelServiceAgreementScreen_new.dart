import 'dart:typed_data';
import 'package:cloud_firestore/cloud_firestore.dart';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/serviceAgreementService.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Providers/ServiceAgrementProvider.dart';
import '../../../Controllers/backup.dart';
import '../../../Controllers/home_screen_provider.dart';
import '../../../modalClass/modals.dart';
import 'PaginationForServiceAgrement.dart';

class CancelServiceAgreementScreenNew extends StatelessWidget {
  final String fromWhere;
  const CancelServiceAgreementScreenNew({super.key, required this.fromWhere});

  @override
  Widget build(BuildContext context) {
    final servicePro = Provider.of<ServiceAgreementProvider>(context);
    return  Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Flexible(
            fit: FlexFit.tight,
            child: servicePro.isLoadingFetchpendingTask
                ? const Center(child: CircularProgressIndicator())
                : servicePro.pendingTaskList.isEmpty
                ? const Center(child: Text("No cancel agreements found"))
                : _buildAgreementsTable(servicePro.pendingTaskList, context: context, ),
          ),


          PaginationForServiceAgreemenetTaskWidget(callType: "CANCEL", fromWhere: fromWhere,)
        ],

      ),
    );
  }

  Widget _buildAgreementsTable(
      List<ServiceAgreementModel> agreements, {
        required BuildContext context,
      }) {
    final homeProvider = Provider.of<HomeScreenProviderForCC>(context, listen: false);
    final newProvider = Provider.of<CustomerCareWebProvider>(context);
    final servicePro = Provider.of<ServiceAgreementProvider>(context);

    // -----------------------------
    // Apply filters
    // -----------------------------
    var filteredAgreements = agreements.where((agreement) {
      final agreementDate = DateTime.fromMicrosecondsSinceEpoch(agreement.addedByDateMillis);
      return homeProvider.isDateInRange(agreementDate);
    }).toList();

    if (newProvider.searchQuery?.isNotEmpty ?? false) {
      final query = newProvider.searchQuery!.toLowerCase();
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

    // Update total items for pagination
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (context.mounted) {
        Provider.of<CustomerCareWebProvider>(context, listen: false)
            .setExtraTotalItems(filteredAgreements.length);
      }
    });

    // -----------------------------
    // Pagination
    // -----------------------------
    final startIndex = newProvider.extraStartIndex;
    final endIndex = newProvider.extraEndIndex > filteredAgreements.length
        ? filteredAgreements.length
        : newProvider.extraEndIndex;

    final pagedAgreements = filteredAgreements.sublist(startIndex, endIndex);

    // -----------------------------
    // headings
    // -----------------------------
    final headings = [
      "SL.No",
      "Emirates",
      "Route",
      "Date",
      "Time",
      "Customer Type",
      "Customer Name",
      "Customer ID",
      "Mobile Number",
      "DSR",
      "Product",
      'Agreement Type',
      "Cancel",
      "Staff",
      "Sale Type",
      "Return Amount",

      "Pdf"
    ];

    // -----------------------------
    // BUILD TABLE
    // -----------------------------
    return WillPopScope(
      onWillPop: () async => false,
      child: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Table(
                  border: const TableBorder.symmetric(
                    borderRadius: BorderRadius.only(
                      topLeft: Radius.circular(10),
                      topRight: Radius.circular(10),
                    ),
                    inside: BorderSide(color: Colors.transparent, width: 1),
                  ),
                  columnWidths: const {
                    0: FixedColumnWidth(100),
                    1: FixedColumnWidth(100),
                    2: FixedColumnWidth(200),
                    3: FixedColumnWidth(100),
                    4: FixedColumnWidth(120),
                    5: FixedColumnWidth(200),
                    6: FixedColumnWidth(200),
                    7: FixedColumnWidth(200),
                    8: FixedColumnWidth(150),
                    9: FixedColumnWidth(100),
                    10: FixedColumnWidth(250),
                    11: FixedColumnWidth(250),
                    12: FixedColumnWidth(100),
                    13: FixedColumnWidth(150),
                    14: FixedColumnWidth(150),
                    15: FixedColumnWidth(150),
                    16: FixedColumnWidth(150),

                    // for (int i = 1; i < headings.length; i++)
                    //   i: i == 2? const FixedColumnWidth(200) :const FixedColumnWidth(150),
                  },
                  children: [
                    _buildTableRow(headings, isHeading: true),

                    ...List.generate(pagedAgreements.length, (index) {
                      final agreement = pagedAgreements[index];

                      final DateTime dateTime =
                      DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);

                      final String formattedDate =
                          "${dateTime.day.toString().padLeft(2, '0')}/${dateTime.month.toString().padLeft(2, '0')}/${dateTime.year}";
                      final String formattedTime = _formatTime(dateTime);

                      final saleType = agreement.derivedSaleType.isNotEmpty
                          ? agreement.derivedSaleType
                          : "";

                      // Collect Products + Quantities
                      final productNames = <String>[];
                      final productQuantities = <String>[];
                      final productSaleType = <String>[];

                      if(saleType.isNotEmpty) {
                        productSaleType.add(saleType);
                      }

                      if (agreement.fiveGallonBottle != null &&
                          agreement.fiveGallonBottle!.isNotEmpty) {
                        productNames.add("5 Gallon Bottle");
                        productQuantities.add(agreement.fiveGallonBottle!['TOTAL_COUNT']?.toString() ?? "0");
                      }

                      if (agreement.products != null && agreement.products!.isNotEmpty) {
                        agreement.products!.forEach((_, product) {
                          productNames.add(product['NAME'] ?? '');
                          productQuantities.add(product['QUANTITY']?.toString() ?? '0');
                          productSaleType.add(product['PLAN']?.toString().toUpperCase() ?? '');
                        });
                      }

                      final productType = productNames.join("\n");
                      final productQty = productQuantities.join("\n");
                      final prodSaleType = productSaleType.join("\n");

                      // Serial Number continues across pages
                      final serialNumber =
                      (newProvider.extraStartIndex + index + 1).toString();

                      // final slno = "${(servicePro.pendingTaskCurrentPageIndex - 1) * servicePro.pendingTaskPageSize + index + 1}";
                      final slno = "${servicePro.pendingTaskCurrentPageIndex * servicePro.pendingTaskPageSize + index + 1}";


                      final rowData = [
                        // serialNumber,
                        slno,
                        agreement.region,
                        agreement.route,
                        formattedDate,
                        formattedTime,
                        agreement.customerType,
                        agreement.customerName,
                        agreement.customerId,
                        agreement.customerPhone,
                        agreement.dsrBottle.toString(),
                        productType,
                        agreement.agreementType,
                        productQty,
                        agreement.addedByName,
                        prodSaleType,//saleType,
                        "${agreement.totalPrice.abs()} AED",

                        "Download",
                      ];

                      return _buildTableRow(
                        rowData,
                        isHeading: false,
                        isOddRow: index % 2 == 1,
                        agreement: agreement,
                      );
                    }),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }


  String _formatTime(DateTime dateTime) {
    String previousFetchedTime = "";
    try {
      int hour = dateTime.hour;
      final String period = hour >= 12 ? "PM" : "AM";
      hour = hour > 12 ? hour - 12 : (hour == 0 ? 12 : hour);
      previousFetchedTime =
          "$hour:${dateTime.minute.toString().padLeft(2, '0')} $period";
    } catch (_) {
      previousFetchedTime = "";
    }

    try {
      if (dateTime.millisecondsSinceEpoch == 0) {
        return previousFetchedTime;
      }

      Timestamp getUAETimestamp() {
        final now = dateTime.toUtc();
        final uaeTime = DateTime(
          now.year,
          now.month,
          now.day,
          now.hour + 4,
          now.minute,
          now.second,
          0,
          0,
        );
        return Timestamp.fromMillisecondsSinceEpoch(
          uaeTime.millisecondsSinceEpoch,
        );
      }

      Timestamp ts = getUAETimestamp();
      DateTime uaeDate = ts.toDate();

      String addedTime = "${uaeDate.hour.toString().padLeft(2, '0')}:"
          "${uaeDate.minute.toString().padLeft(2, '0')}:"
          "${uaeDate.second.toString().padLeft(2, '0')}";

      return addedTime;
    } catch (e) {
      return previousFetchedTime;
    }
  }

  TableRow _buildTableRow(
      List<String> cells, {
        required bool isHeading,
        bool isOddRow = false,
        ServiceAgreementModel? agreement,
      }) {
    return TableRow(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
          topLeft: isHeading ? const Radius.circular(10) : Radius.zero,
          topRight: isHeading ? const Radius.circular(10) : Radius.zero,
        ),
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        if (cell == "Download" && agreement != null) {
          return Center(child: _buildDownloadCell(agreement));
        }

        return Center(
          child: Container(
            margin: const EdgeInsets.symmetric(vertical: 8,),
            alignment: Alignment.center,
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
            child: Text(
              cell,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: isHeading ? Colors.black : black1111,
              ),
            ),
          ),
        );
      }).toList(),
    );
  }

  Widget _buildDownloadCell(ServiceAgreementModel agreement) {
    return Consumer<ServiceAgreementProvider>(
      builder: (context, servicePro, child) {
        final isLoading = servicePro.isDownloading(agreement.agreementId);

        return Center(
          child: Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.symmetric(vertical: 8,),
            padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),

            child: InkWell(
              onTap: () async {
                servicePro.setDownloading(agreement.agreementId, true);
                try {
                  final Uint8List pdfBytes = await ServiceAgreementServiceAgreementPDF
                      .createAndDownloadServiceAgreementPdf(agreement: agreement);

                  // if (kIsWeb) {
                  //   final jsArray = pdfBytes.toJS;
                  //   final blob = web.Blob([jsArray].toJS, web.BlobPropertyBag(type: 'application/pdf'));
                  //   final url = web.URL.createObjectURL(blob);
                  //
                  //   final viewType = 'pdf-view-${agreement.agreementId}';
                  //   ///friday asif commented
                  //
                  //   // ignore: undefined_prefixed_name
                  //   // ui.platformViewRegistry.registerViewFactory(
                  //   //   viewType,
                  //   //       (int viewId) => web.HTMLIFrameElement()
                  //   //     ..src = url
                  //   //     ..style.border = 'none'
                  //   //     ..style.width = '100%'
                  //   //     ..style.height = '100%',
                  //   // );
                  //
                  //   showDialog(
                  //     context: context,
                  //     builder: (_) => AlertDialog(
                  //       contentPadding: EdgeInsets.zero,
                  //       content: SizedBox(
                  //         width: 600,
                  //         height: 800,
                  //         child: HtmlElementView(viewType: viewType),
                  //       ),
                  //     ),
                  //   );
                  // }
                } catch (e) {
                  print("Error generating PDF: $e");
                } finally {
                  servicePro.setDownloading(agreement.agreementId, false);
                }
              },
              child: Container(
                // height: 35,
                // margin: const EdgeInsets.symmetric(vertical: 8,),
                decoration: BoxDecoration(
                  color: blue8ED0,
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 12),
                child: isLoading
                    ? const SizedBox(
                  width: 16,
                  height: 16,
                  child: CircularProgressIndicator(strokeWidth: 2, color: Colors.white),
                )
                    : Text(
                  'Download',
                  style: GoogleFonts.poppins(
                    fontWeight: wt500,
                    fontSize: font12,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}
