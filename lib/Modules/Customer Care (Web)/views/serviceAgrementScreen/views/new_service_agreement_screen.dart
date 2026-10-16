  import 'dart:async';
  import 'package:cloud_firestore/cloud_firestore.dart';
  import 'dart:typed_data';
  import 'package:flutter/foundation.dart';
  import 'package:flutter/material.dart';
  import 'package:google_fonts/google_fonts.dart';
  import 'package:provider/provider.dart';
  import 'package:riviere/Constants/SizedBox.dart';
  import 'package:riviere/Constants/fontSize.dart';
  import 'package:riviere/Constants/fontWeights.dart';
  import 'package:riviere/Constants/myColors.dart';
  import 'package:riviere/Modules/Customer%20Care%20(Web)/views/serviceAgrementScreen/views/serviceAgreementService.dart';
  import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
  import '../../../../../Providers/ServiceAgrementProvider.dart';
  import '../../../Controllers/CustomerCareWebMainProvider.dart';
  import '../../../Controllers/backup.dart';
  import '../../../Controllers/home_screen_provider.dart';
  import '../../../modalClass/modals.dart';
  import 'package:intl/intl.dart';

  import 'PaginationForServiceAgrement.dart';

  class NewServiceAgreementScreen extends StatefulWidget {
    final String fromWhere;

    const NewServiceAgreementScreen({super.key, required this.fromWhere});

    @override
    State<NewServiceAgreementScreen> createState() => _NewServiceAgreementScreenState();
  }

  class _NewServiceAgreementScreenState extends State<NewServiceAgreementScreen> {
    bool _isLayoutReady = false;
    Timer? _debounce;

    @override
    void initState() {
      super.initState();
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          setState(() {
            _isLayoutReady = true;
          });
        }
      });
    }

    @override
    void dispose() {
      _debounce?.cancel();
      super.dispose();
    }

    @override
    Widget build(BuildContext context) {
      final servicePro = Provider.of<ServiceAgreementProvider>(context);

      final double screenWidth = MediaQuery.of(context).size.width;
      final double screenHeight = MediaQuery.of(context).size.height;

      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            sizedBoxHT5,
            Flexible(
              fit: FlexFit.tight,
              child: servicePro.isLoadingFetchpendingTask
                  ? const Center(child: CircularProgressIndicator())
                  : servicePro.pendingTaskList.isEmpty
                  ? const Center(child: Text("No new service agreements found"))
                  : _buildAgreementsTable(servicePro.pendingTaskList, context: context),
            ),
            PaginationForServiceAgreemenetTaskWidget(callType: "NEW",fromWhere: widget.fromWhere,),
          ],
        ),
      );
    }

    Widget _buildAgreementsTable(List<ServiceAgreementModel> agreements, {required BuildContext context}) {
      final homeProvider = Provider.of<HomeScreenProviderForCC>(context, listen: false);
      final newProvider = Provider.of<CustomerCareWebProvider>(context, listen: false);

      // Apply filters
      var filteredAgreements = agreements.where((agreement) {
        final agreementDate = DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);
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
          newProvider.setNewTotalItems(filteredAgreements.length);
        }
      });

      // Pagination
      final startIndex = newProvider.newStartIndex;
      final endIndex = newProvider.newEndIndex > filteredAgreements.length ? filteredAgreements.length : newProvider.newEndIndex;
      final pagedAgreements = filteredAgreements.sublist(startIndex, endIndex);

      return ListView.builder(
        key: const ValueKey('new_service_agreement_table'), // Ensure stable widget identity
        itemCount: pagedAgreements.length + 1, // +1 for header
        itemBuilder: (context, index) {
          if (index == 0) {
            return _buildTableHeader(context);
          }
          final agreement = pagedAgreements[index - 1];
          return _buildTableRow(context, agreement, index - 1, newProvider.newStartIndex);
        },
      );
    }

    Widget _buildTableHeader(BuildContext context) {
      final headings = [
        "SL.No",
        "Customer Name",
        "Customer ID",
        "Mobile Number",
        "Route",
        "Region",
        "Customer Type",
        "Staff",
        "DSR",
        "Product",
        "Bottle Count",

        "Sale Type",
        'Agreement Type',
        "Amount",
        "Date of Agreement",
        "Time of Agreement",
        // "Remarks",
        "Pdf",
      ];

      return Container(
        decoration: const BoxDecoration(
          color: blueDDF3,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(10),
            topRight: Radius.circular(10),
          ),
        ),
        padding: const EdgeInsets.symmetric(vertical: 12,),// horizontal: 8),
        child: Row(
          children: headings.map((heading) {
            return Expanded(
              flex: heading == "Customer Name" || heading == "Product" ? 4 : 2,
              child: Text(
                heading,
                textAlign: TextAlign.center,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font12,
                  color: Colors.black,
                ),
              ),
            );
          }).toList(),
        ),
      );
    }

    Widget _buildTableRow(BuildContext context, ServiceAgreementModel agreement, int index, int startIndex) {
      final servicePro = Provider.of<ServiceAgreementProvider>(context, listen: false);
      final DateTime dateTime = DateTime.fromMillisecondsSinceEpoch(agreement.addedByDateMillis);
      final String formattedDate = DateFormat('dd/MM/yyyy').format(dateTime);
      final String formattedTime = _formatTime(dateTime);
      final saleType = agreement.derivedSaleType.isNotEmpty ? agreement.derivedSaleType : "";

      // Initialize product names, quantities, and sale types
      final productNames = <String>[];
      final productQuantities = <String>[];
      final productSaleTypes = <String>[]; // New list to track sale types

      // Handle FIVE_GALLON_BOTTLE with DEPOSIT and FACILITY
      if (agreement.fiveGallonBottle != null && agreement.fiveGallonBottle!.isNotEmpty) {
        // Check for DEPOSIT
        if (agreement.fiveGallonBottle!.containsKey('DEPOSIT') && (double.tryParse(agreement.fiveGallonBottle!['DEPOSIT']!.toString()??'0')! >0)) {
          productNames.add("Five Gallon (Deposit)");
          productQuantities.add(agreement.fiveGallonBottle!['DEPOSIT']?.toString() ?? "0");
          productSaleTypes.add("Deposit");
        }
        // Check for FACILITY
        if (agreement.fiveGallonBottle!.containsKey('FACILITY') && (double.tryParse(agreement.fiveGallonBottle!['FACILITY']!.toString()??'0')! >0)) {
          productNames.add("Five Gallon (Facility)");
          productQuantities.add(agreement.fiveGallonBottle!['FACILITY']?.toString() ?? "0");
          productSaleTypes.add("Facility");
        }
        // Note: If both DEPOSIT and FACILITY exist, they will be added as separate entries
      }

      // Add other products with existing conditions
      if (agreement.products != null && agreement.products!.isNotEmpty) {
        agreement.products!.forEach((key, product) {
          final productName = product['NAME']?.toString() ?? 'Unknown';
          final productQuantity = product['QUANTITY']?.toString() ?? '0';
          // final productPlan = product['PLAN']?.toString();
          final productPlan = product['PLAN']?.toString();
          final productCategory = product['CATEGORY']?.toString();

          // Skip if PLAN is "Sale" or CATEGORY is "Pet Bottles" or "Others"
          if (productName.isNotEmpty &&
              productPlan != "Sale" &&
              productQuantity != '0' &&
              (productCategory == null ||
                  (productCategory != "Pet Bottles" && productCategory != "Others"))) {
            productNames.add(productName);
            productQuantities.add(productQuantity);
            productSaleTypes.add("Facility"); // Use derivedSaleType for other products
          }
        });
      }

      // Debug: Print product names, quantities, and sale types to verify
      print('Product Names for agreement ${agreement.agreementId}: $productNames');
      print('Product Quantities for agreement ${agreement.agreementId}: $productQuantities');
      print('Product Sale Types for agreement ${agreement.agreementId}: $productSaleTypes');

      // Join product names (for reference, though we'll use Column for display)
      final productType = productNames.isEmpty ? 'None' : productNames.join(', ');

      print("jjjjjjjjjjjiou startIndex $startIndex  index $index");

      final serialNumber = (startIndex + index + 1).toString();
      final slno = "${servicePro.pendingTaskCurrentPageIndex * servicePro.pendingTaskPageSize + index + 1}";
      print("ytrytryyyyyyyyyyy serialNumber $serialNumber  slno = $slno");

      final rowData = [
        // agreement.serialNumber.toString(),
        // serialNumber,
        slno,
        agreement.customerName,
        agreement.customerId,
        agreement.customerPhone,
        agreement.route,
        agreement.region,
        agreement.customerType,
        agreement.addedByName, // Placeholder for salesman
        agreement.dsrBottle.toString(),
        productType,
        "", // Placeholder for quantities, handled by _buildQuantityCell

        saleType,
        agreement.agreementType,// General sale type (can be updated to match specific entries if needed)
        "${agreement.totalAmountOFFiveGallonFacility}",
        formattedDate,
        formattedTime,
        // agreement.remark,
        "Download",
      ];

      return Container(
        decoration: BoxDecoration(
          color: index % 2 == 0 ? whiteFFFF : whiteF4F4,
        ),
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
        child: Row(
          children: rowData.asMap().entries.map((entry) {
            final int idx = entry.key;
            final String cell = entry.value;
            // print("idx= $idx  cell= $cell");
            return Expanded(
              flex: idx == 1 || idx == 9 ? 4 : 2, // Extra width for Customer Name & product
              // flex: 3, // Extra width for Customer Name
              child: idx == 9 // Product column
                  ? _buildProductCell(productNames)
                  : idx == 10 // New column (quantities)
                  ? _buildQuantityCell(productQuantities)
                  : idx == 11 // Sale Type column (optional update)
                  ? _buildSaleTypeCell(productSaleTypes)
                  : idx == rowData.length - 1
                  ? _buildDownloadCell(agreement, servicePro)
                  : Text(
                cell,
                textAlign: TextAlign.center,
                overflow: TextOverflow.ellipsis,
                maxLines: 3,
                style: GoogleFonts.poppins(
                  fontWeight: wt500,
                  fontSize: font11,
                  color: black1111,
                ),
              ),
            );
          }).toList(),
        ),
      );
    }

    // Render product names in a Column
    Widget _buildProductCell(List<String> productNames) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: productNames.isEmpty
              ? [
            Text(
              'None',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            ),
          ]
              : productNames.map((name) {
            return Text(
              name,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            );
          }).toList(),
        ),
      );
    }

  // Render quantities in a Column
    Widget _buildQuantityCell(List<String> productQuantities) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: productQuantities.isEmpty
              ? [
            Text(
              '0',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            ),
          ]
              : productQuantities.map((quantity) {
            return Text(
              quantity,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            );
          }).toList(),
        ),
      );
    }
  // New method to render quantities in a Column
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

    Widget _buildDownloadCell(ServiceAgreementModel agreement, ServiceAgreementProvider servicePro) {
      return Selector<ServiceAgreementProvider, bool>(
        selector: (context, provider) => provider.isDownloading(agreement.agreementId),
        builder: (context, isLoading, child) {
          return Align(
            alignment: Alignment.center,
            child: IgnorePointer(
              ignoring: !_isLayoutReady || isLoading,
              child: InkWell(
                onTap: _isLayoutReady && !isLoading
                    ? () async {
                  if (_debounce?.isActive ?? false) _debounce!.cancel();
                  _debounce = Timer(const Duration(milliseconds: 500), () async {
                    servicePro.setDownloading(agreement.agreementId, true);
                    try {
                      final Uint8List pdfBytes = await ServiceAgreementServiceAgreementPDF.createAndDownloadServiceAgreementPdf(agreement: agreement);
                      // Handle PDF download (e.g., save or display)
                      if (kIsWeb) {
                        // Placeholder for web download (replace with actual logic)
                        print("Web PDF download triggered for agreement ${agreement.agreementId}");
                      } else {
                        // Placeholder for mobile download (replace with actual logic)
                        print("Mobile PDF download triggered for agreement ${agreement.agreementId}");
                      }
                    } catch (e) {
                      print("Error generating PDF: $e");
                    } finally {
                      if (mounted) {
                        servicePro.setDownloading(agreement.agreementId, false);
                      }
                    }
                  });
                }
                    : null,
                child: Container(
                  decoration: BoxDecoration(
                    color: blue8ED0,
                    borderRadius: BorderRadius.circular(10),
                  ),
                  padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 12),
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
                      fontSize: font10,
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    }Widget _buildSaleTypeCell(List<String> productSaleTypes) {
      return Container(
        padding: const EdgeInsets.symmetric(vertical: 4),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: productSaleTypes.isEmpty
              ? [
            Text(
              '',
              textAlign: TextAlign.center,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            ),
          ]
              : productSaleTypes.map((saleType) {
            return Text(
              saleType,
              textAlign: TextAlign.center,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
              style: GoogleFonts.poppins(
                fontWeight: wt500,
                fontSize: font12,
                color: black1111,
              ),
            );
          }).toList(),
        ),
      );
    }
  }
