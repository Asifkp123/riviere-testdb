import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/models/adminModels.dart';
import 'package:riviere/Modules/Customer%20Care%20(Web)/Controllers/CustomerCareWebMainProvider.dart';
import 'package:riviere/Modules/Customer%20Care%20Manager(web)/widgets/widget_for_customer_care_manager.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

class ActiveCustomersScreen extends StatelessWidget {
  final selectedRouteNotifier = ValueNotifier<String?>(null);

  ScrollController verticalScrollCT = ScrollController();

  @override
  Widget build(BuildContext context) {
    Provider.of<CustomerCareWebMainProvider>(context, listen: false)
        .getCustomerData();
    final provider = Provider.of<CustomerCareWebMainProvider>(context);
    print(provider.customerList.length);
    double screenWidth = MediaQuery.of(context).size.width;
    double screenHeight = MediaQuery.of(context).size.height;
    double baseFontSize = (screenWidth / 1920) * 14;
    double baseIconSize = (screenWidth / 1920) * 20;
    double basePadding = (screenWidth / 1920) * 10;
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 10),
        child: Column(
          children: [
            sizedBoxHT16,
            Container(
              height: height / 10,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                  color: whiteFFFF, borderRadius: BorderRadius.circular(30)),
              child: Padding(
                padding: const EdgeInsets.only(left: 15),
                child: Row(
                  children: [
                    InkWell(
                        onTap: () {
                          Navigator.pop(context);
                        },
                        child: const Icon(
                          Icons.arrow_back_ios_new,
                          color: grey4F4F,
                          size: 15,
                        )),
                    const SizedBox(width: 10),
                    const Text_Widget(
                      text: "Active Customers",
                      fontSize: 14,
                      fontweight: FontWeight.w600,
                      color: black1111,
                    )
                  ],
                ),
              ),
            ),
            sizedBoxHT20,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  width: width / 4.5,
                  height: height / 17,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30),
                    border: Border.all(color: grey9B9B),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        spreadRadius: -0.25,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: TextField(
                    decoration: InputDecoration(
                      prefixIcon: Icon(
                        Icons.search,
                        color: grey9B9B,
                        size: width / 70,
                      ),
                      hintText: "Search Customer Name, ID",
                      hintStyle:
                          TextStyle(color: grey9B9B, fontSize: width / 125),
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(30),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
                sizedBoxWT5,
                Consumer<MainProvider>(builder: (context, value, child) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      value.selectCusFromDate(context);
                    },
                    child: Container(
                      width: width / 9,
                      height: height / 17,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Color(0xFF9B9B9B)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_month_outlined,
                              color: Colors.black, size: width / 70),
                          SizedBox(width: 8),
                          Text_Widget(
                            text: "From Date",
                            fontSize: width / 118,
                            fontweight: FontWeight.w500,
                          )
                        ],
                      ),
                    ),
                  );
                }),
                sizedBoxWT5,
                Consumer<MainProvider>(builder: (context, value, child) {
                  return ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 0,
                      padding: EdgeInsets.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    onPressed: () {
                      value.selectCusToDate(context);
                    },
                    child: Container(
                      width: width / 9,
                      height: height / 17,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Color(0xFF9B9B9B)),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.1),
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                          BoxShadow(
                            color: Colors.black.withOpacity(0.2),
                            blurRadius: 6,
                            spreadRadius: -0.25,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.calendar_month_outlined,
                              color: Colors.black, size: width / 70),
                          SizedBox(width: 8),
                          Text_Widget(
                            text: "To Date",
                            fontSize: width / 118,
                            fontweight: FontWeight.w500,
                          )
                        ],
                      ),
                    ),
                  );
                }),
                sizedBoxWT5,
                buildDropdownField(
                    'Select region',
                    ['Status 1', 'Status 2', 'Status 3'],
                    selectedRouteNotifier, (value) {
                  print("Selected status: $value");
                }, width / 9, height / 17, baseIconSize, baseFontSize),
                sizedBoxWT5,
                buildDropdownField(
                    'Select Route',
                    ['Status 1', 'Status 2', 'Status 3'],
                    selectedRouteNotifier, (value) {
                  print("Selected status: $value");
                }, width / 9, height / 17, baseIconSize, baseFontSize),
                sizedBoxWT5,
                buildDropdownField(
                    'Status',
                    ['Status 1', 'Status 2', 'Status 3'],
                    selectedRouteNotifier, (value) {
                  print("Selected status: $value");
                }, width / 9, height / 17, baseIconSize, baseFontSize),
                sizedBoxWT5,
                Container(
                  width: width / 9,
                  height: height / 17,
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        spreadRadius: -0.25,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(
                        Icons.search,
                        color: whiteFFFF,
                        size: width / 50,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Search",
                        fontSize: width / 118,
                        fontweight: wt500,
                        color: Colors.white,
                      )
                    ],
                  ),
                ),
                sizedBoxWT5,
                // Replay button
                Container(
                  width: width / 35,
                  height: height / 17,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: blue3F9D,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        spreadRadius: -0.25,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    Icons.replay,
                    color: whiteFFFF,
                    size: width / 50,
                  ),
                )
              ],
            ),
            sizedBoxHT20,
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  height: height / 12.5,
                  width: width / 6.2,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Total Customers",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "60,000",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 12.5,
                  width: width / 6.2,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Active",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "55,00",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 12.5,
                  width: width / 6.2,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "On Vacation",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "40,87",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 12.5,
                  width: width / 6.2,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Not Active",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "15,000",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 12.5,
                  width: width / 6.2,
                  decoration: BoxDecoration(
                      color: blueF3FF, borderRadius: BorderRadius.circular(8)),
                  child: Padding(
                    padding: const EdgeInsets.all(5),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                          text: "Deactivated",
                          fontSize: width / 138,
                          fontweight: FontWeight.w500,
                        ),
                        sizedBoxHT5,
                        Text_Widget(
                          text: "12,00",
                          fontSize: width / 98,
                          fontweight: FontWeight.w700,
                          color: blue3F9D,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxWT5,
                Container(
                  height: height / 12.5,
                  width: width / 7.5,
                  decoration: BoxDecoration(
                    color: blue3F9D,
                    borderRadius: BorderRadius.circular(28),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.1),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                      BoxShadow(
                        color: Colors.black.withOpacity(0.2),
                        blurRadius: 6,
                        spreadRadius: -0.25,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Image.asset(
                        "assets/images/excel icon.png",
                        scale: 4.5,
                      ),
                      sizedBoxWT5,
                      Text_Widget(
                        text: "Download",
                        fontSize: width / 108,
                        fontweight: wt500,
                        color: Colors.white,
                      ),
                    ],
                  ),
                ),
              ],
            ),
            sizedBoxHT20,
            Flexible(
              fit: FlexFit.tight,
              child: provider.customerList.isEmpty
                  ? const Center(child: Text("No customers found"))
                  : _buildAgreementsTable(context),
            ),
          ],
        ),
      ),
    );
  }

  // Update the Consumer<MainProvider> part in the table:
  Widget _buildAgreementsTable(BuildContext context) {
    final extraProvider = Provider.of<CustomerCareWebMainProvider>(context);
    final customers = extraProvider.customerList;

    final headings = [
      "SL.No",
      "Region",
      "Route",
      "Customer Name",
      "Customer ID",
      "Joined Date",
      "Mobile Number",
      "Service Day",
      "DSR Bottles",
      "Address",
      "Building Name",
      "Floor Number",
      "Room Number",
      "Date Of Enquiry",
      "Follow Up Date",
      "Customer Status",
    ];

    return Column(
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
                      topRight: Radius.circular(10)),
                  inside: BorderSide(color: Colors.transparent, width: 1),
                ),
                columnWidths: {
                  for (int i = 0; i < headings.length; i++)
                    i: const FixedColumnWidth(150),
                },
                children: [
                  _buildTableRow(headings, isHeading: true),
                  ...List.generate(customers.length, (index) {
                    final customer = customers[index];

                    final formattedJoinedDate = customer.addedDate != null
                        ? "${customer.addedDate!.day.toString().padLeft(2, '0')}/"
                            "${customer.addedDate!.month.toString().padLeft(2, '0')}/"
                            "${customer.addedDate!.year}"
                        : "";

                    final List<String> rowData = [
                      (index + 1).toString(),
                      customer.region,
                      customer.routeNumber,
                      customer.customerName,
                      customer.customerId,
                      formattedJoinedDate,
                      customer.mobileNumber,
                      "Monday",
                      customer.weeklyConsumption.toString(),
                      "${customer.streetName}, ${customer.mainRoad}",
                      customer.buildingName,
                      customer.floor,
                      customer.roomNumber,
                      formattedJoinedDate,
                      formattedJoinedDate,
                      customer.status,
                    ];

                    return _buildTableRow(rowData,
                        isHeading: false,
                        isOddRow: index % 2 == 1,
                        customer: customer);
                  }),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  TableRow _buildTableRow(
    List<String> cells, {
    required bool isHeading,
    bool isOddRow = false,
    CustomerDetails? customer,
  }) {
    return TableRow(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.only(
            topLeft: isHeading ? Radius.circular(10) : Radius.circular(0),
            topRight: isHeading ? Radius.circular(10) : Radius.circular(0)),
        color: isHeading ? blueDDF3 : (isOddRow ? whiteF4F4 : whiteFFFF),
      ),
      children: cells.map((cell) {
        Widget content = Container(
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

        return Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 8),
          child: content,
        );
      }).toList(),
    );
  }
}
