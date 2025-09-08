import 'dart:math';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import 'package:printing/printing.dart';
import 'package:universal_html/html.dart' as html;
// import 'dart:html' as html;

import '../../../modalClass/modals.dart';

class ServiceAgreementServiceAgreementPDF {
  static Future<Uint8List> createAndDownloadServiceAgreementPdf({
    required ServiceAgreementModel agreement,
  }) async {
    final font = await PdfGoogleFonts.interRegular();
    final fontBold = await PdfGoogleFonts.interBold();
    final fontMedium = await PdfGoogleFonts.interMedium();

    print("asdkjasndadskasd");
    try {
      // Create a PDF document
      final pdf = pw.Document();

      // Load the logo image for PDF
      final logoImage = await _loadLogoImage();
      if (logoImage == null) {
        print('Warning: Logo image could not be loaded.');
      }

      // Load the background image for the second page
      final ByteData? backImageBytes = await rootBundle.load('assets/invoice_backside.png').catchError((e) {
        print('Error loading background image: $e');
        return null;
      });
      if (backImageBytes == null) {
        throw Exception('Failed to load background image');
      }
      final Uint8List backImage = backImageBytes.buffer.asUint8List();

      // Load Roboto font for Unicode support
      final regularFont = await PdfGoogleFonts.robotoRegular();
      final boldFont = await PdfGoogleFonts.robotoBold();

      if (regularFont == null || boldFont == null) {
        throw Exception('Failed to load Roboto fonts');
      }

      // Add the first page to the PDF
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.AspectRatio(
              aspectRatio: 1 / 1.41,
              child: pw.Container(
                width: double.infinity,
                padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
                decoration: const pw.BoxDecoration(
                  color: PdfColors.white,
                  boxShadow: [
                    pw.BoxShadow(
                      color: PdfColors.grey300,
                      blurRadius: 6,
                      spreadRadius: 0,
                    ),
                  ],
                ),
                child: pw.Column(
                  children: [
                    // Header with Logo and Details
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            logoImage != null ? pw.Image(logoImage, width: 50) : pw.Container(),
                            pw.SizedBox(height: 2),
                            pw.Text(
                              "Mineral-Water",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 12,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.SizedBox(height: 3),
                            pw.Text(
                              "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 7,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "Toll Free 800 50005",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 8,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "email: info@rivierawater.com",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 8,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "${agreement.agreementType} Agreement",
                              style: pw.TextStyle(
                                font: boldFont,
                                fontSize: 13,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "${agreement.region}-${agreement.route}",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 11,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "", // No landMark field in ServiceAgreementModel
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 8,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 5),
                    pw.Divider(color: PdfColors.grey300),
                    pw.SizedBox(height: 5),
                    // Customer Information
                    pw.Row(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Expanded(
                          child: pw.Column(
                            crossAxisAlignment: pw.CrossAxisAlignment.start,
                            children: [
                              pw.Text(
                                agreement.customerName,
                                style: pw.TextStyle(
                                  font: boldFont,
                                  fontSize: 10,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                agreement.customerId,
                                style: pw.TextStyle(
                                  font: regularFont,
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                                maxLines: 1,
                              ),
                              pw.Text(
                                agreement.customerPhone,
                                style: pw.TextStyle(
                                  font: regularFont,
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                              ),
                              pw.Text(
                                "", // No email field in ServiceAgreementModel
                                style: pw.TextStyle(
                                  font: regularFont,
                                  fontSize: 8,
                                  color: PdfColors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Building Name  : ${agreement.buildingName}",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 8,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "Building Number: ${agreement.buildingNumber}",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 8,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "Floor Number    : ${agreement.floorNumber ?? ''}",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 8,
                                color: PdfColors.black,
                              ),
                            ),
                            pw.Text(
                              "Room Number   : ${agreement.roomNumber ?? ''}",
                              style: pw.TextStyle(
                                font: regularFont,
                                fontSize: 8,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                    pw.SizedBox(height: 10),
                    // Items Table
                    pw.Container(
                      padding: const pw.EdgeInsets.all(1),
                      decoration: pw.BoxDecoration(
                        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        children: [
                          _createItemsTable(agreement, regularFont, boldFont),
                          pw.SizedBox(height: 10),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 10),
                    // Agreement Text
                    pw.RichText(
                      text: pw.TextSpan(
                        children: [
                          pw.TextSpan(
                            text: "This is agreed between both parties mentioned here under on the ",
                            style: pw.TextStyle(
                              font: regularFont,
                              fontSize: 8,
                              color: PdfColors.black,
                            ),
                          ),
                          pw.TextSpan(
                            text: "Date of ${DateFormat("dd-MM-yyyy").format(DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis))}",
                            style: pw.TextStyle(
                              font: boldFont,
                              fontSize: 8,
                              color: PdfColors.black,
                            ),
                          ),
                          pw.TextSpan(
                            text: " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                            style: pw.TextStyle(
                              font: regularFont,
                              fontSize: 8,
                              color: PdfColors.black,
                            ),
                          ),
                          pw.TextSpan(
                            text: agreement.customerName,
                            style: pw.TextStyle(
                              font: boldFont,
                              fontSize: 8,
                              color: PdfColors.black,
                            ),
                          ),
                          pw.TextSpan(
                            text: " Shall be called as second party.",
                            style: pw.TextStyle(
                              font: regularFont,
                              fontSize: 8,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.SizedBox(height: 15),
                    // Customer Signed Verification
                    pw.Container(
                      width: double.infinity,
                      padding: const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                      decoration: pw.BoxDecoration(
                        borderRadius: const pw.BorderRadius.all(pw.Radius.circular(5)),
                        border: pw.Border.all(color: PdfColors.grey300),
                      ),
                      child: pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "Customer signed and verified details through OTP",
                            style: pw.TextStyle(
                              font: boldFont,
                              fontSize: 9,
                              color: PdfColors.black,
                            ),
                          ),
                        ],
                      ),
                    ),
                    pw.Spacer(),
                    // Footer
                    pw.Row(
                      mainAxisAlignment: pw.MainAxisAlignment.spaceBetween,
                      children: [
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.start,
                          children: [
                            pw.Text(
                              "Area Salesman: ${agreement.addedByName}",
                              style: pw.TextStyle(
                                font: boldFont,
                                fontSize: 7,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                        pw.Column(
                          crossAxisAlignment: pw.CrossAxisAlignment.end,
                          children: [
                            pw.Text(
                              "Customer Type: ${agreement.customerType}",
                              style: pw.TextStyle(
                                font: boldFont,
                                fontSize: 7,
                                color: PdfColors.black,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      );

      // Add the second page with the background image
      pdf.addPage(
        pw.Page(
          pageFormat: PdfPageFormat.a4,
          build: (pw.Context context) {
            return pw.Container(
              width: double.infinity,
              padding: const pw.EdgeInsets.symmetric(horizontal: 15, vertical: 20),
              decoration: pw.BoxDecoration(
                image: pw.DecorationImage(
                  image: pw.MemoryImage(backImage),
                  fit: pw.BoxFit.cover,
                ),
              ),
              child: pw.Container(),
            );
          },
        ),
      );

      // Save the PDF bytes
      final pdfBytes = await pdf.save();

      // Generate a random number for the filename
      var random = Random();
      int randomNumber = random.nextInt(99);
      String fileName = 'agreement_${agreement.agreementId}_$randomNumber.pdf';

      if (kIsWeb) {

        final blob = html.Blob([pdfBytes]);
        final url = html.Url.createObjectUrlFromBlob(blob);
        final anchor = html.AnchorElement(href: url)
          ..setAttribute("download", fileName)
          ..click();
        html.Url.revokeObjectUrl(url);
      } else {
        // Mobile: Use Printing.sharePdf
        await Printing.sharePdf(bytes: pdfBytes, filename: fileName);
      }
      return pdfBytes;
    } catch (e) {
      print('Failed to create PDF: $e');
      rethrow;
    }
  }

  static pw.Widget _createItemsTable(ServiceAgreementModel agreement, pw.Font regularFont, pw.Font boldFont) {
    List<List<String>> tableData = [];

    num _toNum(dynamic value) {
      print("kkkkkkkkkkkkjhghcggd $value");
      if (value == null) return 0;
      if (value is num) return value;
      return num.tryParse(value.toString()) ?? 0;
    }

    print("mnmnbmbmbmbmbmb ${agreement.agreementType}");
    // Add table headers
    // tableData.add(["ITEM", "SERIAL NUMBER", "SALE TYPE", "QTY"]);
    // tableData.add(["ITEM", "SALE TYPE", "PRICE", "QTY", "TOTAL"]);

    // Add Five Gallon Bottle items
    if (agreement.fiveGallonBottle != null) {
      final fiveGallon = agreement.fiveGallonBottle!;
      print("kjlkjjjjeqweqwe $fiveGallon");
      print(_toNum(fiveGallon["DEPOSIT"]));
      print("sdsdsdsdsaaaa ${_toNum(fiveGallon["DEPOSIT_PRICE"])}");
      if (fiveGallon["QUANTITY"] != null && (fiveGallon["QUANTITY"] as num) > 0) {
        tableData.add([
          'Five Gallon',
          // '--',
          'Sale',
          '0',
          fiveGallon["QUANTITY"].toString(),
          '0'
        ]);
      }
      // if (fiveGallon["DEPOSIT"] != null && (fiveGallon["DEPOSIT"] as num) > 0) {
      //   tableData.add([
      //     'Five Gallon',
      //     // '--',
      //     'Deposit',
      //     fiveGallon['DEPOSIT_PRICE'].toString(),
      //     fiveGallon["DEPOSIT"].toString(),
      //     ((fiveGallon['DEPOSIT_PRICE'] as num) * (fiveGallon['DEPOSIT'] as num)).toStringAsFixed(2),
      //   ]);
      // }
      // if (fiveGallon["FACILITY"] != null && (fiveGallon["FACILITY"] as num) > 0) {
      //   tableData.add([
      //     'Five Gallon',
      //     // '--',
      //     'Facility',
      //     fiveGallon['FACILITY_PRICE'].toString(),
      //     fiveGallon["FACILITY"].toString(),
      //     ((fiveGallon['FACILITY_PRICE'] as num) * (fiveGallon['FACILITY'] as num)).toStringAsFixed(2),
      //   ]);
      // }
      if (_toNum(fiveGallon["DEPOSIT"]) > 0 && agreement.agreementType != 'LOST') {
        tableData.add([
          'Five Gallon',
          'Deposit',
          _toNum(fiveGallon['DEPOSIT_PRICE']).toString(),
          _toNum(fiveGallon["DEPOSIT"]).toString(),
          (_toNum(fiveGallon['DEPOSIT_PRICE']) * _toNum(fiveGallon['DEPOSIT']))
              .toStringAsFixed(2),
        ]);
      }
      else if(_toNum(fiveGallon["DEPOSIT"]) > 0 && agreement.agreementType == 'LOST'){
        tableData.add([
          'Five Gallon',
          'Deposit',
          // _toNum(fiveGallon['DEPOSIT_PRICE']).toString(),
          '0',
          _toNum(fiveGallon["DEPOSIT"]).toString(),
          // (_toNum(fiveGallon['DEPOSIT_PRICE']) * _toNum(fiveGallon['DEPOSIT']))
          //     .toStringAsFixed(2),
          '0.00'
        ]);
      }
      if (_toNum(fiveGallon["FACILITY"]) > 0 && agreement.agreementType != 'LOST') {
        tableData.add([
          'Five Gallon',
          'Facility',
          // _toNum(fiveGallon['FACILITY_PRICE']).toString(),
          '0',
          _toNum(fiveGallon["FACILITY"]).toString(),
          // (_toNum(fiveGallon['FACILITY_PRICE']) * _toNum(fiveGallon['FACILITY'])).toStringAsFixed(2),
          "0.00"
        ]);
      }
      else if(_toNum(fiveGallon["FACILITY"]) > 0 && agreement.agreementType == 'LOST'){
        tableData.add([
          'Five Gallon',
          'Facility',
          // _toNum(fiveGallon['FACILITY_PRICE']).toString(),
          '20',
          _toNum(fiveGallon["FACILITY"]).toString(),
          (_toNum(20) * _toNum(fiveGallon['FACILITY'])).toStringAsFixed(2),
          // "0.00"
        ]);
      }


    }

    // Add other products
    if (agreement.products != null && agreement.products!.isNotEmpty) {
      // agreement.products!.forEach((productName, details) {
      //   if (details != null && details["QUANTITY"] != null && (details["QUANTITY"] as num) > 0) {
      //     tableData.add([
      //       productName,
      //       // '--',
      //       'Sale',
      //       details['PRICE'].toString(),
      //       details["QUANTITY"].toString(),
      //       ((details['PRICE'] as num) * (details['QUANTITY'] as num)).toStringAsFixed(2),
      //     ]);
      //   }
      // });
      agreement.products!.forEach((productName, details) {
        String plan = details['PLAN'];

        if (details != null && _toNum(details["QUANTITY"]) > 0 && details['PLAN'] == 'Facility') {  //'Sale' will not be shown in service agreement
          tableData.add([
            details['NAME'],
            plan,
            plan == 'Facility' && agreement.agreementType != 'LOST' ? "0": _toNum(details['PRICE']).toString(),
            _toNum(details["QUANTITY"]).toString(),
            plan == 'Facility'  && agreement.agreementType != 'LOST' ? "0.00":(_toNum(details['PRICE']) * _toNum(details['QUANTITY'])).toStringAsFixed(2),
          ]);
        }
      });

    }

    // // Add DSR Bottle if applicable
    // if (agreement.dsrBottle > 0) {
    //   tableData.add([
    //     'DSR Bottle',
    //     // '--',
    //     'Sale',
    //     '0',
    //     agreement.dsrBottle.toString(),
    //     '0'
    //   ]);
    // }
    //
    // // Add Required Bottle if applicable
    // if (agreement.requiredBottle > 0) {
    //   tableData.add([
    //     'Required Bottle',
    //     // '--',
    //     'Sale',
    //     '0',
    //     agreement.requiredBottle.toString(),
    //     '0'
    //   ]);
    // }

    double totalAmountCalc = tableData.fold(0.0, (sum, row) {
      double val = double.tryParse(row[4]) ?? 0.0;
      return sum + val;
    });

    // // Total Row
    // tableData.add([
    //   '', // empty for first 3 columns
    //   '',
    //   '',
    //   (agreement.agreementType == "Extra" || agreement.agreementType == "EXTRA" ||
    //       agreement.agreementType == "Lost" || agreement.agreementType == "LOST" ||
    //       agreement.agreementType == "New" || agreement.agreementType == "NEW")
    //       ? 'Total Amount:'
    //       : 'Return Amount:',
    //   'AED ${totalAmountCalc.toStringAsFixed(2)}',
    // ]);



    // Create the table
    return pw.Table(
      // border: const pw.TableBorder(
      //   top: pw.BorderSide(color: PdfColors.grey, width: 1),
      //   bottom: pw.BorderSide(color: PdfColors.grey, width: 1),
      //   left: pw.BorderSide(color: PdfColors.grey, width: 1),
      //   right: pw.BorderSide(color: PdfColors.grey, width: 1),
      //   horizontalInside: pw.BorderSide(color: PdfColors.grey, width: 1),
      // ),
      border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
      children: [
        // Header Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('ITEM',
                  style: pw.TextStyle(font: boldFont, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('SALE TYPE',
                  style: pw.TextStyle(font: boldFont, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('RATE',
                  style: pw.TextStyle(font: boldFont, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('QTY',
                  style: pw.TextStyle(font: boldFont, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('AMOUNT',
                  style: pw.TextStyle(font: boldFont, fontSize: 8)),
            ),
          ],
        ),
        // Data Rows
        ...tableData.map((itemRow) => pw.TableRow(
          children: [
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(itemRow[0],
                  style: pw.TextStyle(font: regularFont, fontSize: 7)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(itemRow[1],
                  style: pw.TextStyle(font: regularFont, fontSize: 7)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(itemRow[2],
                  style: pw.TextStyle(font: regularFont, fontSize: 7)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(itemRow[3],
                  style: pw.TextStyle(font: regularFont, fontSize: 7)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('${itemRow[4]} AED',
                  style: pw.TextStyle(font: boldFont, fontSize: 7)),
            ),
          ],
        )),

        // Total Row
        pw.TableRow(
          decoration: const pw.BoxDecoration(color: PdfColors.white),
          children: [
            pw.SizedBox(),
            pw.SizedBox(),
            pw.SizedBox(),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text(
                  (agreement.agreementType == "Extra" || agreement.agreementType == "EXTRA" ||
                      agreement.agreementType == "Lost" || agreement.agreementType == "LOST" ||
                      agreement.agreementType == "New" || agreement.agreementType == "NEW")
                      ? 'Total Amount:'
                      : 'Return Amount:',
                  style: pw.TextStyle(font: boldFont, fontSize: 8)),
            ),
            pw.Padding(
              padding: const pw.EdgeInsets.all(5),
              child: pw.Text('${totalAmountCalc.toStringAsFixed(2)} AED',
                  style: pw.TextStyle(font: boldFont, fontSize: 8)),
            ),
          ],
        ),
      ],
    );


    // return pw.Table.fromTextArray(
    //   border: const pw.TableBorder(horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
    //   headerDecoration: const pw.BoxDecoration(color: PdfColors.white),
    //   headerHeight: 20,
    //   cellHeight: 18,
    //   cellAlignments: {
    //     0: pw.Alignment.centerLeft,
    //     1: pw.Alignment.center,
    //     2: pw.Alignment.center,
    //     3: pw.Alignment.center,
    //     4: pw.Alignment.centerRight,
    //   },
    //   headerStyle: pw.TextStyle(
    //     font: boldFont,
    //     color: PdfColors.black,
    //     fontSize: 8,
    //   ),
    //   cellStyle: pw.TextStyle(
    //     font: regularFont,
    //     color: PdfColors.black,
    //     fontSize: 7,
    //   ),
    //   data: tableData,
    // );

  }



  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/Logo.png');
      final Uint8List bytes = data.buffer.asUint8List();
      return pw.MemoryImage(bytes);
    } catch (e) {
      print('Error loading logo image: $e');
      return null;
    }
  }
}