import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:intl/intl.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/activity_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/customers_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/phoneOrder_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/sales_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/serviceAgreements_Screen.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showShiftLocationDialog.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/TextFormField_Widget.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/iconTextButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Customer App/Customer Controller/CustomerApp Controller.dart';
import '../../../Sales Executive/controller/serviceAgreementControllerForSE.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../SalesManager/modelsScreen/percentage_Model.dart';
import '../../../SalesManager/views/Customers/views/Customer HomeScreen/Customer Details/CustomerDetails_Activity.dart';
import '../../../Salesman/Dialogs/markVacation.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../Salesman/views/customerScreen/views/customerDetailsScreen/in_hand_product_for_salesman.dart';
import '../../../Salesman/views/customerScreen/views/customerDetailsScreen/phoneOrdersScreen_ForSalesman.dart';
import '../../../Salesman/views/customerScreen/views/customerDetailsScreen/salesScreen_ForSalesman.dart';
import '../../controllers/admin_controllers.dart';

class ViewExisitingCustomerDetails extends StatelessWidget {
  CustomerDetailsModel? data;
  CustomerModel? exData;
  String addedById;
  String addedByName;
  String addedByPhone;
  String fromWhere;

  ViewExisitingCustomerDetails(
      {super.key,
      this.data,
      this.exData,
      required this.addedById,
      required this.addedByName,
      required this.addedByPhone,
      required this.fromWhere});

  int selectedindex = 0;

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height / 5),
        child: Container(
          color: clFFFFFF,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Appbar_Widget(
                title: 'Existing Customer Details',
                onBackPressed: () {
                  Navigator.pop(context);
                },
                height: height / 12.7,
              ),
              Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 10,
                ),
                child: Consumer2<MainProvider, CustomerProvider>(
                    builder: (context, mainPro, custPro, child) {
                  return Row(
                    children: [
                      Expanded(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            mainPro.changeCustomerTabStatus(true);
                            custPro.calculateNextDay(
                                days: data!.serviceDay.join(","));
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: mainPro.isExistingCustomerTab
                                  ? blue3F9D
                                  : greyF3F3,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "Existing Customer",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: mainPro.isExistingCustomerTab
                                    ? clFFFFFF
                                    : black1111,
                              ),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: InkWell(
                          borderRadius: BorderRadius.circular(20),
                          onTap: () {
                            mainPro.changeCustomerTabStatus(false);
                            custPro.calculateNextDay(
                                days: exData!.deliveryDay.join(","));
                          },
                          child: Container(
                            alignment: Alignment.center,
                            padding: const EdgeInsets.symmetric(
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              color: !mainPro.isExistingCustomerTab
                                  ? blue3F9D
                                  : greyF3F3,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Text(
                              "New Customer",
                              style: GoogleFonts.poppins(
                                fontSize: 13,
                                fontWeight: FontWeight.w500,
                                color: !mainPro.isExistingCustomerTab
                                    ? clFFFFFF
                                    : black1111,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                }),
              ),
            ],
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer2<MainProvider, SalesExecutiveProvider>(
                  builder: (context, value, v10, child) {
                var isChangeTab = value.isExistingCustomerTab;
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  margin: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: grey.withOpacity(0.1),
                        spreadRadius: 0.5,
                        blurRadius: 1,
                        offset: const Offset(0, 1),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      sizedBoxHT10,

                      Row(
                        children: [
                          /// CUSTOMER STATUS
                          Expanded(
                            child: _summaryCard(
                              title: "Customer Status",
                              value: isChangeTab
                                  ? data!.customerStatus ?? "-"
                                  : exData!.customerStatus ?? "-",
                              valueColor: (isChangeTab
                                          ? data!.customerStatus
                                          : exData!.customerStatus) ==
                                      "ACTIVE"
                                  ? greenCB00
                                  : redE3000,
                            ),
                          ),
                          sizedBoxWT8,

                          /// WEEKLY AVG
                          Expanded(
                            child: _summaryCard(
                              title: "Weekly Average Consumption",
                              value: isChangeTab
                                  ? context
                                      .watch<CustomerDetailsProvider>()
                                      .weeklyAverage
                                      .toString()
                                  : "0",
                              valueColor: blue8ED0,
                            ),
                          ),
                          sizedBoxWT8,

                          /// CUSTOMER PRICE  ✅ NEW (like image)
                          Expanded(
                            child: _summaryCard(
                              title: "Customer Price",
                              value: isChangeTab
                                  ? "${data!.customerPrice.toStringAsFixed(2)} AED"
                                  : "${exData!.customerPrice.toStringAsFixed(2)} AED",
                              valueColor: blue3F9D,
                            ),
                          ),
                        ],
                      ),

                      sizedBoxHT10,
                      LayoutBuilder(
                        builder: (context, constraints) {
                          final isWide = constraints.maxWidth > 600;

                          return Wrap(
                            spacing: 20,
                            runSpacing: 16,
                            children: [
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Customer Name",
                                  value: isChangeTab
                                      ? data!.customerName ?? '-'
                                      : exData!.customerName ?? "-",
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  context: context,
                                  title: "Customer Code",
                                  value: isChangeTab
                                      ? (data?.customerCode != null &&
                                              data!.customerCode.trim().isNotEmpty
                                          ? data!.customerCode.trim()
                                          : "-")
                                      : (exData?.customerCode != null &&
                                              exData!.customerCode.trim().isNotEmpty
                                          ? exData!.customerCode.trim()
                                          : "-"),
                                  showCopy: true,
                                  copyMessage: "Customer Code copied",
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Customer Category",
                                  value: isChangeTab
                                      ? (data?.classification != null &&
                                              data!.classification.trim().isNotEmpty
                                          ? data!.classification
                                          : "-")
                                      : (exData?.customerCategory != null &&
                                              exData!.customerCategory.trim().isNotEmpty
                                          ? exData!.customerCategory
                                          : "-"),
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Customer Type",
                                  value: isChangeTab
                                      ? _getCustomerTypeForExisting(data)
                                      : _getCustomerTypeForNew(exData),
                                ),
                              ),
                              if (isChangeTab &&
                                  data?.customerStatus != null &&
                                  data!.customerStatus.trim().toUpperCase() != "ACTIVE")
                                SizedBox(
                                  width: isWide
                                      ? constraints.maxWidth / 3 - 20
                                      : constraints.maxWidth,
                                  child: infoTile(
                                    title: "In-Active Date",
                                    value: isChangeTab
                                        ? (data?.inActiveDate != null
                                            ? outputDateFormat.format(data!.inActiveDate!)
                                            : "-")
                                        : "-",
                                  ),
                                ),
                              ..._getCustomerPhones(isChangeTab).isNotEmpty
                                  ? _getCustomerPhones(isChangeTab)
                                      .asMap()
                                      .entries
                                      .map((entry) {
                                      final index = entry.key;
                                      final label = index == 0
                                          ? "Phone Number 1"
                                          : index == 1
                                              ? "Phone Number 2"
                                              : index == 2
                                                  ? "Phone Number 3"
                                                  : "Phone Number ${index + 1}";
                                      return SizedBox(
                                        width: isWide
                                            ? constraints.maxWidth / 3 - 20
                                            : constraints.maxWidth,
                                        child: infoTile(
                                          context: context,
                                          title: label,
                                          value: entry.value,
                                          showCopy: true,
                                          copyMessage: "$label copied",
                                        ),
                                      );
                                    }).toList()
                                  : [
                                      SizedBox(
                                        width: isWide
                                            ? constraints.maxWidth / 3 - 20
                                            : constraints.maxWidth,
                                        child: infoTile(
                                          context: context,
                                          title: "Mobile Number",
                                          value: '-',
                                        ),
                                      ),
                                    ],
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Building Name",
                                  value: isChangeTab
                                      ? (data?.buildingName == null ||
                                              data!.buildingName
                                                  .trim()
                                                  .isEmpty ||
                                              data!.buildingName
                                                      .toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : data!.buildingName)
                                      : (exData?.buildingName == null ||
                                              exData!.buildingName
                                                  .trim()
                                                  .isEmpty ||
                                              exData!.buildingName
                                                      .toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : exData!.buildingName),
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Building Number",
                                  value: isChangeTab
                                      ? (data?.buildingNumber == null ||
                                              data!.buildingNumber
                                                  .trim()
                                                  .isEmpty ||
                                              data!.buildingNumber
                                                      .toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : data!.buildingNumber)
                                      : (exData?.buildingNumber == null ||
                                              exData!.buildingNumber
                                                  .trim()
                                                  .isEmpty ||
                                              exData!.buildingNumber
                                                      .toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : exData!.buildingNumber),
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Region",
                                  value: isChangeTab
                                      ? (data?.region == null ||
                                              data!.region.trim().isEmpty ||
                                              data!.region.toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : data!.region)
                                      : (exData?.region == null ||
                                              exData!.region.trim().isEmpty ||
                                              exData!.region.toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : exData!.region),
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Route",
                                  value: isChangeTab
                                      ? (data?.route == null ||
                                              data!.route.trim().isEmpty ||
                                              data!.route.toLowerCase() == 'nil'
                                          ? '-'
                                          : data!.route)
                                      : (exData?.routeNumber == null ||
                                              exData!.routeNumber
                                                  .trim()
                                                  .isEmpty ||
                                              exData!.routeNumber
                                                      .toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : exData!.routeNumber),
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Floor",
                                  value: isChangeTab
                                      ? (data?.floor == null ||
                                              data!.floor.trim().isEmpty ||
                                              data!.floor.toLowerCase() == 'nil'
                                          ? '-'
                                          : data!.floor)
                                      : (exData?.floor == null ||
                                              exData!.floor.trim().isEmpty ||
                                              exData!.floor.toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : exData!.floor),
                                ),
                              ),
                              SizedBox(
                                width: isWide
                                    ? constraints.maxWidth / 3 - 20
                                    : constraints.maxWidth,
                                child: infoTile(
                                  title: "Room Number",
                                  value: isChangeTab
                                      ? (data?.roomNumber == null ||
                                              data!.roomNumber.trim().isEmpty ||
                                              data!.roomNumber.toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : data!.roomNumber)
                                      : (exData?.roomNumber == null ||
                                              exData!.roomNumber
                                                  .trim()
                                                  .isEmpty ||
                                              exData!.roomNumber
                                                      .toLowerCase() ==
                                                  'nil'
                                          ? '-'
                                          : exData!.roomNumber),
                                ),
                              ),
                            ],
                          );
                        },
                      ),
                      sizedBoxHT10,
                      // Expanded content
                      if (value.isExpanded || !isChangeTab)
                        LayoutBuilder(
                          builder: (context, constraints) {
                            final isWide = constraints.maxWidth > 700;
                            final itemWidth = isWide
                                ? constraints.maxWidth / 3 - 20
                                : constraints.maxWidth;

                            return Wrap(
                              spacing: 20,
                              runSpacing: 16,
                              children: [
                                /// --- BASIC DETAILS ---
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Bottle Price",
                                    value: isChangeTab
                                        ? "${data!.customerPrice.toStringAsFixed(2)} AED"
                                        : "${exData!.customerPrice.toStringAsFixed(2)} AED",
                                  ),
                                ),
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Customer ID",
                                    value: isChangeTab
                                        ? data!.customerId ?? "Nil"
                                        : exData!.customerId ?? "Nil",
                                  ),
                                ),
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Service Day",
                                    value: isChangeTab
                                        ? data!.serviceDay.join(', ')
                                        : exData!.deliveryDay.join(', '),
                                  ),
                                ),

                                Consumer<CustomerProvider>(
                                    builder: (context, values, child) {
                                  return SizedBox(
                                    width: itemWidth,
                                    child: infoTile(
                                      title: "Next Service Date",
                                      value: values.nextDateString,
                                    ),
                                  );
                                }),

                                /// --- PHONE NUMBERS ---
                                ..._getCustomerPhones(isChangeTab).length > 1
                                    ? _getCustomerPhones(isChangeTab)
                                        .asMap()
                                        .entries
                                        .where((e) => e.key > 0)
                                        .map((entry) {
                                        final index = entry.key;
                                        final label = index == 1
                                            ? "Second Mobile Number"
                                            : index == 2
                                                ? "Third Mobile Number"
                                                : index == 3
                                                    ? "Fourth Mobile Number"
                                                    : "Mobile Number ${index + 1}";
                                        return SizedBox(
                                          width: itemWidth,
                                          child: infoTile(
                                            context: context,
                                            title: label,
                                            value: entry.value,
                                            showCopy: true,
                                            copyMessage: "$label copied",
                                          ),
                                        );
                                      }).toList()
                                    : [],

                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    context: context,
                                    title: "WhatsApp Number",
                                    value: isChangeTab
                                        ? data!.whatsappNumber
                                        : exData!.whatsappNumber,
                                    showCopy: true,
                                    copyMessage: "WhatsApp Number copied",
                                  ),
                                ),
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Email ID",
                                    value: isChangeTab
                                        ? data!.email.isNotEmpty
                                            ? data!.email
                                            : "NIL"
                                        : exData!.emailId.isNotEmpty
                                            ? exData!.emailId
                                            : "NIL",
                                  ),
                                ),
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Location",
                                    value: isChangeTab
                                        ? data!.location
                                        : exData!.location,
                                  ),
                                ),
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Building Location",
                                    value: isChangeTab
                                        ? data!.buildingLocation.isNotEmpty
                                            ? data!.buildingLocation
                                            : "Nil"
                                        : exData!.buildingLocation.isNotEmpty
                                            ? exData!.buildingLocation
                                            : "Nil",
                                  ),
                                ),

                                /// --- CORPORATE CUSTOMER ---
                                if ((isChangeTab
                                        ? data!.classification
                                        : exData!.customerCategory) ==
                                    "Corporate Customer") ...[
                                  SizedBox(
                                    width: itemWidth,
                                    child: infoTile(
                                      title: "Credit Limit",
                                      value:
                                          isChangeTab ? data!.creditLimit : "-",
                                    ),
                                  ),
                                  SizedBox(
                                    width: itemWidth,
                                    child: infoTile(
                                      title: "Payment Mode",
                                      value:
                                          isChangeTab ? data!.paymentMode : "-",
                                    ),
                                  ),
                                  SizedBox(
                                    width: itemWidth,
                                    child: infoTile(
                                      title: "Payment Terms",
                                      value:
                                          isChangeTab ? data!.paymentTerm : "-",
                                    ),
                                  ),
                                  SizedBox(
                                    width: itemWidth,
                                    child: infoTile(
                                      title: "Credit Customer",
                                      value: isChangeTab
                                          ? data!.isCreditCustomer
                                          : "-",
                                    ),
                                  ),
                                ],

                                /// --- ADDRESS ---
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Street Name",
                                    value: isChangeTab
                                        ? data!.streetName
                                        : exData!.streetName,
                                  ),
                                ),
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Main Road",
                                    value: isChangeTab
                                        ? data!.mainRoad
                                        : exData!.mainRoad,
                                  ),
                                ),

                                /// --- SALES ---
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Salesman",
                                    value: "N/A",
                                  ),
                                ),
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Sales Executive",
                                    value: isChangeTab
                                        ? data!.addedByName
                                        : exData!.addedByName,
                                  ),
                                ),

                                /// --- SUPPLIER ---
                                SizedBox(
                                  width: itemWidth,
                                  child: infoTile(
                                    title: "Previous Supplier",
                                    value: data!.previousSupplier,
                                  ),
                                ),

                                /// --- FOC ---
                                if (int.tryParse(
                                        v10.enquiryCustomerFOCBottleCt.text) !=
                                    data!.approvedFocBottles)
                                  SizedBox(
                                    width: itemWidth,
                                    child: infoTile(
                                      title: "Requested Bottles",
                                      value:
                                          v10.enquiryCustomerFOCBottleCt.text,
                                    ),
                                  ),

                                if (data!.approvedFocBottles > 0)
                                  SizedBox(
                                    width: itemWidth,
                                    child: infoTile(
                                      title: "Total FOC Bottles",
                                      value: isChangeTab
                                          ? data!.approvedFocBottles.toString()
                                          : "-",
                                    ),
                                  ),

                                /// --- REMARKS (FULL WIDTH) ---
                                SizedBox(
                                  width: constraints.maxWidth,
                                  child: infoTile(
                                    title: "Remarks",
                                    value: isChangeTab
                                        ? data!.remarks
                                        : exData!.remarks,
                                  ),
                                ),
                                if (isChangeTab)
                                  SizedBox(
                                    width: constraints.maxWidth,
                                    child: infoTile(
                                      title: "Joined date",
                                      value: data?.joinedDate == null
                                          ? ""
                                          : DateFormat('d MMMM yyyy')
                                              .format(data!.joinedDate!),
                                    ),
                                  ),
                              ],
                            );
                          },
                        ),

                      isChangeTab
                          ? Align(
                              alignment: Alignment.center,
                              child: InkWell(
                                  onTap: () {
                                    value
                                        .toggle(); // Toggle function from provider
                                  },
                                  child: Container(
                                    margin:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    height: height / 20,
                                    width: width / 1,
                                    decoration: BoxDecoration(
                                        color: whiteF7F7,
                                        borderRadius:
                                            BorderRadius.circular(10)),
                                    child: Center(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Image.asset(
                                            "assets/images/foldIcon.png",
                                            scale: 4,
                                          ),
                                          const SizedBox(
                                            width: 5,
                                          ),
                                          Text_Widget(
                                            text: value.isExpanded
                                                ? "View Less"
                                                : "View More",
                                            fontSize: 16,
                                            color: blue3F9D,
                                            fontweight: wt500,
                                            // textAlign: TextAlign.center,
                                          ),
                                        ],
                                      ),
                                    ),
                                  )

                                  // Container(
                                  //     margin: EdgeInsets.symmetric(vertical: 8),
                                  //     padding: const EdgeInsets.all(5),
                                  //     width: width / 1.2,
                                  //     alignment: Alignment.center,
                                  //     decoration: BoxDecoration(
                                  //       borderRadius: BorderRadius.circular(8),
                                  //       color: greyF4F5,
                                  //     ),
                                  //     child: Row(
                                  //       mainAxisAlignment: MainAxisAlignment.center,
                                  //       children: [
                                  //         value.isExpanded
                                  //             ? Image.asset(
                                  //                 'assets/icons/compactModeIcon.png',
                                  //                 scale: 3,
                                  //                 color: blue3F9D,
                                  //               )
                                  //             : Image.asset(
                                  //                 'assets/icons/ExpandModeIcon.png',
                                  //                 scale: 3,
                                  //                 color: blue3F9D,
                                  //               ),
                                  //         sizedBoxWT5,
                                  //         Text_Widget(
                                  //           text: value.isExpanded ? 'Compact' : 'Expand',
                                  //           fontSize: font16,
                                  //           color: blue3F9D,
                                  //         ),
                                  //       ],
                                  //     )),
                                  ),
                            )
                          : const SizedBox.shrink(),
                    ],
                  ),
                );
              }),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child:
                    Consumer<MainProvider>(builder: (context, mainPro, child) {
                  var isChangeTab = mainPro.isExistingCustomerTab;
                  if (isChangeTab) {
                    return Column(
                      children: [
                        Consumer<CustomerDetailsProvider>(
                            builder: (context25, customerPro, child) {
                          return InkWell(
                            onTap: () {
                              customerPro
                                  .fetchCustomerActivities(data!.customerId);
                              callNext(
                                  CustomerDetailsActivity(
                                    customerId: data!.customerId,
                                    from: "9999999",
                                  ),
                                  context);

                              // Navigator.push(
                              //   context,
                              //   MaterialPageRoute(
                              //       builder: (context) => ActivityScreen()),
                              // );
                            },
                            child: Container(
                              padding: const EdgeInsets.only(left: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: "Activity",
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Icon(
                                      Icons.navigate_next_outlined,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        }),
                        sizedBoxHT20,
                        Consumer<CustomerDetailsProvider>(
                            builder: (context25, customerPro, child) {
                          return InkWell(
                            onTap: () {
                              DateTime day = DateTime.now();
                              DateTime firstDate =
                                  DateTime(day.year, day.month, day.day);
                              DateTime endDate = DateTime(day.year, day.month,
                                  day.day, 23, 59, 59, 999);
                              customerPro.setSalesFromDate(day);
                              customerPro.setSalesToDate(day);
                              customerPro.fetchSalesForCustomer(
                                  data!.customerId ?? "", firstDate, endDate);
                              callNext(
                                  SalesScreenForSalesman(
                                    customerId: data!.customerId ?? "",
                                  ),
                                  context);
                            },
                            child: Container(
                              padding: const EdgeInsets.only(left: 15),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(14),
                                color: whiteFFFF,
                              ),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: "Sales",
                                    fontSize: font14,
                                  ),
                                  const Spacer(),
                                  const Padding(
                                    padding: EdgeInsets.all(10),
                                    child: Icon(
                                      Icons.navigate_next_outlined,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        }),
                      ],
                    );
                  } else {
                    return const SizedBox.shrink();
                  }
                }),
              ),
              sizedBoxHT8,
              Consumer2<CustomerDetailsProvider, MainProvider>(
                  builder: (context25, customerPro, mainPro, child) {
                var isChangeTab = mainPro.isExistingCustomerTab;
                if (isChangeTab) {
                  return InkWell(
                    onTap: () {
                      DateTime day = DateTime.now();
                      DateTime firstDate =
                          DateTime(day.year, day.month, day.day);
                      DateTime endDate = DateTime(
                          day.year, day.month, day.day, 23, 59, 59, 999);
                      customerPro.fetchPhoneOrdersForCustomer(
                          data!.customerId, firstDate, endDate);
                      customerPro.defaultPhoneOrderDate(day);
                      callNext(
                          PhoneOrderScreenForSalesman(
                            customerId: data!.customerId,
                          ),
                          context);
                    },
                    // onTap: () => Navigator.push(
                    //     context,
                    //     MaterialPageRoute(
                    //       builder: (context) => PhoneOrderScreen(),
                    //     )),
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding:
                          const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: blueF0FF,
                            child: ImageIcon(
                                AssetImage('assets/icons/order.png'),
                                color: blue66FF,
                                size: 23),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Phone Order",
                            fontSize: font14,
                          ),
                          const Spacer(),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.navigate_next_outlined,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }),

              /// yasar commented
              // Consumer<CustomerDetailsProvider>(
              //   builder: (context21,customerPro,child) {
              //     return InkWell(
              //       onTap: () async {
              //         customerPro.clearLocationFormFields(context);
              //           final prefs = await SharedPreferences.getInstance();
              //           String? loginUserId = prefs.getString('userId');
              //           String? loginUserName = prefs.getString('userName');
              //           String?loginPhoneNumber = prefs.getString('phoneNumber');
              //           callNext(
              //               ShiftLocationForSalesMan(
              //                 customerId: data!.customerId,
              //                 regionId: data!.regionId,
              //                 addedById: loginUserId!,
              //                 addedByName: loginUserName!,
              //                 addedByPhone:loginPhoneNumber!,
              //                 addedByType: "SALES_EXECUTIVE",
              //               ),
              //               context);
              //           // showShiftLocationDialog(context);
              //         // showShiftLocationDialog(context);
              //       },
              //       child: Container(
              //         margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //         padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //         decoration: BoxDecoration(
              //           borderRadius: BorderRadius.circular(8),
              //           color: whiteFFFF,
              //         ),
              //         child: Row(
              //           children: [
              //             const CircleAvatar(
              //               backgroundColor: blueFAFC,
              //               child: ImageIcon(
              //                   AssetImage('assets/icons/shiftCustomer_Icon.png'),
              //                   color: blueC6E1,
              //                   size: 20),
              //             ),
              //             sizedBoxWT10,
              //             Text_Widget(
              //               text: "Shift Customer",
              //               fontSize: font14,
              //             ),
              //             const Spacer(),
              //             IconButton(
              //               onPressed: (){},
              //               icon: const Icon(
              //                 Icons.navigate_next_outlined,
              //               ),
              //             ),
              //           ],
              //         ),
              //       ),
              //     );
              //   }
              // ),

              // InkWell(
              //   onTap: () {
              //     showDeactivateCustomersDialog(context);
              //   },
              //   child: Container(
              //     margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              //     padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
              //     decoration: BoxDecoration(
              //       borderRadius: BorderRadius.circular(8),
              //       color: whiteFFFF,
              //     ),
              //     child: Row(
              //       children: [
              //         const CircleAvatar(
              //           backgroundColor: redDE6E6,
              //           child: ImageIcon(
              //               AssetImage(
              //                   'assets/icons/deactivateCustomer_Icon.png'),
              //               color: red70000,
              //               size: 20),
              //         ),
              //         sizedBoxWT10,
              //         Text_Widget(
              //           text: "Deactivate Customer",
              //           fontSize: font14,
              //         ),
              //         const Spacer(),
              //         IconButton(
              //           onPressed: () => showDeactivateCustomersDialog(context),
              //           icon: Icon(
              //             Icons.navigate_next_outlined,
              //           ),
              //         ),
              //       ],
              //     ),
              //   ),
              // ),

              ///service agreement
              Consumer2<ServiceAgreementProviderForSE, MainProvider>(
                  builder: (context55, serviceProvider, mainPro, child) {
                var isChangeTab = mainPro.isExistingCustomerTab;
                if (isChangeTab) {
                  return InkWell(
                    onTap: () {
                      serviceProvider.fetchServiceAgreementsForCustomer(
                          data!.customerId, "NEW");
                      callNext(
                          ServiceAgreementsScreen(
                            customerId: data!.customerId,
                          ),
                          context);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding:
                          const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: greenFCE6,
                            child: ImageIcon(
                                AssetImage(
                                    'assets/icons/serviceAgreements_Icon.png'),
                                color: greenE100,
                                size: 20),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "Service Agreements",
                            fontSize: font14,
                          ),
                          const Spacer(),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.navigate_next_outlined,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }),
              Consumer2<CustomerDetailsProvider, MainProvider>(
                  builder: (context25, customerPro, mainPro, child) {
                var isChangeTab = mainPro.isExistingCustomerTab;
                if (isChangeTab) {
                  return InkWell(
                    onTap: () {
                      customerPro.loadInHandProductData(data!.customerId);
                      callNext(const InHandProductForSalesman(), context);
                      // callNext(const InhandProductsForExecutive(), context);
                    },
                    child: Container(
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding:
                          const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8),
                        color: whiteFFFF,
                      ),
                      child: Row(
                        children: [
                          const CircleAvatar(
                            backgroundColor: violet00DA,
                            child: ImageIcon(
                                AssetImage(
                                  'assets/icons/inHandIcon.png',
                                ),
                                color: violet100DA,
                                size: 20),
                          ),
                          sizedBoxWT10,
                          Text_Widget(
                            text: "In Hand Products",
                            fontSize: font14,
                          ),
                          const Spacer(),
                          const Padding(
                            padding: EdgeInsets.all(8.0),
                            child: Icon(
                              Icons.navigate_next_outlined,
                            ),
                          )
                        ],
                      ),
                    ),
                  );
                } else {
                  return const SizedBox.shrink();
                }
              }),

              sizedBoxHT10,
            ],
          ),
        ),
      ),
    );
  }

  Widget infoTile({
    required String title,
    required String value,
    CrossAxisAlignment align = CrossAxisAlignment.start,
    bool showCopy = false,
    String? copyValue,
    String? copyMessage,
    BuildContext? context,
  }) {
    final displayValue = value.trim().isNotEmpty ? value : "Nil";
    final textToCopy = (copyValue ?? value).trim();
    final canCopy = showCopy &&
        textToCopy.isNotEmpty &&
        textToCopy != '-' &&
        textToCopy.toLowerCase() != 'nil' &&
        textToCopy.toLowerCase() != 'null';

    return Column(
      crossAxisAlignment: align,
      children: [
        Text_Widget(
          text: title,
          color: grey9B9B,
          fontSize: font12,
        ),
        sizedBoxHT5,
        if (canCopy)
          Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Flexible(
                child: Text_Widget(
                  text: displayValue,
                  fontSize: font14,
                ),
              ),
              const SizedBox(width: 6),
              Tooltip(
                message: "Copy",
                child: InkWell(
                  borderRadius: BorderRadius.circular(4),
                  onTap: () {
                    Clipboard.setData(ClipboardData(text: textToCopy));
                    if (context != null) {
                      ScaffoldMessenger.of(context).hideCurrentSnackBar();
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(
                            copyMessage ?? '$title copied',
                          ),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  child: const Padding(
                    padding: EdgeInsets.all(2.0),
                    child: Icon(
                      Icons.copy_rounded,
                      size: 16,
                      color: blue3F9D,
                    ),
                  ),
                ),
              ),
            ],
          )
        else
          Text_Widget(
            text: displayValue,
            fontSize: font14,
          ),
      ],
    );
  }

  List<String> _getCustomerPhones(bool isChangeTab) {
    final rawList = (isChangeTab
            ? data?.customerPhoneNumbers
            : exData?.customerPhoneNumbers) ??
        [];
    List<String> phoneList = rawList
        .map((e) => e?.toString().trim() ?? '')
        .where((s) =>
            s.isNotEmpty &&
            s != '-' &&
            s.toLowerCase() != 'nil' &&
            s.toLowerCase() != 'null')
        .toList();

    final singlePhone = (isChangeTab
            ? (data?.customerPhone ?? '')
            : (exData?.customerPhone ?? ''))
        .trim();

    if (singlePhone.isNotEmpty &&
        singlePhone != '-' &&
        singlePhone.toLowerCase() != 'nil' &&
        singlePhone.toLowerCase() != 'null' &&
        !phoneList.contains(singlePhone)) {
      phoneList.insert(0, singlePhone);
    }
    return phoneList;
  }

  String _getCustomerTypeForExisting(CustomerDetailsModel? d) {
    if (d == null) return "-";
    final explicitType = d.customerType.trim();
    if (explicitType.isNotEmpty &&
        explicitType != '-' &&
        explicitType.toLowerCase() != 'none') {
      return explicitType;
    }
    List<String> types = [];
    if (d.oneTimeCustomer.trim().toUpperCase() == 'YES') {
      types.add('One Time Customer');
    }
    if (d.isPetBottleCustomer.trim().toUpperCase() == 'YES') {
      types.add('Pet Bottle Customer');
    }
    if (d.isCreditCustomer.trim().toUpperCase() == 'YES') {
      types.add('Credit Customer');
    }
    if (types.isNotEmpty) {
      return types.join(', ');
    }
    return "-";
  }

  String _getCustomerTypeForNew(CustomerModel? ed) {
    if (ed == null) return "-";
    final explicitType = ed.customerType.trim();
    if (explicitType.isNotEmpty &&
        explicitType != '-' &&
        explicitType.toLowerCase() != 'none') {
      return explicitType;
    }
    return "-";
  }

  String calculateNextServiceDate(var serviceDays) {
    try {
      DateTime now = DateTime.now();
      Map<String, int> dayMap = {
        'monday': 1,
        'tuesday': 2,
        'wednesday': 3,
        'thursday': 4,
        'friday': 5,
        'saturday': 6,
        'sunday': 7,
      };

      if (serviceDays.isEmpty) return "No service day";

      int? minDays;
      for (var day in data!.serviceDay) {
        String serviceDayLower = day.toString().toLowerCase();
        int? targetWeekday = dayMap[serviceDayLower];
        if (targetWeekday == null) continue;
        int currentWeekday = now.weekday;
        int daysUntilTarget = (targetWeekday - currentWeekday) % 7;
        if (daysUntilTarget == 0) daysUntilTarget = 7;
        if (minDays == null || daysUntilTarget < minDays) {
          minDays = daysUntilTarget;
        }
      }

      if (minDays == null) return "Invalid service day";

      DateTime nextServiceDate = now.add(Duration(days: minDays));
      return "${nextServiceDate.day.toString().padLeft(2, '0')}/${nextServiceDate.month.toString().padLeft(2, '0')}/${nextServiceDate.year}";
    } catch (e) {
      return "Date calculation error";
    }
  }

  void showRegisterComplaintDialog(
      BuildContext context, CustomerDetailsModel customerData) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    final exe = Provider.of<SalesExecutiveProvider>(context, listen: false);
    String selectedBottleProductId = "";
    List<String> selectedComplaints = [];
    List<String> selectedWaterQualityIssues = [];
    List<String> selectedBottleQualityIssues = [];
    List<String> selectedDeliveryProblems = [];
    List<String> selectedSalesmanBehavior = [];
    List<String> selectedSubscriptionIssues = [];
    List<String> selectedCoolerProblems = [];
    List<String> selectedBottleDispenserIssue = [];
    int bottleCount = 0;
    String? selectedBottleType = '';

    TextEditingController complaintDetailsController = TextEditingController();

    showDialog(
      context: context,
      builder: (BuildContext context) {
        return Dialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 15),
          backgroundColor: whiteF1F1,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20.0),
          ),
          child: StatefulBuilder(
            builder: (context, setState) {
              bool isReplacementSelected =
                  selectedComplaints.contains('Replacement');
              bool isQualitySelected = selectedComplaints.contains('Quality');
              bool isServiceSelected =
                  selectedComplaints.contains('Service Issue');
              bool isEquipmentIssueSelected =
                  selectedComplaints.contains('Equipment Issue');
              bool isSupportAgentSelected =
                  selectedComplaints.contains('Support Agent');
              bool isOtherSelected = selectedComplaints.contains('Other');
              bool isWaterQualitySelected =
                  selectedBottleType == 'Water Quality';
              bool isBottleQualitySelected =
                  selectedBottleType == 'Bottle Quality';
              bool isDeliveryProblemsSelected =
                  selectedBottleType == 'Delivery Problems';
              bool isSalesmanBehaviorSelected =
                  selectedBottleType == 'Salesman Behavior';
              bool isSubscriptionIssuesSelected =
                  selectedBottleType == 'Subscription Issues';
              bool isCoolerProblemsSelected =
                  selectedBottleType == 'Cooler Problems';
              bool isBottleDispenserSelected =
                  selectedBottleType == 'Bottle Dispenser Issues';

              return Container(
                width: width,
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: SingleChildScrollView(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Center(
                        child: Text(
                          'Register Complaint',
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),
                      Wrap(
                        spacing: 10,
                        runSpacing: 10,
                        children: [
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Quality'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Service Issue'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Equipment Issue'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Support Agent'),
                          _buildSelectableComplaintType(context, setState,
                              selectedComplaints, 'Replacement'),
                          _buildSelectableComplaintType(
                              context, setState, selectedComplaints, 'Other'),
                        ],
                      ),

                      if (isReplacementSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Replacement Product', fontSize: 11),
                        sizedBoxHT10,
                        if (customerData.fiveGallonBottle != null)
                          Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = "Five Gallon Bottle";
                                    selectedBottleProductId =
                                        exe.fiveGallonList.isNotEmpty
                                            ? exe.fiveGallonList.first.productId
                                            : '';
                                    print("productid,,,,,,,,,,,,,,," +
                                        selectedBottleProductId);
                                  });
                                },
                                child: Container(
                                  width: width,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Five Gallon Bottle",
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: blue3F9D, width: 1),
                                          shape: BoxShape.circle,
                                          color: selectedBottleType ==
                                                  "Five Gallon Bottle"
                                              ? blue3F9D
                                              : Colors.transparent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                              sizedBoxHT10,
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 10, vertical: 10),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  children: [
                                    Text_Widget(
                                      text: 'Bottle Count',
                                      fontSize: 14,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    const Spacer(),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          if (bottleCount > 0) {
                                            bottleCount--;
                                          }
                                        });
                                      },
                                      child: Container(
                                        height: 30,
                                        width: 30,
                                        decoration: const BoxDecoration(
                                          color: blueF3FF,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(Icons.remove, size: 20),
                                      ),
                                    ),
                                    const SizedBox(width: 8),
                                    Text_Widget(
                                      text: '$bottleCount',
                                      fontSize: 17,
                                      fontweight: wt400,
                                      color: black1111,
                                    ),
                                    const SizedBox(width: 8),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          bottleCount++;
                                        });
                                      },
                                      child: Container(
                                        height: 30,
                                        width: 30,
                                        decoration: const BoxDecoration(
                                          color: blueF3FF,
                                          shape: BoxShape.circle,
                                        ),
                                        child: Icon(Icons.add),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ...customerData.products.entries.map((entry) {
                          final product = entry.value as ProductsModel;
                          if (product.productCategory == 'Pet Bottles' ||
                              product.productCategory == 'Others' ||
                              product.productName == 'Cup Holder' ||
                              product.productName == '4 Gallon Bottle') {
                            return const SizedBox.shrink();
                          }
                          final isSelected =
                              selectedBottleType == product.productName;
                          return Column(
                            children: [
                              sizedBoxHT10,
                              InkWell(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = product.productName;
                                    selectedBottleProductId = product.productId;
                                  });
                                },
                                child: Container(
                                  width: width,
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteFFFF,
                                  ),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: product.productName,
                                        fontSize: 14,
                                        fontweight: wt400,
                                        color: black1111,
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        width: 16,
                                        height: 16,
                                        decoration: BoxDecoration(
                                          border: Border.all(
                                              color: blue3F9D, width: 1),
                                          shape: BoxShape.circle,
                                          color: isSelected
                                              ? blue3F9D
                                              : Colors.transparent,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          );
                        }).toList(),
                        if (customerData.products.isEmpty)
                          const Padding(
                            padding: EdgeInsets.only(top: 10),
                            child: Text_Widget(
                              text: 'No products available for replacement',
                              fontSize: 12,
                              color: Colors.red,
                            ),
                          ),
                      ],

                      if (isQualitySelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Quality Issue Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Water Quality';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Water Quality') {
                                selectedWaterQualityIssues.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Water Quality',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType == 'Water Quality'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Bottle Quality';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Bottle Quality') {
                                selectedBottleQualityIssues.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Bottle Quality',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Bottle Quality'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),

                        // Water Quality specific issues - only show when Water Quality is selected
                        if (isWaterQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Water Quality Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedWaterQualityIssues, 'Taste'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedWaterQualityIssues, 'Odor'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedWaterQualityIssues, 'Contamination'),
                        ],
                        if (isBottleQualitySelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Bottle Quality Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedBottleQualityIssues, 'Leakage'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedBottleQualityIssues, 'Damaged Bottle'),
                        ],
                      ],

                      if (isServiceSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Service issue', fontSize: 11),
                        sizedBoxHT10,
                        Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Delivery Problems',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = 'Delivery Problems';
                                    // Clear water quality issues when toggling off
                                    if (selectedBottleType !=
                                        'Delivery Problems') {
                                      selectedDeliveryProblems.clear();
                                    }
                                  });
                                },
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Delivery Problems'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Salesman Behavior',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = 'Salesman Behavior';
                                    if (selectedBottleType !=
                                        'Salesman Behavior') {
                                      selectedSalesmanBehavior.clear();
                                    }
                                  });
                                },
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Salesman Behavior'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        Container(
                          width: width,
                          padding: const EdgeInsets.symmetric(
                              horizontal: 10, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(14),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text_Widget(
                                text: 'Subscription Issues',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              const SizedBox(width: 8),
                              GestureDetector(
                                onTap: () {
                                  setState(() {
                                    selectedBottleType = 'Subscription Issues';
                                    if (selectedBottleType !=
                                        'Subscription Issues') {
                                      selectedSubscriptionIssues.clear();
                                    }
                                  });
                                },
                                child: Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Subscription Issues'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        if (isDeliveryProblemsSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Delivery Problems Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedDeliveryProblems, 'late delivery'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedDeliveryProblems, 'missed delivery'),
                          sizedBoxHT10,
                        ],
                        if (isSalesmanBehaviorSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Salesman Behavior Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedSalesmanBehavior, 'rude behavior'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(
                              context,
                              setState,
                              selectedSalesmanBehavior,
                              'incorrect order handling'),
                          sizedBoxHT10,
                        ],
                        if (isSubscriptionIssuesSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Subscription Issues Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedSubscriptionIssues, 'incorrect billing'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedSubscriptionIssues, 'plan mismatch'),
                          sizedBoxHT10,
                        ],
                      ],

                      if (isEquipmentIssueSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Equipment Issue Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Cooler Problems';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Cooler Problems') {
                                selectedCoolerProblems.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Cooler Problems',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Cooler Problems'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Bottle Dispenser Issues';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType !=
                                  'Bottle Dispenser Issues') {
                                selectedBottleDispenserIssue.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Bottle Dispenser Issues',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Bottle Dispenser Issues'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),

                        // Water Quality specific issues - only show when Water Quality is selected
                        if (isCoolerProblemsSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Cooler Problems', fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedCoolerProblems, 'not cooling'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(context, setState,
                              selectedCoolerProblems, 'leakage'),
                        ],
                        if (isBottleDispenserSelected) ...[
                          sizedBoxHT10,
                          const Text_Widget(
                              text: 'Select Bottle Dispenser Issues',
                              fontSize: 11),
                          sizedBoxHT10,
                          _buildWaterQualityOption(
                              context,
                              setState,
                              selectedBottleDispenserIssue,
                              'malfunctioning parts'),
                          sizedBoxHT10,
                          _buildWaterQualityOption(
                              context,
                              setState,
                              selectedBottleDispenserIssue,
                              'not dispensing water'),
                        ],
                      ],

                      if (isSupportAgentSelected) ...[
                        sizedBoxHT10,
                        const Text_Widget(
                            text: 'Select Support Agent Type', fontSize: 11),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Rude Behavior';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Rude Behavior') {
                                // selectedCoolerProblems.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Rude Behavior',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType == 'Rude Behavior'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Issue Not Resolved';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Issue Not Resolved') {
                                // selectedBottleDispenserIssue.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Issue Not Resolved',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Issue Not Resolved'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Delayed Response';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Delayed Response') {
                                // selectedBottleDispenserIssue.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Delayed Response',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color:
                                        selectedBottleType == 'Delayed Response'
                                            ? blue3F9D
                                            : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Gave Incorrect Information';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType !=
                                  'Gave Incorrect Information') {
                                // selectedBottleDispenserIssue.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Gave Incorrect Information',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Gave Incorrect Information'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                        sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            setState(() {
                              selectedBottleType = 'Ignored Complaint';
                              // Clear water quality issues when toggling off
                              if (selectedBottleType != 'Ignored Complaint') {
                                // selectedBottleDispenserIssue.clear();
                              }
                            });
                          },
                          child: Container(
                            width: width,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 10, vertical: 10),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: whiteFFFF,
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: 'Ignored Complaint',
                                  fontSize: 14,
                                  fontweight: wt400,
                                  color: black1111,
                                ),
                                const SizedBox(width: 8),
                                Container(
                                  width: 16,
                                  height: 16,
                                  decoration: BoxDecoration(
                                    border: Border.all(
                                      color: blue3F9D,
                                      width: 1,
                                    ),
                                    shape: BoxShape.circle,
                                    color: selectedBottleType ==
                                            'Ignored Complaint'
                                        ? blue3F9D
                                        : Colors.transparent,
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],

                      // if (isOtherSelected) ...[
                      //   sizedBoxHT10,
                      //   const Text_Widget(
                      //       text: 'Any additional complaints that do not fit into the above categories.', fontSize: 11),
                      //
                      // ],
                      // Only show bottle count if needed
                      // if (isReplacementSelected) ...[
                      //   sizedBoxHT10,
                      //   InkWell(
                      //     onTap: () {
                      //       setState(() {
                      //         if (bottleCount > 0) {
                      //           bottleCount--;
                      //         }
                      //       });
                      //     },
                      //     child: Container(
                      //       padding: const EdgeInsets.symmetric(
                      //           horizontal: 10, vertical: 10),
                      //       decoration: BoxDecoration(
                      //         color: whiteFFFF,
                      //         borderRadius: BorderRadius.circular(8),
                      //       ),
                      //       child: Row(
                      //         children: [
                      //           Text_Widget(
                      //             text: 'Bottle Count',
                      //             fontSize: 14,
                      //             fontweight: wt400,
                      //             color: black1111,
                      //           ),
                      //           const Spacer(),
                      //           Container(
                      //             height: 30,
                      //             width: 30,
                      //             decoration: const BoxDecoration(
                      //               color: blueF3FF,
                      //               shape: BoxShape.circle,
                      //             ),
                      //             child: Icon(Icons.remove, size: 20),
                      //           ),
                      //           const SizedBox(
                      //             width: 8,
                      //           ),
                      //           Text_Widget(
                      //             text: '$bottleCount',
                      //             fontSize: 17,
                      //             fontweight: wt400,
                      //             color: black1111,
                      //           ),
                      //           const SizedBox(
                      //             width: 8,
                      //           ),
                      //           GestureDetector(
                      //             onTap: () {
                      //               setState(() {
                      //                 bottleCount++;
                      //               });
                      //             },
                      //             child: Container(
                      //               height: 30,
                      //               width: 30,
                      //               decoration: const BoxDecoration(
                      //                 color: blueF3FF,
                      //                 shape: BoxShape.circle,
                      //               ),
                      //               child: Icon(Icons.add),
                      //             ),
                      //           ),
                      //         ],
                      //       ),
                      //     ),
                      //   ),
                      // ],

                      const SizedBox(height: 20),
                      Container(
                        decoration: BoxDecoration(
                          color: whiteFFFF,
                          borderRadius: BorderRadius.circular(14),
                        ),
                        child: TextField(
                          controller: complaintDetailsController,
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText: "Brief the Complaint",
                            hintStyle: TextStyle(
                                color: grey5454,
                                fontWeight: wt400,
                                fontSize: 14),
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                              borderRadius: BorderRadius.circular(8.0),
                            ),
                          ),
                        ),
                      ),
                      sizedBoxHT20,
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton_Widget(
                                text: 'Cancel',
                                onPressed: () {
                                  back(context);
                                }),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Consumer<AdminProvider>(
                                builder: (context, value, child) {
                              return PrimaryButton_Widget(
                                  text: 'Submit',
                                  onPressed: () async {
                                    bool isValid = true;
                                    String errorMessage =
                                        'Please fill in all required fields';

                                    // Basic validation
                                    if (selectedComplaints.isEmpty) {
                                      isValid = false;
                                    }

                                    if (complaintDetailsController
                                        .text.isEmpty) {
                                      isValid = false;
                                    }

                                    // Specific validations based on complaint type
                                    if (isReplacementSelected &&
                                        (selectedBottleType == null ||
                                            selectedBottleType!.isEmpty ||
                                            bottleCount == 0)) {
                                      isValid = false;
                                    }

                                    if (isQualitySelected) {
                                      if (selectedBottleType == null ||
                                          selectedBottleType!.isEmpty) {
                                        isValid = false;
                                      }

                                      if (selectedBottleType ==
                                              'Water Quality' &&
                                          selectedWaterQualityIssues.isEmpty) {
                                        isValid = false;
                                        errorMessage =
                                            'Please select at least one water quality issue';
                                      }
                                    }

                                    if (!isValid) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        SnackBar(
                                          content: Text(errorMessage),
                                          backgroundColor: Colors.red,
                                        ),
                                      );
                                      return;
                                    }

                                    showDialog(
                                      context: context,
                                      barrierDismissible: false,
                                      builder: (BuildContext context) {
                                        return const Center(
                                          child: CircularProgressIndicator(),
                                        );
                                      },
                                    );

                                    // Prepare data for submission
                                    Map<String, dynamic> additionalData = {};

                                    if (isWaterQualitySelected) {
                                      additionalData['waterQualityIssues'] =
                                          selectedWaterQualityIssues;
                                    }

                                    // Add complaint to Firebase...
                                    value.addCustomerComplaint(
                                      data!.customerId,
                                      data!.customerName,
                                      data!.customerCode,
                                      selectedComplaints,
                                      selectedBottleType!,
                                      isReplacementSelected ||
                                              (isQualitySelected &&
                                                  selectedBottleType !=
                                                      'Water Quality')
                                          ? bottleCount
                                          : 0,
                                      '', // mainSubIssue
                                      complaintDetailsController.text,
                                      selectedBottleProductId,
                                      additionalData: additionalData,
                                      customerDataSalesMan: data!,
                                    );

                                    // Close loading dialog
                                    Navigator.pop(context);

                                    // Close complaint dialog
                                    Navigator.pop(context);

                                    // Show success message
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content: Text(
                                            'Complaint submitted successfully!'),
                                        backgroundColor: Colors.green,
                                      ),
                                    );
                                  });
                            }),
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
      },
    );
  }

  Widget _buildSelectableComplaintType(BuildContext context,
      StateSetter setState, List<String> selectedComplaints, String complaint) {
    bool isSelected = selectedComplaints.contains(complaint);

    return InkWell(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedComplaints.remove(complaint);
          } else {
            selectedComplaints.add(complaint);
          }
        });
      },
      // onTap: () {
      //   setState(() {
      //     if (isSelected) {
      //       selectedComplaints.remove(complaint);
      //     } else {
      //       selectedComplaints.add(complaint);
      //     }
      //   });
      // },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text_Widget(
              text: complaint,
              fontSize: 14,
              fontweight: wt400,
              color: black1111,
            ),
            const SizedBox(width: 8),
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                border: Border.all(
                  color: blue3F9D,
                  width: 1,
                ),
                shape: BoxShape.circle,
                color: isSelected ? blue3F9D : Colors.transparent,
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _buildWaterQualityOption(BuildContext context, StateSetter setState,
      List<String> selectedIssues, String issue) {
    bool isSelected = selectedIssues.contains(issue);

    return InkWell(
      onTap: () {
        setState(() {
          if (isSelected) {
            selectedIssues.remove(issue);
          } else {
            selectedIssues.add(issue);
          }
        });
      },
      child: Container(
        width: MediaQuery.of(context).size.width,
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          color: whiteFFFF,
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text_Widget(
              text: issue,
              fontSize: 14,
              fontweight: wt400,
              color: black1111,
            ),
            const SizedBox(width: 8),
            Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                border: Border.all(
                  color: blue3F9D,
                  width: 1,
                ),
                shape: BoxShape.circle,
                color: isSelected ? blue3F9D : Colors.transparent,
              ),
            )
          ],
        ),
      ),
    );
  }

// void showRegisterComplaintDialog(BuildContext context) {
//   var height = MediaQuery
//       .of(context)
//       .size
//       .height;
//   var width = MediaQuery
//       .of(context)
//       .size
//       .width;
//
//   List<String> selectedComplaints = [];
//   List<String> selectedWaterQualityIssues = [];
//   List<String> selectedBottleQualityIssues = [];
//   List<String> selectedDeliveryProblems = [];
//   List<String> selectedSalesmanBehavior = [];
//   List<String> selectedSubscriptionIssues = [];
//   List<String> selectedCoolerProblems = [];
//   List<String> selectedBottleDispenserIssue = [];
//   int bottleCount = 0;
//   String? selectedBottleType = '';
//
//   TextEditingController complaintDetailsController = TextEditingController();
//
//   showDialog(
//     context: context,
//     builder: (BuildContext context) {
//       return Dialog(
//         insetPadding: const EdgeInsets.symmetric(horizontal: 15),
//         backgroundColor: whiteF1F1,
//         shape: RoundedRectangleBorder(
//           borderRadius: BorderRadius.circular(20.0),
//         ),
//         child: StatefulBuilder(
//           builder: (context, setState) {
//             bool isReplacementSelected = selectedComplaints.contains(
//                 'Replacement');
//             bool isQualitySelected = selectedComplaints.contains('Quality');
//             bool isServiceSelected = selectedComplaints.contains(
//                 'Service Issue');
//             bool isEquipmentIssueSelected = selectedComplaints.contains(
//                 'Equipment Issue');
//             bool isSupportAgentSelected = selectedComplaints.contains(
//                 'Support Agent');
//             bool isOtherSelected = selectedComplaints.contains('Other');
//             bool isWaterQualitySelected = selectedBottleType ==
//                 'Water Quality';
//             bool isBottleQualitySelected = selectedBottleType ==
//                 'Bottle Quality';
//             bool isDeliveryProblemsSelected = selectedBottleType ==
//                 'Delivery Problems';
//             bool isSalesmanBehaviorSelected = selectedBottleType ==
//                 'Salesman Behavior';
//             bool isSubscriptionIssuesSelected = selectedBottleType ==
//                 'Subscription Issues';
//             bool isCoolerProblemsSelected = selectedBottleType ==
//                 'Cooler Problems';
//             bool isBottleDispenserSelected = selectedBottleType ==
//                 'Bottle Dispenser Issues';
//
//
//             return Container(
//               width: width,
//               padding: const EdgeInsets.symmetric(
//                   horizontal: 16, vertical: 20),
//               child: SingleChildScrollView(
//                 child: Column(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     const Center(
//                       child: Text(
//                         'Register Complaint',
//                         style: TextStyle(
//                           fontSize: 18,
//                           fontWeight: FontWeight.bold,
//                         ),
//                       ),
//                     ),
//                     const SizedBox(height: 20),
//                     Wrap(
//                       spacing: 10,
//                       runSpacing: 10,
//                       children: [
//
//                         _buildSelectableComplaintType(
//                             context, setState, selectedComplaints, 'Quality'),
//                         _buildSelectableComplaintType(
//                             context, setState, selectedComplaints,
//                             'Service Issue'),
//                         _buildSelectableComplaintType(
//                             context, setState, selectedComplaints,
//                             'Equipment Issue'),
//                         _buildSelectableComplaintType(
//                             context, setState, selectedComplaints,
//                             'Support Agent'),
//                         _buildSelectableComplaintType(
//                             context, setState, selectedComplaints,
//                             'Replacement'),
//                         _buildSelectableComplaintType(
//                             context, setState, selectedComplaints, 'Other'),
//                       ],
//                     ),
//
//                     if (isReplacementSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Replacement Product', fontSize: 11),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: '5 Gallon Bottle',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = '5 Gallon Bottle';
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == '5 Gallon Bottle'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Hot & Cool Dispenser',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Hot & Cool Dispenser';
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color: selectedBottleType ==
//                                       'Hot & Cool Dispenser'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     ],
//
//                     if (isQualitySelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Quality Issue Type', fontSize: 11),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Water Quality',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Water Quality';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType != 'Water Quality') {
//                                     selectedWaterQualityIssues.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Water Quality'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Bottle Quality',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Bottle Quality';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Bottle Quality') {
//                                     selectedBottleQualityIssues.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Bottle Quality'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//
//                       // Water Quality specific issues - only show when Water Quality is selected
//                       if (isWaterQualitySelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Water Quality Issues',
//                             fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedWaterQualityIssues,
//                             'Taste'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedWaterQualityIssues,
//                             'Odor'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedWaterQualityIssues,
//                             'Contamination'),
//                       ],
//                       if (isBottleQualitySelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Bottle Quality Issues',
//                             fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedBottleQualityIssues,
//                             'Leakage'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedBottleQualityIssues,
//                             'Damaged Bottle'),
//
//                       ],
//                     ],
//
//                     if (isServiceSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Service issue', fontSize: 11),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Delivery Problems',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Delivery Problems';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Delivery Problems') {
//                                     selectedDeliveryProblems.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Delivery Problems'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Salesman Behavior',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Salesman Behavior';
//                                   if (selectedBottleType !=
//                                       'Salesman Behavior') {
//                                     selectedSalesmanBehavior.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color: selectedBottleType ==
//                                       'Salesman Behavior'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Subscription Issues',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Subscription Issues';
//                                   if (selectedBottleType !=
//                                       'Subscription Issues') {
//                                     selectedSubscriptionIssues.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color: selectedBottleType ==
//                                       'Subscription Issues'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       if (isDeliveryProblemsSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Delivery Problems Issues',
//                             fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedDeliveryProblems,
//                             'late delivery'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedDeliveryProblems,
//                             'missed delivery'),
//                         sizedBoxHT10,
//                       ],
//
//                       if (isSalesmanBehaviorSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Salesman Behavior Issues',
//                             fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedSalesmanBehavior,
//                             'rude behavior'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedSalesmanBehavior,
//                             'incorrect order handling'),
//                         sizedBoxHT10,
//                       ],
//                       if (isSubscriptionIssuesSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Subscription Issues Issues',
//                             fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedSubscriptionIssues,
//                             'incorrect billing'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedSubscriptionIssues,
//                             'plan mismatch'),
//                         sizedBoxHT10,
//                       ],
//                     ],
//
//                     if (isEquipmentIssueSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Equipment Issue Type', fontSize: 11),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Cooler Problems',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Cooler Problems';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Cooler Problems') {
//                                     selectedCoolerProblems.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Cooler Problems'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Bottle Dispenser Issues',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType =
//                                   'Bottle Dispenser Issues';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Bottle Dispenser Issues') {
//                                     selectedBottleDispenserIssue.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType ==
//                                       'Bottle Dispenser Issues'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//
//                       // Water Quality specific issues - only show when Water Quality is selected
//                       if (isCoolerProblemsSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Cooler Problems', fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedCoolerProblems,
//                             'not cooling'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedCoolerProblems,
//                             'leakage'),
//
//                       ],
//                       if (isBottleDispenserSelected) ...[
//                         sizedBoxHT10,
//                         const Text_Widget(
//                             text: 'Select Bottle Dispenser Issues',
//                             fontSize: 11),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedBottleDispenserIssue,
//                             'malfunctioning parts'),
//                         sizedBoxHT10,
//                         _buildWaterQualityOption(
//                             context, setState, selectedBottleDispenserIssue,
//                             'not dispensing water'),
//
//                       ],
//                     ],
//
//                     if (isSupportAgentSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Select Support Agent Type', fontSize: 11),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Rude Behavior',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Rude Behavior';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType != 'Rude Behavior') {
//                                     // selectedCoolerProblems.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Rude Behavior'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Issue Not Resolved',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Issue Not Resolved';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Issue Not Resolved') {
//                                     // selectedBottleDispenserIssue.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Issue Not Resolved'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Delayed Response',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Delayed Response';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Delayed Response') {
//                                     // selectedBottleDispenserIssue.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Delayed Response'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Gave Incorrect Information',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType =
//                                   'Gave Incorrect Information';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Gave Incorrect Information') {
//                                     // selectedBottleDispenserIssue.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType ==
//                                       'Gave Incorrect Information'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                       sizedBoxHT10,
//                       Container(
//                         width: width,
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           borderRadius: BorderRadius.circular(14),
//                           color: whiteFFFF,
//                         ),
//                         child: Row(
//                           mainAxisSize: MainAxisSize.min,
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: 'Ignored Complaint',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(width: 8),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   selectedBottleType = 'Ignored Complaint';
//                                   // Clear water quality issues when toggling off
//                                   if (selectedBottleType !=
//                                       'Ignored Complaint') {
//                                     // selectedBottleDispenserIssue.clear();
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 width: 16,
//                                 height: 16,
//                                 decoration: BoxDecoration(
//                                   border: Border.all(
//                                     color: blue3F9D,
//                                     width: 1,
//                                   ),
//                                   shape: BoxShape.circle,
//                                   color:
//                                   selectedBottleType == 'Ignored Complaint'
//                                       ? blue3F9D
//                                       : Colors.transparent,
//                                 ),
//                               ),
//                             )
//                           ],
//                         ),
//                       ),
//                     ],
//
//                     if (isOtherSelected) ...[
//                       sizedBoxHT10,
//                       const Text_Widget(
//                           text: 'Any additional complaints that do not fit into the above categories.',
//                           fontSize: 11),
//
//                     ],
//                     // Only show bottle count if needed
//                     if (isReplacementSelected) ...[
//                       sizedBoxHT10,
//                       Container(
//                         padding: const EdgeInsets.symmetric(
//                             horizontal: 10, vertical: 10),
//                         decoration: BoxDecoration(
//                           color: whiteFFFF,
//                           borderRadius: BorderRadius.circular(8),
//                         ),
//                         child: Row(
//                           children: [
//                             Text_Widget(
//                               text: 'Bottle Count',
//                               fontSize: 14,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const Spacer(),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   if (bottleCount > 0) {
//                                     bottleCount--;
//                                   }
//                                 });
//                               },
//                               child: Container(
//                                 height: 30,
//                                 width: 30,
//                                 decoration: const BoxDecoration(
//                                   color: blueF3FF,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: Icon(Icons.remove, size: 20),
//                               ),
//                             ),
//                             const SizedBox(
//                               width: 8,
//                             ),
//                             Text_Widget(
//                               text: '$bottleCount',
//                               fontSize: 17,
//                               fontweight: wt400,
//                               color: black1111,
//                             ),
//                             const SizedBox(
//                               width: 8,
//                             ),
//                             GestureDetector(
//                               onTap: () {
//                                 setState(() {
//                                   bottleCount++;
//                                 });
//                               },
//                               child: Container(
//                                 height: 30,
//                                 width: 30,
//                                 decoration: const BoxDecoration(
//                                   color: blueF3FF,
//                                   shape: BoxShape.circle,
//                                 ),
//                                 child: Icon(Icons.add),
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                     ],
//
//                     const SizedBox(height: 20),
//                     Container(
//                       decoration: BoxDecoration(
//                         color: whiteFFFF,
//                         borderRadius: BorderRadius.circular(14),
//                       ),
//                       child: TextField(
//                         controller: complaintDetailsController,
//                         maxLines: 3,
//                         decoration: InputDecoration(
//                           hintText: "Brief the Complaint",
//                           hintStyle: TextStyle(
//                               color: grey5454,
//                               fontWeight: wt400,
//                               fontSize: 14),
//                           border: OutlineInputBorder(
//                             borderSide: BorderSide.none,
//                             borderRadius: BorderRadius.circular(8.0),
//                           ),
//                         ),
//                       ),
//                     ),
//                     sizedBoxHT20,
//                     Row(
//                       children: [
//                         Expanded(
//                           child: SecondaryButton_Widget(
//                               text: 'Cancel',
//                               onPressed: () {
//                                 back(context);
//                               }),
//                         ),
//                         const SizedBox(width: 10),
//                         Expanded(
//                           child: Consumer<AdminProvider>(
//                               builder: (context, value, child) {
//                                 return PrimaryButton_Widget(
//                                     text: 'Submit',
//                                     onPressed: () async {
//                                       bool isValid = true;
//                                       String errorMessage = 'Please fill in all required fields';
//
//                                       // Basic validation
//                                       if (selectedComplaints.isEmpty) {
//                                         isValid = false;
//                                       }
//
//                                       if (complaintDetailsController.text
//                                           .isEmpty) {
//                                         isValid = false;
//                                       }
//
//                                       // Specific validations based on complaint type
//                                       if (isReplacementSelected &&
//                                           (selectedBottleType == null ||
//                                               selectedBottleType!.isEmpty ||
//                                               bottleCount == 0)) {
//                                         isValid = false;
//                                       }
//
//                                       if (isQualitySelected) {
//                                         if (selectedBottleType == null ||
//                                             selectedBottleType!.isEmpty) {
//                                           isValid = false;
//                                         }
//
//                                         if (selectedBottleType ==
//                                             'Water Quality' &&
//                                             selectedWaterQualityIssues
//                                                 .isEmpty) {
//                                           isValid = false;
//                                           errorMessage =
//                                           'Please select at least one water quality issue';
//                                         }
//                                       }
//
//                                       if (!isValid) {
//                                         ScaffoldMessenger.of(context)
//                                             .showSnackBar(
//                                           SnackBar(
//                                             content: Text(errorMessage),
//                                             backgroundColor: Colors.red,
//                                           ),
//                                         );
//                                         return;
//                                       }
//
//                                       showDialog(
//                                         context: context,
//                                         barrierDismissible: false,
//                                         builder: (BuildContext context) {
//                                           return const Center(
//                                             child: CircularProgressIndicator(),
//                                           );
//                                         },
//                                       );
//
//                                       // Prepare data for submission
//                                       Map<String, dynamic> additionalData = {
//                                       };
//
//                                       if (isWaterQualitySelected) {
//                                         additionalData['waterQualityIssues'] =
//                                             selectedWaterQualityIssues;
//                                       }
//
//                                       // Add complaint to Firebase
//                                       value.addCustomerComplaint(
//                                         data!.customerId,
//                                         data!.customerName,
//                                         selectedComplaints,
//                                         selectedBottleType!,
//                                         isReplacementSelected ||
//                                             (isQualitySelected &&
//                                                 selectedBottleType !=
//                                                     'Water Quality')
//                                             ? bottleCount : 0,
//                                         complaintDetailsController.text,
//                                         additionalData: additionalData,
//                                       );
//
//                                       // Close loading dialog
//                                       Navigator.pop(context);
//
//                                       // Close complaint dialog
//                                       Navigator.pop(context);
//
//                                       // Show success message
//                                       ScaffoldMessenger.of(context)
//                                           .showSnackBar(
//                                         const SnackBar(
//                                           content: Text(
//                                               'Complaint submitted successfully!'),
//                                           backgroundColor: Colors.green,
//                                         ),
//                                       );
//                                     });
//                               }),
//                         ),
//                       ],
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           },
//         ),
//       );
//     },
//   );
// }
//
// Widget _buildWaterQualityOption(BuildContext context,
//     StateSetter setState, List<String> selectedIssues, String issue) {
//   bool isSelected = selectedIssues.contains(issue);
//
//   return Container(
//     width: MediaQuery
//         .of(context)
//         .size
//         .width,
//     padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//     decoration: BoxDecoration(
//       borderRadius: BorderRadius.circular(14),
//       color: whiteFFFF,
//     ),
//     child: Row(
//       mainAxisSize: MainAxisSize.min,
//       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//       children: [
//         Text_Widget(
//           text: issue,
//           fontSize: 14,
//           fontweight: wt400,
//           color: black1111,
//         ),
//         const SizedBox(width: 8),
//         GestureDetector(
//           onTap: () {
//             setState(() {
//               if (isSelected) {
//                 selectedIssues.remove(issue);
//               } else {
//                 selectedIssues.add(issue);
//               }
//             });
//           },
//           child: Container(
//             width: 16,
//             height: 16,
//             decoration: BoxDecoration(
//               border: Border.all(
//                 color: blue3F9D,
//                 width: 1,
//               ),
//               shape: BoxShape.circle,
//               color: isSelected ? blue3F9D : Colors.transparent,
//             ),
//           ),
//         )
//       ],
//     ),
//   );
// }
//
// Widget _buildSelectableComplaintType(BuildContext context,
//     StateSetter setState, List<String> selectedComplaints, String complaint) {
//   bool isSelected = selectedComplaints.contains(complaint);
//
//   return InkWell(
//     onTap: () {
//       setState(() {
//         if (isSelected) {
//           selectedComplaints.remove(complaint);
//         } else {
//           selectedComplaints.add(complaint);
//         }
//       });
//     },
//     child: Container(
//       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
//       decoration: BoxDecoration(
//         borderRadius: BorderRadius.circular(14),
//         color: whiteFFFF,
//       ),
//       child: Row(
//         mainAxisSize: MainAxisSize.min,
//         children: [
//           Text_Widget(
//             text: complaint,
//             fontSize: 14,
//             fontweight: wt400,
//             color: black1111,
//           ),
//           const SizedBox(width: 8),
//           GestureDetector(
//             onTap: () {
//               setState(() {
//                 if (isSelected) {
//                   selectedComplaints.remove(complaint);
//                 } else {
//                   selectedComplaints.add(complaint);
//                 }
//               });
//             },
//             child: Container(
//               width: 16,
//               height: 16,
//               decoration: BoxDecoration(
//                 border: Border.all(
//                   color: blue3F9D,
//                   width: 1,
//                 ),
//                 shape: BoxShape.circle,
//                 color: isSelected ? blue3F9D : Colors.transparent,
//               ),
//             ),
//           )
//         ],
//       ),
//     ),
//   );
// }
}

Widget _summaryCard({
  required String title,
  required String value,
  Color valueColor = Colors.black,
}) {
  return Column(
    children: [
      Text_Widget(
        text: title,
        fontSize: font10,
        color: grey9B9B,
      ),
      sizedBoxHT4,
      Text_Widget(
        text: value,
        fontSize: font16,
        fontweight: wt700,
        color: valueColor,
      ),
    ],
  );
}
