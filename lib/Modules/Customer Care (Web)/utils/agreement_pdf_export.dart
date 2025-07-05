// import 'dart:html' as html;
import 'dart:typed_data';
import 'package:flutter/services.dart';
import 'package:pdf/pdf.dart';
import 'package:pdf/widgets.dart' as pw;
import '../modalClass/modals.dart';

class AgreementPdfExport {
  static Future<void> generateAndDownloadAgreementPdf({
    required ServiceAgreementModel agreement,
  }) async {
    final pdf = pw.Document();
    final logoImage = await _loadLogoImage();

    pdf.addPage(
      pw.Page(
        pageFormat: PdfPageFormat.a4,
        build: (pw.Context context) {
          return pw.AspectRatio(
            aspectRatio: 1 / 1.41,
            child: pw.Container(
              width: double.infinity,
              padding:
                  const pw.EdgeInsets.symmetric(horizontal: 10, vertical: 20),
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
                          logoImage != null
                              ? pw.Image(logoImage, width: 50)
                              : pw.Container(),
                          pw.SizedBox(height: 2),
                          pw.Text(
                            "Riviere-Mineral-Water",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.Text(
                            "Inside (ICAD - Building #504 - Al Jazair St - 1)",
                            style: pw.TextStyle(
                              fontSize: 7,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Toll Free 800 50005",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "email: info@rivierawater.com",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                        ],
                      ),
                      pw.Column(
                        crossAxisAlignment: pw.CrossAxisAlignment.start,
                        children: [
                          pw.Text(
                            "${agreement.agreementType} Service Agreement",
                            style: pw.TextStyle(
                              fontSize: 13,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            ),
                          ),
                          pw.Text(
                            "${agreement.region}-${agreement.route}",
                            style: pw.TextStyle(
                              fontSize: 11,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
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
                                fontSize: 10,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.bold,
                              ),
                            ),
                            pw.Text(
                              agreement.customerId,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
                              ),
                              maxLines: 1,
                            ),
                            pw.Text(
                              agreement.customerPhone,
                              style: pw.TextStyle(
                                fontSize: 8,
                                color: PdfColors.black,
                                fontWeight: pw.FontWeight.normal,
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
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Building Number: ${agreement.buildingNumber}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Floor Number    : ${agreement.floorNumber}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
                            ),
                          ),
                          pw.Text(
                            "Room Number     : ${agreement.roomNumber}",
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.normal,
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
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      children: [
                        _buildItemsTable(agreement),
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
                          text:
                              "This is agreed between both parties mentioned here under on the ",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                        pw.TextSpan(
                          text: "Date of ${DateTime.now().toString()}",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.bold,
                          ),
                        ),
                        pw.TextSpan(
                          text:
                              " Riviere Mineral Water desalination & filling factory shall be called first party and ",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                        pw.TextSpan(
                            text: agreement.customerName,
                            style: pw.TextStyle(
                              fontSize: 8,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
                            )),
                        pw.TextSpan(
                          text: " Shall be called as second party.",
                          style: pw.TextStyle(
                            fontSize: 8,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.normal,
                          ),
                        ),
                      ],
                    ),
                  ),

                  pw.SizedBox(height: 15),

                  // Customer Signed Verification
                  pw.Container(
                    width: double.infinity,
                    padding: const pw.EdgeInsets.symmetric(
                        horizontal: 10, vertical: 6),
                    decoration: pw.BoxDecoration(
                      borderRadius:
                          const pw.BorderRadius.all(pw.Radius.circular(5)),
                      border: pw.Border.all(color: PdfColors.grey300),
                    ),
                    child: pw.Column(
                      crossAxisAlignment: pw.CrossAxisAlignment.start,
                      children: [
                        pw.Text(
                          "Customer signed and verified details through OTP",
                          style: pw.TextStyle(
                            fontSize: 9,
                            color: PdfColors.black,
                            fontWeight: pw.FontWeight.bold,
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
                            "Area ${agreement.agreementType} No : ${agreement.addedById}",
                            style: pw.TextStyle(
                              fontSize: 7,
                              color: PdfColors.black,
                              fontWeight: pw.FontWeight.bold,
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

    // final bytes = await pdf.save();
    // final blob = html.Blob([bytes], 'application/pdf');
    // final url = html.Url.createObjectUrlFromBlob(blob);
    // final anchor = html.AnchorElement()
    //   ..href = url
    //   ..download = 'agreement_${agreement.agreementId}.pdf';
    // html.document.body?.append(anchor);
    // anchor.click();
    // anchor.remove();
    // html.Url.revokeObjectUrl(url);
  }

  static pw.Widget _buildItemsTable(ServiceAgreementModel agreement) {
    final List<List<String>> tableData = [
      ["ITEM", "TYPE", "QTY", "PRICE"]
    ];

    // Add sales items
    if (agreement.fiveGallonBottle != null) {
      if (agreement.fiveGallonBottle!["DEPOSIT"] != null) {
        tableData.add([
          'Five Gallon -Deposit',
          agreement.agreementType,
          "${agreement.fiveGallonBottle!["DEPOSIT"] ?? 0}",
          "${agreement.fiveGallonBottle!["DEPOSIT_PRICE"] ?? 0}",
        ]);
      }
      if (agreement.fiveGallonBottle!["FACILITY"] != null) {
        tableData.add([
          'Five Gallon -Facility',
          agreement.agreementType,
          "${agreement.fiveGallonBottle!["FACILITY"] ?? 0}",
          "0.00", // Set price to 0 for Facility type
        ]);
      }
    }

    // Add products
    agreement.products?.forEach((key, value) {
      tableData.add([
        value["NAME"] ?? "",
        value["PLAN"] ?? "",
        "${value["QUANTITY"] ?? 0}",
        value["NAME"] == 'Five Gallon -Facility' || value["PLAN"] == 'Facility'
            ? "0.00" // Set price to 0 for Facility type
            : "${value["PRICE"] ?? 0}",
      ]);
    });

    return pw.Table.fromTextArray(
      border: const pw.TableBorder(
          horizontalInside: pw.BorderSide(color: PdfColors.grey300)),
      headerDecoration: const pw.BoxDecoration(
        color: PdfColors.white,
      ),
      headerHeight: 20,
      cellHeight: 18,
      cellAlignments: {
        0: pw.Alignment.centerLeft,
        1: pw.Alignment.center,
        2: pw.Alignment.center, // QTY alignment
        3: pw.Alignment.center, // PRICE alignment
      },
      headerStyle: pw.TextStyle(
        color: PdfColors.black,
        fontSize: 8,
        fontWeight: pw.FontWeight.bold,
      ),
      cellStyle: const pw.TextStyle(
        color: PdfColors.black,
        fontSize: 7,
      ),
      data: tableData,
    );
  }

  static Future<pw.ImageProvider?> _loadLogoImage() async {
    try {
      final ByteData data = await rootBundle.load('assets/images/Logo.png');
      return pw.MemoryImage(data.buffer.asUint8List());
    } catch (e) {
      print('Error loading logo: $e');
      return null;
    }
  }
}
