import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/backup.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/home_screen_provider.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/utils/agreement_pdf_export.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/views/widgets/customDropDouwnButton.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../modalClass/modals.dart';

class CustomerExtraServiceAgreementScreen extends StatelessWidget {
  final String? customerId;
  const CustomerExtraServiceAgreementScreen({super.key, this.customerId});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => CustomerCareWebProvider()),
      ],
      child: _ExtraServiceAgreementContent(customerId: customerId),
    );
  }
}

class _ExtraServiceAgreementContent extends StatelessWidget {
  final String? customerId;
  _ExtraServiceAgreementContent({this.customerId});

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
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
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
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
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
                                  color: Colors.white,
                                  border: Border.all(color: Colors.grey),
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Icon(
                                      Icons.calendar_month,
                                      color: grey5454,
                                      size: 24,
                                    ),
                                    const SizedBox(width: 5),
                                    Text(
                                      homeProvider.formattedSelectedMonth,
                                      style: const TextStyle(
                                        fontSize: 15,
                                      ),
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                            const SizedBox(width: 16.0),
                            SizedBox(
                              width: 160,
                              child: DropdownButtonExample(
                                options: const [
                                  'Selected Region',
                                  'All',
                                  'Dubai',
                                  'Sharjah',
                                  'Al Ain',
                                  'Ajman',
                                  'Abu Dhabi'
                                ],
                                initialValue: extraProvider.selectedRegion ??
                                    'Selected Region',
                                onChanged: (value) {
                                  extraProvider.setSelectedRegion(value);
                                },
                              ),
                            ),
                            SizedBox(width: 16.0),
                            SizedBox(
                              width: 160,
                              child: DropdownButtonExample(
                                options: const [
                                  'Selected Rout',
                                  'All',
                                  'Rout 1',
                                  'Rout 2',
                                  'Rout 3'
                                ],
                                initialValue: extraProvider.selectedRoute ??
                                    'Selected Rout',
                                onChanged: (value) {
                                  extraProvider.setSelectedRoute(value);
                                },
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
              Row(
                children: [
                  InkWell(
                    onTap: () => extraProvider.searchAgreements(),
                    child: Container(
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
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        SizedBox(height: 10),
        Flexible(
          fit: FlexFit.tight,
          child: FutureBuilder<List<ServiceAgreementModel>>(
              future: customerId != null
                  ? extraProvider.fetchExtraAgreements(customerId: customerId)
                  : extraProvider.fetchExtraAgreements(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return Center(child: CircularProgressIndicator());
                }

                if (snapshot.hasError) {
                  return Center(child: Text("Error: ${snapshot.error}"));
                }

                final agreements = snapshot.data ?? [];
                print("dfaaaaaaaaaa$agreements");
                print("klnnnnnnnnnnn");

                if (agreements.isEmpty) {
                  return Center(
                      child: Text("No extra service agreements found"));
                }
                print(",mnbvbnm");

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
                  onPressed: extraProvider.extraCurrentPage > 1
                      ? () => extraProvider.previousExtraPage()
                      : null,
                  icon: Icon(Icons.keyboard_arrow_left),
                ),
                Text(
                  "Page ${extraProvider.extraCurrentPage} / ${extraProvider.extraTotalPages}",
                  style: TextStyle(fontSize: 16),
                ),
                IconButton(
                  onPressed: extraProvider.extraCurrentPage <
                          extraProvider.extraTotalPages
                      ? () => extraProvider.nextExtraPage()
                      : null,
                  icon: Icon(Icons.keyboard_arrow_right),
                ),
              ],
            ),
          ),
      ],
    );
  }

  Widget _buildAgreementsTable(
    List<ServiceAgreementModel> agreements, {
    required BuildContext context,
    bool showFullTable = false,
  }) {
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
            agreement.customerType
                .toLowerCase()
                .contains(query) || // Added customer type search
            agreement.region
                .toLowerCase()
                .contains(query) || // Added emirates search
            agreement.route.toLowerCase().contains(query);
      }).toList();
    }

    // Apply region filter
    if (extraProvider.selectedRegion != null &&
        extraProvider.selectedRegion != 'Selected Region' &&
        extraProvider.selectedRegion != 'All') {
      filteredAgreements = filteredAgreements
          .where(
              (agreement) => agreement.region == extraProvider.selectedRegion)
          .toList();
    }

    // Apply route filter
    if (extraProvider.selectedRoute != null &&
        extraProvider.selectedRoute != 'Selected Rout' &&
        extraProvider.selectedRoute != 'All') {
      filteredAgreements = filteredAgreements
          .where((agreement) => agreement.route == extraProvider.selectedRoute)
          .toList();
    }

    // Update total items for pagination
    WidgetsBinding.instance.addPostFrameCallback((_) {
      Provider.of<CustomerCareWebProvider>(context, listen: false).setExtraTotalItems(filteredAgreements.length);
    });
    // extraProvider.setExtraTotalItems(filteredAgreements.length);

    // Apply pagination
    filteredAgreements = filteredAgreements.sublist(
        extraProvider.extraStartIndex,
        extraProvider.extraEndIndex > filteredAgreements.length
            ? filteredAgreements.length
            : extraProvider.extraEndIndex);

    final headings = [
      "SL.No",
      "DSR",
      "Product Type",
      "Extra",
      "Sales Man",
      "Sales Type",
      "Amount",
      "Date Agreements",
      "Time Of Agreements",
      "Remarks",
      "Pdf"
    ];



    return WillPopScope(
      onWillPop: () async => false,
      child: Column(
        children: [
          if (showFullTable)
            Padding(
              padding: const EdgeInsets.symmetric(vertical: 8.0),
              child: Text(
                'Found ${agreements.length} results',
                style: TextStyle(color: grey5454),
              ),
            ),
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: SingleChildScrollView(
                scrollDirection: Axis.vertical,
                child: Table(
                  border: const TableBorder.symmetric(
                    borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(10),
                        topRight: Radius.circular(10)),
                    inside: BorderSide(color: Colors.transparent, width: 1),
                  ),
                  columnWidths: {
                    for (int i = 0; i < headings.length; i++)
                      i: const FixedColumnWidth(150),
                  },
                  children: [
                    _buildTableRow(headings, isHeading: true),
                    ...agreements.asMap().entries.map((entry) {
                      final index = entry.key;
                      final agreement = entry.value;

                      final DateTime dateTime =
                          DateTime.fromMicrosecondsSinceEpoch(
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
                        extraQuantity = agreement.fiveGallonBottle!["QUANTITY"]
                                ?.toString() ??
                            "";
                      } else if (agreement.products != null &&
                          agreement.products!.isNotEmpty) {
                        final firstProductKey = agreement.products!.keys.first;
                        productType = firstProductKey;
                        extraQuantity = agreement.products![firstProductKey]
                                    ["QUANTITY"]
                                ?.toString() ??
                            "";
                      }

                      final saleType = agreement.derivedSaleType.isNotEmpty
                          ? agreement.derivedSaleType
                          : "";

                      final List<String> rowData = [
                        // Calculate serial number based on current page
                        ((extraProvider.extraCurrentPage - 1) *
                                    CustomerCareWebProvider.itemsPerPage +
                                index +
                                1)
                            .toString(),
                        agreement.region,
                        agreement.route,
                        formattedDate,
                        formattedTime,
                        agreement.customerType,
                        agreement.customerName,
                        agreement.customerId,
                        agreement.customerPhone,
                        agreement.dsrBottle.toString(), // DSR field
                        productType,
                        extraQuantity,
                        agreement.addedByName,
                        saleType, // Sale Type
                        "${agreement.totalPrice} AED",
                        "", // Remarks field
                        "Download"
                      ];

                      return _buildTableRow(
                        [
                          (index + 1).toString(),
                          agreement.dsrBottle.toString(),
                          productType,
                          extraQuantity,
                          agreement.addedByName,
                          agreement.derivedSaleType,
                          "${agreement.totalPrice} AED",
                          formattedDate,
                          formattedTime,
                          "",
                          "Download"
                        ],
                        isHeading: false,
                        isOddRow: index % 2 == 1,
                        agreement: agreement,
                      );
                    }).toList(),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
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
            topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
            topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        Widget content;
        if (cell == 'Download' && agreement != null) {
          content = Align(
            alignment: Alignment.centerLeft,
            child: InkWell(
              onTap: () async {
                try {
                  await AgreementPdfExport.generateAndDownloadAgreementPdf(
                    agreement: agreement,
                  );
                } catch (e) {
                  print('Error generating PDF: $e');
                }
              },
              child: Container(
                decoration: BoxDecoration(
                  color: blue8ED0,
                  borderRadius: BorderRadius.circular(10),
                ),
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
}
