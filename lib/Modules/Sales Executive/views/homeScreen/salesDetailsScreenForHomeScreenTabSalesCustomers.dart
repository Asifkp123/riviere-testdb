import 'dart:math';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:printing/printing.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Salesman/widgets/coupone_section_in_customer_details.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/my_functions.dart';
import '../../../../Constants/pdfGenerate.dart';
import '../../../../Widgets/AlertBoxes/alertBox_Approved.dart';
import '../../../Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../models/customerDetailsModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Salesman/views/homeScreen/widgets/invoiceScreen.dart';
import '../../controller/salesExecutiveProvider.dart';
import '../../models/customerDetailsModel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import 'view/phoneOrderScreen/view/sales_details_screen.dart';
class Salesdetailsscreenforhomescreentabsalescustomers extends StatefulWidget {
  final CustomerDetailsModel customerData;
  const Salesdetailsscreenforhomescreentabsalescustomers(
      {super.key, required this.customerData});

  @override
  State<Salesdetailsscreenforhomescreentabsalescustomers> createState() =>
      _SalesdetailsscreenforhomescreentabsalescustomersState();
}

class _SalesdetailsscreenforhomescreentabsalescustomersState
    extends State<Salesdetailsscreenforhomescreentabsalescustomers> {
  void showCustomLoader(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      barrierColor: Colors.black54,
      builder: (_) => WillPopScope(
        onWillPop: () async => false,
        child: Center(
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  valueColor: AlwaysStoppedAnimation<Color>(blue3F9D),
                ),
                SizedBox(height: 15),
                Text(
                  'Please wait...',
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.black87,
                    decoration: TextDecoration.none,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  void hideCustomLoader(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    }
  }
  @override
  void initState() {
    super.initState();
    // Fetch agreement ID when screen loads
    WidgetsBinding.instance.addPostFrameCallback((_) {
      print("initState Salesdetailsscreen reached");
      final provider =
          Provider.of<SalesExecutiveProvider>(context, listen: false);
      if (widget.customerData.enquiryId.isNotEmpty) {
        provider.getCustomerAgreement(widget.customerData.enquiryId);
      }
      provider.fetchPetBottleFocStatus(widget.customerData.customerId);
      provider
          .fetchPetBottleDiscountByCustomerId(widget.customerData.customerId);
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    // Show Delivery Note when customer is approved credit customer
    final bool showDeliveryNote =
        widget.customerData.approvedCreditCustomer == "YES";
    final String documentTitle =
        showDeliveryNote ? "Delivery Note" : "Tax Invoice";
    final String shareLabel =
        showDeliveryNote ? "Share Delivery Note" : "Share Invoice";
    final String viewLabel =
        showDeliveryNote ? "View Delivery Note" : "View Invoice";

    // Create a combined list of products and pet bottle products for the summary
    Map<String, dynamic> combinedDisplayMap = {};
    combinedDisplayMap.addAll(widget.customerData.products);
    print(widget.customerData.products);
    widget.customerData.petBottleProducts.forEach((key, value) {
      if (!combinedDisplayMap.containsKey(key)) {
        combinedDisplayMap[key] = value;
      }
    });
    var summaryProductsList = combinedDisplayMap.values.toList();

    // Check if payment type is ONLY "Coupon" (case-insensitive check)
    final List<dynamic> paymentTypes = widget.customerData.paymentType;
    final bool isOnlyCouponPayment = paymentTypes.length == 1 &&
        paymentTypes.any((type) => type.toString().toUpperCase() == "COUPON");

    // schedule after build so provider can safely use context

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        backgroundColor: whiteFFFF,
        title: 'Sales Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Consumer<MainProvider>(builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.toggle(); // Toggle function from provider
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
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
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  sizedBoxHT10,
                                  const CircleAvatar(
                                    radius: 22,
                                    backgroundColor: whiteFFFF,
                                    backgroundImage: AssetImage(
                                        'assets/icons/person2_Icon.png'),
                                  ),
                                ],
                              ),
                              sizedBoxWT5,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: widget.customerData.customerName,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: widget.customerData.customerPhone,
                                    fontSize: font14,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.person_2_outlined,
                                          color: blue3F9D,
                                          size: 12,
                                        ),
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(left: 2),
                                          child: Text_Widget(
                                            text: widget
                                                .customerData.classification,
                                            fontSize: font10,
                                            color: blue3F9D,
                                          ),
                                        ),
                                        widget.customerData.isPetBottleCustomer == 'YES'?  sizedBoxWT3:SizedBox(),
                                        widget.customerData.isPetBottleCustomer == 'YES'? Image.asset('assets/petBottles/petBottleCustomerIcon.png',scale: 27,):SizedBox(),
                                        widget.customerData.customerTaxCategory!
                                                .isNotEmpty
                                            ? Container(
                                                margin: const EdgeInsets.only(
                                                    left: 10),
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 5,
                                                        horizontal: 8),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(12),
                                                  color: const Color.fromARGB(
                                                      125, 244, 244, 245),
                                                ),
                                                child: Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceAround,
                                                  children: [
                                                    Image.asset(
                                                      "assets/icons/tax.png",
                                                      scale: 33,
                                                      color: blue3F9D,
                                                    ),
                                                    const SizedBox(
                                                      width: 2,
                                                    ),
                                                    Text_Widget(
                                                      text: widget.customerData
                                                                  .customerTaxCategory ==
                                                              "EXCLUDING"
                                                          ? "EXCL VAT"
                                                          : widget.customerData
                                                                      .customerTaxCategory ==
                                                                  "INCLUDING"
                                                              ? "INC VAT"
                                                              : "",
                                                      fontSize: font10,
                                                      color: blue3F9D,
                                                    ),
                                                  ],
                                                ),
                                              )
                                            : const SizedBox.shrink(),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 16),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 11, horizontal: 28),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: greyF4F5,
                                ),
                                child: Column(
                                  children: [
                                    Text_Widget(
                                        text: 'Customer Status',
                                        fontSize: font10),
                                    sizedBoxHT3,
                                    Text_Widget(
                                      text: 'Active',
                                      fontSize: font16,
                                      fontweight: wt700,
                                      color: greenCB00,
                                    )
                                  ],
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.only(top: 16),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 11, horizontal: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: greyF4F5,
                                  ),
                                  child: Column(
                                    children: [
                                      Text_Widget(
                                          text: 'Weekly Average Consumption',
                                          fontSize: font10),
                                      sizedBoxHT3,
                                      Consumer<SalesExecutiveProvider>(
                                          builder: (context32, salesEx, _) {
                                        return Text_Widget(
                                          text: salesEx
                                              .customerAverageConsumption
                                              .toString(),
                                          fontSize: font16,
                                          fontweight: wt700,
                                          color: blue8ED0,
                                        );
                                      }),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "DSR Bottles",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(
                                      text: widget.customerData.dsrBottles
                                          .toString(),
                                      fontSize: font14),
                                ],
                              ),
                              Expanded(
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    InkWell(
                                      onTap: () {
                                        print('map Button clicked');
                                        launchMaps(widget.customerData.latitude,
                                            widget.customerData.longitude);
                                      },
                                      child: Image.asset(
                                        'assets/mapButton.png',
                                        scale: 2.5,
                                      ),
                                    ),
                                    sizedBoxWT20,
                                    InkWell(
                                      onTap: () {
                                        whatsappLaunch(
                                            number: widget
                                                .customerData.customerPhone,
                                            message: '');
                                      },
                                      child: Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.5,
                                      ),
                                    ),
                                    sizedBoxWT20,
                                    InkWell(
                                      onTap: () {
                                        launchUrl(Uri.parse(
                                            "tel://${widget.customerData.customerPhone}"));
                                      },
                                      child: Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.3,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                width: width / 2.5,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: "Building Name",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: widget.customerData.buildingName,
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              sizedBoxWT14,
                              SizedBox(
                                width: width / 2.5,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Text_Widget(
                                        text: "Building Number",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text:
                                            widget.customerData.buildingNumber,
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Region",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: widget.customerData.region,
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Route",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: widget.customerData.route,
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Floor",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: widget.customerData.floor,
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Room Number",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: widget.customerData.roomNumber
                                                .isNotEmpty
                                            ? widget.customerData.roomNumber
                                            : 'Nil',
                                        fontSize: font14),
                                  ],
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          // Expanded content
                          if (value.isExpanded)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: SizedBox(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sizedBoxHT10,
                                            Text_Widget(
                                                text: "Bottle Price",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text:
                                                    "${widget.customerData.customerPrice.toStringAsFixed(2)} AED",
                                                fontSize: font14),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: SizedBox(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sizedBoxHT10,
                                            Text_Widget(
                                                text: "Customer ID",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: widget
                                                    .customerData.customerId,
                                                fontSize: font14),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Service Day",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: widget
                                                  .customerData.serviceDay
                                                  .join(", "),
                                              fontSize: font14),
                                        ],
                                      ),
                                    ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Next Service Date",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: widget.customerData
                                                          .lastServiceDate !=
                                                      null
                                                  ? outputDateFormat1.format(
                                                      widget.customerData
                                                          .lastServiceDate!
                                                          .add(const Duration(
                                                              days: 7)))
                                                  : "-",
                                              fontSize: font14),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                sizedBoxHT10,
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: widget.customerData
                                              .customerPhoneNumbers.length >
                                          1
                                      ? widget.customerData.customerPhoneNumbers
                                          .asMap()
                                          .entries
                                          .where((entry) => entry.key > 0)
                                          .map((entry) {
                                          final index = entry.key;
                                          final number = entry.value;
                                          final label = index == 1
                                              ? "Second Mobile Number"
                                              : index == 2
                                                  ? "Third Mobile Number"
                                                  : index == 3
                                                      ? "Fourth Mobile Number"
                                                      : "Mobile Number ${index + 1}";

                                          return Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                text: label,
                                                fontSize: font12,
                                                color: grey9B9B,
                                              ),
                                              sizedBoxHT5,
                                              Text_Widget(
                                                text: number,
                                                fontSize: font14,
                                              ),
                                              sizedBoxHT10,
                                            ],
                                          );
                                        }).toList()
                                      : [],
                                ),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "WhatsApp Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.whatsappNumber,
                                    fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Email ID",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.email.isNotEmpty
                                        ? widget.customerData.email
                                        : 'Nil',
                                    fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Location",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.location,
                                    fontSize: font14),
                                sizedBoxHT10,
                                widget.customerData.trnNumber.isEmpty
                                    ? SizedBox()
                                    : Text_Widget(
                                        text: "TR Number",
                                        color: grey9B9B,
                                        fontSize: font12),
                                widget.customerData.trnNumber.isEmpty
                                    ? SizedBox()
                                    : sizedBoxHT5,
                                widget.customerData.trnNumber.isEmpty
                                    ? SizedBox()
                                    : Text_Widget(
                                        text: widget.customerData.trnNumber,
                                        fontSize: font14),
                                widget.customerData.trnNumber.isEmpty
                                    ? SizedBox()
                                    : sizedBoxHT10,
                                Text_Widget(
                                    text: "Street Name",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.streetName,
                                    fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Main Road",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.mainRoad,
                                    fontSize: font14),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Expanded(
                                    //   child: Column(
                                    //     crossAxisAlignment:
                                    //         CrossAxisAlignment.start,
                                    //     children: [
                                    //       sizedBoxHT10,
                                    //       Text_Widget(
                                    //           text: "Salesman",
                                    //           color: grey9B9B,
                                    //           fontSize: font12),
                                    //       sizedBoxHT5,
                                    //       Text_Widget(
                                    //           text: "Salesman Name",
                                    //           fontSize: font14),
                                    //     ],
                                    //   ),
                                    // ),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Sales Executive",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: widget
                                                  .customerData.addedByName,
                                              fontSize: font14),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Previous Supplier",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.previousSupplier
                                            .isNotEmpty
                                        ? widget.customerData.previousSupplier
                                        : 'Nil',
                                    fontSize: font14),
                                if (widget.customerData.classification ==
                                    "Watchman")
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Total FOC Bottles",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      // Text_Widget(
                                      //     text:widget.customerData.focBottlesCount.toString(),
                                      //     fontSize: font14),
                                      Text_Widget(
                                        text: widget.customerData
                                                    .approvedFocBottles !=
                                                0
                                            ? widget
                                                .customerData.approvedFocBottles
                                                .toString()
                                            : widget
                                                .customerData.focBottlesCount
                                                .toString(),
                                        fontSize: font14,
                                      ),
                                    ],
                                  ),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Remarks",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: widget.customerData.remarks.isNotEmpty
                                        ? widget.customerData.remarks
                                        : "Nil",
                                    fontSize: font14),
                                widget.customerData.classification ==
                                        "Corporate Customer"
                                    ? Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Credit Customer",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: widget.customerData
                                                  .isCreditCustomer,
                                              fontSize: font14),
                                        ],
                                      )
                                    : SizedBox(),
                                widget.customerData.classification ==
                                            "Corporate Customer" &&
                                        widget.customerData.isCreditCustomer ==
                                            "YES"
                                    ? Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              Text_Widget(
                                                  text: "Payment Mode",
                                                  color: grey9B9B,
                                                  fontSize: font12),
                                              sizedBoxHT5,
                                              Text_Widget(
                                                  text: widget
                                                      .customerData.paymentMode,
                                                  fontSize: font14),
                                            ],
                                          ),
                                          SizedBox(
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text_Widget(
                                                    text: "Payment Term",
                                                    color: grey9B9B,
                                                    fontSize: font12),
                                                sizedBoxHT5,
                                                Text_Widget(
                                                    text: widget.customerData
                                                        .paymentTerm,
                                                    fontSize: font14),
                                              ],
                                            ),
                                          ),
                                        ],
                                      )
                                    : SizedBox(),
                              ],
                            ),
                          InkWell(
                            onTap: () {
                              value.toggle(); // Toggle function from provider
                            },
                            child: Container(
                                margin:
                                    const EdgeInsets.only(top: 8, bottom: 8),
                                padding: const EdgeInsets.all(4),
                                // width: width / 1.1,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: blueF3FF,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Column(
                                      children: [
                                        Icon(
                                          Icons.keyboard_arrow_up_outlined,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down_outlined,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                      ],
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: value.isExpanded
                                          ? 'View Less'
                                          : 'View More',
                                      fontSize: font11,
                                      color: blue3F9D,
                                      fontweight: wt500,
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                sizedBoxHT15,
                if (widget.customerData.classification == "Watchman")
                  Consumer<SalesExecutiveProvider>(
                      builder: (context25, saleExPro, child) {
                    if (saleExPro.approvedFocBottles == 0)
                      return const SizedBox.shrink();
                    return Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      margin: const EdgeInsets.only(
                          left: 3, right: 3, bottom: 16, top: 8),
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
                          Text_Widget(
                            text: "Request Status",
                            fontSize: font16,
                            fontweight: wt500,
                          ),
                          sizedBoxHT5,
                          if (widget.customerData.classification == "Watchman")
                            Consumer<SalesExecutiveProvider>(
                                builder: (context25, saleExPro, child) {
                              return Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                      text:
                                          "FOC : ${saleExPro.approvedFocBottles} Five Gallon Bottles",
                                      color: black1111,
                                      fontSize: font12),
                                  Container(
                                    alignment: Alignment.center,
                                    decoration: BoxDecoration(
                                        color: saleExPro.focRequestStatus ==
                                                "APPROVED"
                                            ? greenFFE0
                                            : saleExPro.focRequestStatus ==
                                                    "PENDING"
                                                ? blue9CFE
                                                : redEE2E0,
                                        borderRadius: const BorderRadius.all(
                                            Radius.circular(80))),
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 9, vertical: 7),
                                    margin: const EdgeInsets.only(
                                        right: 5, bottom: 5),
                                    child: Text_Widget(
                                        text: saleExPro.focRequestStatus,
                                        color: saleExPro.focRequestStatus ==
                                                "APPROVED"
                                            ? Colors.black87
                                            : saleExPro.focRequestStatus ==
                                                    "PENDING"
                                                ? Colors.white
                                                : redEE2E0,
                                        fontSize: font13),
                                  )
                                ],
                              );
                            }),
                        ],
                      ),
                    );
                  }),
                Container(
                  padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(14),
                    color: whiteFFFF,
                  ),
                  child: CustomerDetailsCoupons(
                    couponsData: widget.customerData.coupons,
                  ),
                ),
                sizedBoxHT15,
                widget.customerData.isExistingCustomer != "YES"
                    ? Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 11, vertical: 15),
                            decoration: BoxDecoration(
                                color: whiteFFFF,
                                borderRadius: BorderRadius.circular(24)),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "New Agreement",
                                      fontSize: 15,
                                      color: blue3F9D,
                                      fontweight: wt500,
                                    ),
                                    const SizedBox(
                                      height: 10,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child:
                                              Consumer<SalesExecutiveProvider>(
                                                  builder: (context32, provider,
                                                      child) {
                                            return provider.isDownloading
                                                ? Container(
                                                    height: 50,
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    child: const SizedBox(
                                                      height: 24,
                                                      width: 24,
                                                      child:
                                                          CircularProgressIndicator(
                                                              strokeWidth: 2),
                                                    ),
                                                  )
                                                : InkWell(
                                                    onTap: () async {
                                                      final prefs =
                                                          await SharedPreferences
                                                              .getInstance();
                                                      String? staffPhone =
                                                          prefs.getString(
                                                              "phoneNumber");
                                                      _handleShareAgreement(
                                                          context,
                                                          provider,
                                                          widget.customerData,
                                                          provider
                                                              .agreementIdOfCust,
                                                          staffPhone!);
                                                    },
                                                    child: Container(
                                                      height: height / 19,
                                                      padding: const EdgeInsets
                                                          .symmetric(
                                                          horizontal: 10,
                                                          vertical: 6),
                                                      decoration: BoxDecoration(
                                                          border: Border.all(
                                                              color: blue3F9D,
                                                              width: 0.5),
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(
                                                                      11)),
                                                      child: Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          Image.asset(
                                                            "assets/images/pdf_Img.png",
                                                            scale: 2.3,
                                                          ),
                                                          sizedBoxWT3,
                                                          Text_Widget(
                                                            text:
                                                                "Share Agreement",
                                                            fontSize: 12,
                                                            fontweight: wt500,
                                                          ),
                                                        ],
                                                      ),
                                                    ),
                                                  );
                                          }),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        Expanded(
                                          child:
                                              Consumer<SalesExecutiveProvider>(
                                                  builder: (context32, provider,
                                                      child) {
                                            // WidgetsBinding.instance.addPostFrameCallback((_) {
                                            //   Provider.of<SalesExecutiveProvider>(context, listen: false)
                                            //       .getCustomerAgreement(customerData);
                                            // });

                                            return InkWell(
                                              onTap: () async {
                                                final prefs =
                                                    await SharedPreferences
                                                        .getInstance();
                                                String? staffPhone = prefs
                                                    .getString("phoneNumber");
                                                _handleViewAgreement(
                                                    context,
                                                    provider,
                                                    widget.customerData,
                                                    provider.agreementIdOfCust,
                                                    staffPhone!);
                                              },
                                              child: Container(
                                                height: height / 19,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                  color: Colors.white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: Colors.black,
                                                      width: 0.5),
                                                ),
                                                child: provider.viewAgreement
                                                    ? const SizedBox(
                                                        height: 18,
                                                        width: 18,
                                                        child:
                                                            CircularProgressIndicator(
                                                                color:
                                                                    blue2C3F),
                                                      )
                                                    : Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        children: [
                                                          const Icon(
                                                              Icons
                                                                  .remove_red_eye,
                                                              color: blue3F9D),
                                                          const SizedBox(
                                                              width: 6),
                                                          Text_Widget(
                                                            text:
                                                                "View Agreement",
                                                            fontSize: 12,
                                                            fontweight: wt500,
                                                          )
                                                        ],
                                                      ),
                                              ),
                                            );
                                          }),
                                        ),
                                      ],
                                    )
                                  ],
                                ),
                                sizedBoxHT10,
                              ],
                            ),
                          ),
                          sizedBoxHT15,
                          // Hide invoice section when payment is only coupon
                          if (!isOnlyCouponPayment)
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 11, vertical: 15),
                              decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(24)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: documentTitle,
                                        fontSize: 12,
                                        color: blue3F9D,
                                        fontweight: wt500,
                                      ),
                                      const SizedBox(
                                        height: 10,
                                      ),
                                      Row(
                                        children: [
                                          Consumer<SalesExecutiveProvider>(
                                              builder:
                                                  (context32, provider, child) {
                                            return provider.isDownloadinginvoice
                                                ? Container(
                                                    height: 50,
                                                    alignment: Alignment.center,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              10),
                                                    ),
                                                    child: const SizedBox(
                                                      height: 24,
                                                      width: 24,
                                                      child:
                                                          CircularProgressIndicator(
                                                              strokeWidth: 2),
                                                    ),
                                                  )
                                                : Expanded(
                                                    child: InkWell(
                                                      onTap: () async {
                                                        if (provider
                                                            .isDownloadinginvoice) {
                                                          showCustomSnackBar(
                                                              context);
                                                          return; // Exit if already processing
                                                        }
                                                        provider
                                                            .downloadInvoiceLoaderOn();
                                                        List<
                                                                Map<String,
                                                                    dynamic>>
                                                            items = [];

                                                        final bottle = widget
                                                            .customerData
                                                            .fiveGallonBottle;

                                                        final int totalCount =
                                                            bottle.deposit +
                                                                bottle.facility;

                                                        final int
                                                            totalRedeemedBottles =
                                                            widget.customerData
                                                                .couponDetails
                                                                .fold(
                                                                    0,
                                                                    (sum, coupon) =>
                                                                        sum +
                                                                        coupon
                                                                            .redeemedCount);

                                                        final int
                                                            billableWaterQty =
                                                            (totalCount -
                                                                        totalRedeemedBottles) <
                                                                    0
                                                                ? 0
                                                                : (totalCount -
                                                                    totalRedeemedBottles);

                                                        final double
                                                            totalWaterPrice =
                                                            widget.customerData
                                                                    .customerPrice *
                                                                billableWaterQty;

                                                        if (billableWaterQty >
                                                            0) {
                                                          items.add({
                                                            'name': 'Water',
                                                            'type': 'Sale',
                                                            'quantity':
                                                                billableWaterQty,
                                                            'rate': widget
                                                                .customerData
                                                                .customerPrice
                                                                .toString(),
                                                            'amount':
                                                                totalWaterPrice
                                                                    .toString(),
                                                          });
                                                        }

                                                        // final bottle = widget
                                                        //     .customerData
                                                        //     .fiveGallonBottle;
                                                        // final totalCount =
                                                        //     bottle.deposit +
                                                        //         bottle.facility;
                                                        // final totalWaterPrice =
                                                        //     provider.waterPrice *
                                                        //         totalCount;
                                                        // items.add({
                                                        //   'name': 'Water',
                                                        //   'type': 'Sale',
                                                        //   'quantity':
                                                        //       totalCount,
                                                        //   'rate': widget
                                                        //       .customerData
                                                        //       .customerPrice,
                                                        //   'amount':
                                                        //       totalWaterPrice
                                                        //           .toString(),
                                                        // });
                                                        if (((widget.customerData.addedByType=="sales executive".toLowerCase()?
                                                        widget.customerData.extraApprovedFocCount:widget.customerData.approvedFocBottles) ??
                                                                0) >
                                                            0) {
                                                          items.add({
                                                            'name': 'FOC Water',
                                                            'type': 'Facility',
                                                            'quantity':widget.customerData.addedByType=="sales executive".toLowerCase()?
                                                            widget.customerData.extraApprovedFocCount:widget.customerData.approvedFocBottles,
                                                            // 'rate': '6.5',
                                                            'rate': '0.0',
                                                            'amount': '0.0',
                                                          });
                                                        }
                                                        if (((widget.customerData.addedByType=="sales executive".toLowerCase()?
                                                        widget.customerData.extraRequestedMFOCCount:widget.customerData.approvedMarketingFocBottles) ??
                                                                0) >
                                                            0) {
                                                          items.add({
                                                            'name':
                                                                'M-FOC Water',
                                                            'type': 'Facility',
                                                            'quantity':widget.customerData.addedByType=="sales executive".toLowerCase()?
                                                            widget.customerData.extraRequestedMFOCCount:widget.customerData.approvedMarketingFocBottles,
                                                            'rate': '0.0',
                                                            'amount': '0.0',
                                                          });
                                                        }

                                                        // Combine PRODUCTS and PET_BOTTLE_PRODUCTS for PDF
                                                        Map<String, dynamic> combinedProducts = {};
                                                        if (widget.customerData.products.isNotEmpty) {
                                                          combinedProducts.addAll(widget.customerData.products);
                                                        }
                                                        if (widget.customerData.petBottleProducts.isNotEmpty) {
                                                          widget.customerData.petBottleProducts.forEach((key, value) {
                                                            if (!combinedProducts.containsKey(key)) {
                                                              combinedProducts[key] = value;
                                                            }
                                                          });
                                                        }

                                                        // Also include the live FOC request products from provider
                                                        if (provider.petBottleFocProducts != null) {
                                                          provider.petBottleFocProducts!.forEach((key, value) {
                                                            var liveFoc = ProductsModel.fromMap(value as Map<String, dynamic>);
                                                            if (!combinedProducts.containsKey(key)) {
                                                              combinedProducts[key] = liveFoc;
                                                            } else {
                                                              if (liveFoc.focCount > 0) {
                                                                combinedProducts[key]!.focCount = liveFoc.focCount;
                                                                combinedProducts[key]!.focApprovalStatus = liveFoc.focApprovalStatus;
                                                              }
                                                            }
                                                          });
                                                        }

                                                        if (combinedProducts.isNotEmpty) {
                                                          combinedProducts.forEach((key, value) {
                                                            if (value.productStatus == "COUPON_PRODUCT") {
                                                              return;
                                                            }
                                                            final planType = (value.plans == 'Sale' || value.plans == 'Facility')
                                                                ? value.plans ?? ''
                                                                : 'Sale';
                                                            final amount = value.plans == 'Facility'
                                                                ? 0.0
                                                                : (value.price ?? 0.0) * (value.quantity ?? 0);
                                                            final rate = value.plans == 'Facility'
                                                                ? '0.0'
                                                                : (value.price ?? 0.0).toString();

                                                            if ((value.quantity ?? 0) > 0) {
                                                              items.add({
                                                                'name': value.productName,
                                                                'type': planType,
                                                                'quantity': value.quantity,
                                                                'rate': rate,
                                                                'amount': amount.toString(),
                                                                'taxType': value.taxType,
                                                              });
                                                            }

                                                            if ((value.focCount ?? 0) > 0 && (value.focApprovalStatus == 'APPROVED' || value.focApprovalStatus == 'PENDING')) {
                                                              items.add({
                                                                'name': value.productName,
                                                                'type': 'FOC',
                                                                'quantity': value.focCount,
                                                                'rate': '0.0',
                                                                'amount': '0.0',
                                                              });
                                                            }
                                                          });
                                                        }
                                                        if (widget
                                                            .customerData
                                                            .coupons
                                                            .isNotEmpty) {
                                                          widget.customerData
                                                              .coupons
                                                              .forEach(
                                                                  (key, value) {
                                                            items.add({
                                                              'name':
                                                                  value.name,
                                                              'type': 'Sale',
                                                              'quantity': 1,
                                                              'rate': value
                                                                      .price
                                                                      ?.toString() ??
                                                                  '0.00',
                                                              'amount': value
                                                                  .price
                                                                  .toString(),
                                                            });
                                                          });
                                                        }

                                                        // double totalAmount = items.fold(
                                                        //     0.0,
                                                        //     (price, element) =>
                                                        //         (price +
                                                        //             double.parse(
                                                        //                 element[
                                                        //                     'amount'])));
                                                        final taxCat = widget.customerData.customerTaxCategory ?? '';
                                                        final List<Map<String, dynamic>> filteredItems = items
                                                            .where((item) =>
                                                        !((item['name'] ?? '').toString().toLowerCase().contains('five gallon') &&
                                                            (item['type'] ?? '').toString().toLowerCase() == 'deposit'))
                                                            .toList();
                                                        double totalAmount = filteredItems
                                                            .fold(0.0, (price, item) {
                                                          double qty = (item['quantity'] is num)
                                                              ? item['quantity'].toDouble()
                                                              : double.tryParse(item['quantity'].toString()) ?? 0;
                                                          double rate = double.tryParse(item['rate'].toString()) ?? 0;
                                                          // double unitPrice = taxCat == "INCLUDING" ? rate / 1.05 : rate;
                                                          double unitPrice =
                                                          (taxCat == "INCLUDING" &&
                                                              (item['taxType'] ?? '').toString() != "EXCLUDING")
                                                              ? rate / 1.05
                                                              : rate;
                                                          double gross = qty * unitPrice;
                                                          double vat = gross * 0.05;
                                                          return price + gross + vat;
                                                        });
                                                        final pdfBytes =
                                                            await InvoicePDFGenerator
                                                                .generateInvoicePDF(
                                                          customerName: widget
                                                              .customerData
                                                              .customerName,
                                                          address:
                                                              '${widget.customerData.region},Route ${widget.customerData.route}, ${widget.customerData.buildingName},${widget.customerData.buildingNumber},',
                                                          buildingName:
                                                              ' ${widget.customerData.buildingName}',
                                                          buildingNumber:
                                                              ' ${widget.customerData.buildingNumber}',
                                                          floorNumber:
                                                              ' ${widget.customerData.floor}',
                                                          roomNumber:
                                                              ' ${widget.customerData.roomNumber}',
                                                          phone: widget
                                                              .customerData
                                                              .customerPhone,
                                                          email: widget
                                                              .customerData
                                                              .email,
                                                          refNo: widget
                                                              .customerData
                                                              .customerId,
                                                          date: provider
                                                              .outputDateFormat
                                                              .format(widget
                                                                  .customerData
                                                                  .createdAt!),
                                                          serviceDay: widget
                                                              .customerData
                                                              .serviceDay
                                                              .join(", "),
                                                          salesExecutive: widget
                                                              .customerData
                                                              .serviceDay
                                                              .join(", "),
                                                          paymentType: widget
                                                              .customerData
                                                              .paymentType
                                                              .join(','),
                                                          items: filteredItems,
                                                          totalAmount:
                                                              totalAmount,
                                                          route: widget
                                                              .customerData
                                                              .route,
                                                          billid: widget
                                                              .customerData
                                                              .customerId
                                                              .substring(2),
                                                          region: widget
                                                              .customerData
                                                              .region,
                                                          context: context,
                                                          model: widget
                                                              .customerData,
                                                          showDeliveryNote:
                                                              showDeliveryNote,
                                                        );

                                                        // await Printing.layoutPdf(onLayout: (_) => pdfBytes);

                                                        var random = Random();
                                                        int randomNumber =
                                                            random.nextInt(99);
                                                        final filePrefix =
                                                            showDeliveryNote
                                                                ? 'DeliveryNote'
                                                                : 'Invoice';
                                                        await Printing.sharePdf(
                                                            bytes: pdfBytes,
                                                            filename:
                                                                '$filePrefix$randomNumber.pdf');
                                                      },
                                                      child: Container(
                                                        height: height / 19,
                                                        padding:
                                                            const EdgeInsets
                                                                .symmetric(
                                                                horizontal: 11,
                                                                vertical: 6),
                                                        decoration: BoxDecoration(
                                                            border: Border.all(
                                                                color: blue3F9D,
                                                                width: 0.5),
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        11)),
                                                        child: Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            Image.asset(
                                                              "assets/images/pdf_Img.png",
                                                              scale: 2.3,
                                                            ),
                                                            sizedBoxWT3,
                                                            Text_Widget(
                                                              text: shareLabel,
                                                              fontSize: 12,
                                                              fontweight: wt500,
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ),
                                                  );
                                          }),
                                          const SizedBox(
                                            width: 10,
                                          ),
                                          Expanded(
                                            child: Consumer<
                                                    SalesExecutiveProvider>(
                                                builder: (context32, provider,
                                                    child) {
                                              return InkWell(
                                                onTap: () async {
                                                  if (provider.viewInvoice) {
                                                    showCustomSnackBar(context);
                                                    return; // Exit if already processing
                                                  }
                                                  provider.isViewInvoice(true);

                                                  try {
                                                    List<Map<String, dynamic>>
                                                        items = [];
                                                    final bottle = widget
                                                        .customerData
                                                        .fiveGallonBottle;

                                                    final int totalCount =
                                                        bottle.deposit +
                                                            bottle.facility;

                                                    final int
                                                        totalRedeemedBottles =
                                                        widget.customerData
                                                            .couponDetails
                                                            .fold(
                                                                0,
                                                                (sum, coupon) =>
                                                                    sum +
                                                                    coupon
                                                                        .redeemedCount);

                                                    final int billableWaterQty =
                                                        (totalCount -
                                                                    totalRedeemedBottles) <
                                                                0
                                                            ? 0
                                                            : (totalCount -
                                                                totalRedeemedBottles);

                                                    final double
                                                        totalWaterPrice = widget
                                                                .customerData
                                                                .customerPrice *
                                                            billableWaterQty;

                                                    if (billableWaterQty > 0) {
                                                      items.add({
                                                        'name': 'Water',
                                                        'type': 'Sale',
                                                        'quantity':
                                                            billableWaterQty,
                                                        'rate': widget
                                                            .customerData
                                                            .customerPrice
                                                            .toString(),
                                                        'amount':
                                                            totalWaterPrice
                                                                .toString(),
                                                      });
                                                    }

                                                    // final bottle = widget
                                                    //     .customerData
                                                    //     .fiveGallonBottle;
                                                    // final totalCount =
                                                    //     bottle.deposit +
                                                    //         bottle.facility;
                                                    // final totalWaterPrice =
                                                    //     provider.waterPrice *
                                                    //         totalCount;
                                                    // items.add({
                                                    //   'name': 'Water',
                                                    //   'type': 'Sale',
                                                    //   'quantity': totalCount,
                                                    //   // 'rate': '6.5',
                                                    //   'rate': widget
                                                    //       .customerData
                                                    //       .customerPrice,
                                                    //   'amount': totalWaterPrice
                                                    //       .toString(),
                                                    // });
                                                    if (((widget.customerData.addedByType=="sales executive"?
                                                    widget.customerData.extraApprovedFocCount:widget.customerData.approvedFocBottles)??
                                                            0) >
                                                        0) {
                                                      items.add({
                                                        'name': 'FOC Water',
                                                        'type': 'Facility',
                                                        'quantity':widget.customerData.addedByType=="sales executive"?
                                                        widget.customerData.extraApprovedFocCount:widget.customerData.approvedFocBottles,
                                                        // 'rate': '6.5',
                                                        'rate': '0.0',
                                                        'amount': '0.0',
                                                      });
                                                    }
                                                    if (((widget.customerData.addedByType=="sales executive"?
                                                    widget.customerData.extraRequestedMFOCCount:widget.customerData.approvedMarketingFocBottles) ??
                                                            0) >
                                                        0) {
                                                      items.add({
                                                        'name': 'M-FOC Water',
                                                        'type': 'Facility',
                                                        'quantity': widget.customerData.addedByType=="sales executive"?
                                                        widget.customerData.extraRequestedMFOCCount:widget.customerData.approvedMarketingFocBottles,
                                                        'rate': '0.0',
                                                        'amount': '0.0',
                                                      });
                                                    }

                                                    // Combine PRODUCTS and PET_BOTTLE_PRODUCTS for PDF
                                                    Map<String, dynamic> combinedProducts = {};
                                                    if (widget.customerData.products.isNotEmpty) {
                                                      combinedProducts.addAll(widget.customerData.products);
                                                    }
                                                    if (widget.customerData.petBottleProducts.isNotEmpty) {
                                                      widget.customerData.petBottleProducts.forEach((key, value) {
                                                        if (!combinedProducts.containsKey(key)) {
                                                          combinedProducts[key] = value;
                                                        }
                                                      });
                                                    }

                                                    // NEW: Also include the live FOC request products from provider
                                                    if (provider.petBottleFocProducts != null) {
                                                      provider.petBottleFocProducts!.forEach((key, value) {
                                                        var liveFoc = ProductsModel.fromMap(value as Map<String, dynamic>);
                                                        if (!combinedProducts.containsKey(key)) {
                                                          combinedProducts[key] = liveFoc;
                                                        } else {
                                                          if (liveFoc.focCount > 0) {
                                                              combinedProducts[key]!.focCount = liveFoc.focCount;
                                                              combinedProducts[key]!.focApprovalStatus = liveFoc.focApprovalStatus;
                                                          }
                                                        }
                                                      });
                                                    }

                                                    if (combinedProducts.isNotEmpty) {
                                                      combinedProducts.forEach((key, value) {
                                                        if (value.productStatus == "COUPON_PRODUCT") {
                                                          return;
                                                        }
                                                        final planType = (value.plans == 'Sale' || value.plans == 'Facility')
                                                            ? value.plans ?? ''
                                                            : 'Sale';
                                                        final amount = value.plans == 'Facility'
                                                            ? 0.0
                                                            : (value.price ?? 0.0) * (value.quantity ?? 0);
                                                        final rate = value.plans == 'Facility'
                                                            ? '0.0'
                                                            : (value.price ?? 0.0).toString();

                                                        if ((value.quantity ?? 0) > 0) {
                                                          items.add({
                                                            'name': value.productName,
                                                            'type': planType,
                                                            'quantity': value.quantity,
                                                            'rate': rate,
                                                            'amount': amount.toString(),
                                                            'taxType': value.taxType,
                                                          });
                                                        }

                                                        if ((value.focCount ?? 0) > 0) {
                                                          items.add({
                                                            'name': value.productName,
                                                            'type': 'FOC',
                                                            'quantity': value.focCount,
                                                            'rate': '0.0',
                                                            'amount': '0.0',
                                                          });
                                                        }
                                                      });
                                                    }

                                                    if (widget.customerData
                                                        .coupons.isNotEmpty) {
                                                      widget
                                                          .customerData.coupons
                                                          .forEach(
                                                              (key, value) {
                                                        items.add({
                                                          'name': value.name,
                                                          'type': 'Sale',
                                                          'quantity': 1,
                                                          'rate': value.price
                                                                  ?.toString() ??
                                                              '0.00',
                                                          'amount': value.price
                                                              .toString(),
                                                        });
                                                      });
                                                    }

                                                    // double totalAmount =
                                                    //     items.fold(
                                                    //   0.0,
                                                    //   (price, element) =>
                                                    //       price +
                                                    //       double.parse(element[
                                                    //           'amount']),
                                                    // );
                                                    final taxCat = widget.customerData.customerTaxCategory ?? '';
                                                    final List<Map<String, dynamic>> filteredItems = items
                                                        .where((item) =>
                                                    !((item['name'] ?? '').toString().toLowerCase().contains('five gallon') &&
                                                        (item['type'] ?? '').toString().toLowerCase() == 'deposit'))
                                                        .toList();
                                                    double totalAmount = filteredItems
                                                        .fold(0.0, (price, item) {
                                                      double qty = (item['quantity'] is num)
                                                          ? item['quantity'].toDouble()
                                                          : double.tryParse(item['quantity'].toString()) ?? 0;
                                                      double rate = double.tryParse(item['rate'].toString()) ?? 0;
                                                      // double unitPrice = taxCat == "INCLUDING" ? rate / 1.05 : rate;
                                                      double unitPrice =
                                                      (taxCat == "INCLUDING" &&
                                                          (item['taxType'] ?? '').toString() != "EXCLUDING")
                                                          ? rate / 1.05
                                                          : rate;
                                                      double gross = qty * unitPrice;
                                                      double vat = gross * 0.05;
                                                      return price + gross + vat;
                                                    });
                                                    final pdfBytes =
                                                        await InvoicePDFGenerator
                                                            .generateInvoicePDF(
                                                      customerName: widget
                                                          .customerData
                                                          .customerName,
                                                      address:
                                                          '${widget.customerData.region},Route ${widget.customerData.route}, ${widget.customerData.buildingName},${widget.customerData.buildingNumber},',
                                                      buildingName:
                                                          ' ${widget.customerData.buildingName}',
                                                      buildingNumber:
                                                          ' ${widget.customerData.buildingNumber}',
                                                      floorNumber:
                                                          ' ${widget.customerData.floor}',
                                                      roomNumber:
                                                          ' ${widget.customerData.roomNumber}',
                                                      phone: widget.customerData
                                                          .customerPhone,
                                                      email: widget
                                                          .customerData.email,
                                                      refNo: widget.customerData
                                                          .customerId,
                                                      date: provider
                                                          .outputDateFormat
                                                          .format(widget
                                                              .customerData
                                                              .createdAt!),
                                                      serviceDay: widget
                                                          .customerData
                                                          .serviceDay
                                                          .join(", "),
                                                      salesExecutive: widget
                                                          .customerData
                                                          .serviceDay
                                                          .join(", "),
                                                      paymentType: widget
                                                          .customerData
                                                          .paymentType
                                                          .join(','),
                                                      items: filteredItems,
                                                      totalAmount: totalAmount,
                                                      route: widget
                                                          .customerData.route,
                                                      billid: widget
                                                          .customerData
                                                          .customerId
                                                          .substring(2),
                                                      region: widget
                                                          .customerData.region,
                                                      context: context,
                                                      model:
                                                          widget.customerData,
                                                      showDeliveryNote:
                                                          showDeliveryNote,
                                                    );
                                                    // View PDF only (no download/share)
                                                    await Printing.layoutPdf(
                                                        onLayout: (_) async =>
                                                            pdfBytes);
                                                  } catch (e) {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      SnackBar(
                                                          content: Text(
                                                              'Failed to generate PDF: ${e.toString()}')),
                                                    );
                                                  } finally {
                                                    provider
                                                        .isViewInvoice(false);
                                                  }
                                                },
                                                child: Container(
                                                  height: height / 19,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                    color: Colors.white,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                    border: Border.all(
                                                        color: Colors.black,
                                                        width: 0.5),
                                                  ),
                                                  child: provider.viewInvoice
                                                      ? const SizedBox(
                                                          height: 18,
                                                          width: 18,
                                                          child:
                                                              CircularProgressIndicator(
                                                                  color:
                                                                      blue2C3F),
                                                        )
                                                      : Row(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          children: [
                                                            const Icon(
                                                                Icons
                                                                    .remove_red_eye,
                                                                color:
                                                                    blue3F9D),
                                                            const SizedBox(
                                                                width: 6),
                                                            Text_Widget(
                                                              text: viewLabel,
                                                              fontSize: 12,
                                                              fontweight: wt500,
                                                            )
                                                          ],
                                                        ),
                                                ),
                                              );
                                            }),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  sizedBoxHT10,
                                ],
                              ),
                            ),
                          Container(
                            margin: EdgeInsets.only(top: 16),
                            padding: EdgeInsets.symmetric(
                                horizontal: 12, vertical: 13),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(24),
                            ),
                            child: Column(
                              children: [
                                sizedBoxHT3,
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: 'Order Summary  ',
                                      fontSize: font14,
                                      fontweight: wt500,
                                    ),
                                  ],
                                ),
                                sizedBoxHT5,

                                Consumer<SalesExecutiveProvider>(
                                  builder: (context, provider, child) {
                                    final deposit = widget
                                        .customerData.fiveGallonBottle!.deposit;
                                    final facility = widget.customerData
                                        .fiveGallonBottle!.facility;
                                    final totalCount = deposit + facility;

                                    if (totalCount == 0)
                                      return const SizedBox.shrink();

                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 4),
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text:
                                                    'Water ($totalCount Item)',
                                                fontSize: font14,
                                              ),
                                              // Text_Widget(
                                              //   text:
                                              //       "${(widget.customerData.customerPrice * (deposit + facility)) - (provider.noOfCouponsInBills * widget.customerData.customerPrice)} AED",
                                              //   // "${provider.waterPrice*(deposit+facility)} AED",
                                              //   fontSize: font14,
                                              // ),
                                              Text_Widget(
                                                text:
                                                "${((widget.customerData.customerPrice * (deposit + facility)) - (provider.noOfCouponsInBills * widget.customerData.customerPrice)).toStringAsFixed(2)} AED",
                                                // "${provider.waterPrice*(deposit+facility)} AED",
                                                fontSize: font14,
                                              ),
                                            ],
                                          ),
                                        ),
                                        if (deposit != 0)
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text:
                                                      'Five Gallon - Deposit ($deposit)',
                                                fontSize: font14,
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${(deposit * (widget.customerData.fiveGallonBottle!.depositPrice > 0 ? widget.customerData.fiveGallonBottle!.depositPrice : provider.fiveGallonBottlePrice)).toStringAsFixed(2)} AED',
                                                fontSize: font14,
                                              ),
                                            ],
                                          ),
                                        sizedBoxHT5,
                                        if (facility != 0)
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text:
                                                    'Five Gallon - Facility (${facility})',
                                                fontSize: font14,
                                              ),
                                              Text_Widget(
                                                text: '0.0 AED',
                                                fontSize: font14,
                                              ),
                                            ],
                                          ),
                                        if (provider.noOfCouponsInBills != 0)
                                          Padding(
                                            padding:
                                                const EdgeInsets.only(top: 5.0),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Text_Widget(
                                                  text:
                                                      'Coupons (${provider.noOfCouponsInBills})',
                                                  fontSize: font14,
                                                ),
                                                // Text_Widget(
                                                //   text: '0.0 AED',
                                                //   fontSize: font14,
                                                // ),
                                              ],
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                ),

                                if (widget.customerData.addedByType=="sales executive"?((widget.customerData.extraApprovedFocCount??0) > 0):(widget.customerData.approvedFocBottles > 0))
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text:
                                              'FOC Water (${widget.customerData.addedByType=="sales executive"?(widget.customerData.extraApprovedFocCount??0):widget.customerData.approvedFocBottles} Item)',
                                          fontSize: font14,
                                        ),
                                        Text_Widget(
                                          text: "0.0 AED",
                                          // "${provider.waterPrice*(deposit+facility)} AED",
                                          fontSize: font14,
                                        ),
                                      ],
                                    ),
                                  ),
                                if (
                                (widget.customerData.addedByType == "sales executive"
                                    ? (widget.customerData.extraRequestedMFOCCount ?? 0)
                                    : (widget.customerData.approvedMarketingFocBottles ?? 0)
                                ) > 0
                                )
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 4),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text_Widget(
                                          text:
                                              'M-FOC Water (${widget.customerData.addedByType == "sales executive"
                                                  ? (widget.customerData.extraRequestedMFOCCount ?? 0)
                                                  : (widget.customerData.approvedMarketingFocBottles ?? 0)
                                              } Item)',
                                          fontSize: font14,
                                        ),
                                        Text_Widget(
                                          text: "0.0 AED",
                                          fontSize: font14,
                                        ),
                                      ],
                                    ),
                                  ),
                                sizedBoxHT5,
                                 Consumer<SalesExecutiveProvider>(
                                   builder: (context, salesExPro, child) {
                                     return (widget.customerData.products.values.any((e) => e.productStatus != "COUPON_PRODUCT") ||
                                             widget.customerData.petBottleProducts.values.any((e) => e.productStatus != "COUPON_PRODUCT") ||
                                             (salesExPro.petBottleFocProducts != null &&
                                                 salesExPro.petBottleFocProducts!.values.any((v) {
                                                   var liveFoc = ProductsModel.fromMap(v as Map<String, dynamic>);
                                                   return liveFoc.productStatus != "COUPON_PRODUCT";
                                                 })))
                                         ? Row(
                                             children: [
                                               Container(
                                                 decoration: BoxDecoration(
                                                     color: blueF3FF,
                                                     borderRadius:
                                                         BorderRadius.circular(26)),
                                                 child: Text_Widget(
                                                   text: 'Other Items',
                                                   fontSize: font10,
                                                   color: blue3F9D,
                                                 ),
                                               ),
                                             ],
                                           )
                                         : const SizedBox.shrink();
                                   },
                                 ),

                                sizedBoxHT5,
                                Consumer<SalesExecutiveProvider>(
                                  builder: (context,value1,child) {
                                    Map<String, dynamic> combined = {};
                                    combined.addAll(widget.customerData.products);
                                    widget.customerData.petBottleProducts.forEach((k, v) {
                                      if (!combined.containsKey(k)) combined[k] = v;
                                    });
                                    if (value1.petBottleFocProducts != null) {
                                      value1.petBottleFocProducts!.forEach((k, v) {
                                        var liveFoc = ProductsModel.fromMap(v as Map<String, dynamic>);
                                        if (!combined.containsKey(k)) {
                                          combined[k] = liveFoc;
                                        } else {
                                          if (liveFoc.focCount > 0) {
                                            combined[k].focCount = liveFoc.focCount;
                                            combined[k].focApprovalStatus = liveFoc.focApprovalStatus;
                                          }
                                        }
                                      });
                                    }
                                    var list = combined.values
                                        .where((e) =>
                                            e.productStatus != "COUPON_PRODUCT")
                                        .toList();

                                    return ListView.builder(
                                        shrinkWrap: true,
                                        itemCount: list.length,
                                        physics: const NeverScrollableScrollPhysics(),
                                        itemBuilder: (BuildContext context55, int index) {
                                          var item = list[index];
                                          return Column(
                                            children: [
                                              if (item.quantity > 0)
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(top: 5),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text_Widget(
                                                          text:
                                                              "${item.productName}-${item.plans}(${item.quantity})",
                                                          fontSize: font14,
                                                        ),
                                                      ),
                                                      Text_Widget(
                                                        text: item.plans ==
                                                                'Facility'
                                                            ? '0.0 AED'
                                                            : "${(item.price * item.quantity).toStringAsFixed(2)} AED",
                                                        fontSize: font14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              if (item.focCount > 0 && item.focApprovalStatus == 'APPROVED')
                                                Padding(
                                                  padding:
                                                      const EdgeInsets.only(top: 5),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceBetween,
                                                    children: [
                                                      Expanded(
                                                        child: Text_Widget(
                                                          text:
                                                              "${item.productName} - FOC(${item.focCount})",
                                                          fontSize: font14,
                                                        ),
                                                      ),
                                                      Text_Widget(
                                                        text: "0.0 AED",
                                                        fontSize: font14,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                            ],
                                          );
                                        });
                                  }
                                ),
                                // if(widget.customerData.approvedFocBottles>0)
                                //   Padding(
                                //     padding: const EdgeInsets.only(bottom: 4),
                                //     child: Row(
                                //       mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                //       children: [
                                //         Text_Widget(
                                //           text: 'FOC Bottle (${widget.customerData.approvedFocBottles} Item)',
                                //           fontSize: font14,
                                //         ),
                                //         Text_Widget(
                                //           text:
                                //           "0.0 AED",
                                //           // "${provider.waterPrice*(deposit+facility)} AED",
                                //           fontSize: font14,
                                //         ),
                                //       ],
                                //     ),
                                //   ),
                                sizedBoxHT3,
                                ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount:
                                        widget.customerData.coupons.length,
                                    itemBuilder:
                                        (BuildContext context55, int index) {
                                      var couponsList = widget
                                          .customerData.coupons.values
                                          .toList();
                                      var item = couponsList[index];
                                      return Padding(
                                        padding: const EdgeInsets.only(top: 5),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: Text_Widget(
                                                text: "${item.name ?? ''}",
                                                fontSize: font14,
                                              ),
                                            ),
                                            Text_Widget(
                                              text: "${item.price ?? '0'} AED",
                                              fontSize: font14,
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                sizedBoxHT3,
                                const Divider(
                                  color: grey9B9B,
                                  thickness: 1,
                                ),

                                sizedBoxHT3,
                                Consumer<SalesExecutiveProvider>(
                                  builder:
                                      (context90, salesExecutivePro, child) {
                                    // Calculate total deposit amount (NO VAT on deposits)
                                    // 1. Five Gallon deposits
                                    double fiveGallonDepositAmount = widget
                                            .customerData
                                            .fiveGallonBottle!
                                            .deposit *
                                        (widget.customerData.fiveGallonBottle!.depositPrice > 0
                                            ? widget.customerData.fiveGallonBottle!.depositPrice
                                            : salesExecutivePro.fiveGallonBottlePrice);

                                    // 2. Accessories with Deposit plan
                                    double accessoriesDepositAmount = widget
                                        .customerData.products.values
                                        .where(
                                            (item) => item.plans == "Deposit")
                                        .fold(
                                            0.0,
                                            (sum, item) =>
                                                sum +
                                                (item.price * item.quantity));

                                    // Total deposit amount (excluded from VAT)
                                    double totalDepositAmount =
                                        fiveGallonDepositAmount +
                                            accessoriesDepositAmount;

                                    // ★★★ പുതിയ കാൽക്കുലേഷൻ ഇവിടെയാണ് ആഡ് ചെയ്തത് ★★★
                                    // 1. Water Amount
                                    final int depositQty = widget.customerData.fiveGallonBottle?.deposit ?? 0;
                                    final int facilityQty = widget.customerData.fiveGallonBottle?.facility ?? 0;
                                    final int totalWaterBottles = depositQty + facilityQty;
                                    double waterAmount = (widget.customerData.customerPrice * totalWaterBottles) -
                                        (salesExecutivePro.noOfCouponsInBills * widget.customerData.customerPrice);
                                    if (waterAmount < 0) waterAmount = 0;
                                    // 2. Accessories & Other Products Amount
                                    double accessoriesSaleAmount = widget.customerData.products.values
                                        .where((item) => item.plans != "Deposit" && item.plans != "Facility")
                                        .fold(0.0, (sum, item) => sum + (item.price * item.quantity));
                                    // 3. Pet Bottles Amount
                                    double petBottlesAmount = widget.customerData.petBottleProducts.values
                                        .fold(0.0, (sum, item) => sum + (item.price * item.quantity));
                                    // 4. Coupons Amount
                                    double couponsAmount = widget.customerData.coupons.values
                                        .fold(0.0, (sum, item) => sum + (double.tryParse(item.price.toString()) ?? 0.0));
                                    // Base total (എല്ലാ ഐറ്റങ്ങളുടെയും തുക കൂട്ടി എടുക്കുന്നു)
                                    double baseTotal = waterAmount +
                                        totalDepositAmount +
                                        accessoriesSaleAmount +
                                        petBottlesAmount +
                                        couponsAmount;

                                    // Taxable amount = Total - All deposits
                                    double taxableAmount =
                                        baseTotal - totalDepositAmount;
                                    final bool hasExclProduct = widget.customerData.products.values
                                        .any((e) => e.taxType == "EXCLUDING");
                                    final bool custExcl = widget.customerData.customerTaxCategory == "EXCLUDING" ||
                                        (widget.customerData.customerTaxCategory?.isEmpty ?? true);
                                    final bool showVat = (custExcl || hasExclProduct) && taxableAmount > 0;
                                    double vatAmount = 0.0;
                                    double finalTotal =
                                        baseTotal;


                                    // Default: no VAT
                                    // Calculate VAT ONLY on taxable items (excluding deposits)
                                    // Only for EXCLUDING customers (or empty/null tax category)
                                    // if ((widget.customerData
                                    //                 .customerTaxCategory ==
                                    //             "EXCLUDING" ||
                                    //         (widget
                                    //                 .customerData
                                    //                 .customerTaxCategory
                                    //                 ?.isEmpty ??
                                    //             true)) &&
                                    //     taxableAmount > 0) {
                                    if (showVat) {
                                      // vatAmount = taxableAmount * 0.05; // 5% VAT on non-deposit items only
                                      // vatAmount = taxableAmount * 0.05; // 5% VAT on non-deposit items only
                                      vatAmount = widget.customerData
                                          .totalVatAmount; // 5% VAT on non-deposit items only
                                      // finalTotal = baseTotal + vatAmount;
                                    }

                                    return Column(
                                      children: [
                                        // Show Subtotal and VAT breakdown ONLY for Tax Invoice (NOT Delivery Note)
                                        // AND ONLY for EXCLUDING customers with taxable amount > 0
                                        // if (!showDeliveryNote &&
                                        //     (widget.customerData
                                        //                 .customerTaxCategory ==
                                        //             "EXCLUDING" ||
                                        //         (widget
                                        //                 .customerData
                                        //                 .customerTaxCategory
                                        //                 ?.isEmpty ??
                                        //             true)) &&
                                        //     taxableAmount > 0) ...[
                                        if (!showDeliveryNote && showVat) ...[
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: 'Subtotal',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${(finalTotal - vatAmount).toStringAsFixed(2)} AED',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT5,
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: 'VAT (5%)',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${vatAmount.toStringAsFixed(2)} AED',
                                                fontSize: font14,
                                                fontweight: wt500,
                                              ),
                                            ],
                                          ),
                                          if (totalDepositAmount > 0) ...[
                                            sizedBoxHT5,
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: 'Deposit (No VAT)',
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                                Text_Widget(
                                                  text:
                                                      '${totalDepositAmount.toStringAsFixed(2)} AED',
                                                  fontSize: font14,
                                                  fontweight: wt500,
                                                ),
                                              ],
                                            ),
                                          ],
                                          sizedBoxHT5,
                                        ],
                                        // Total - always shown
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text_Widget(
                                              text: 'Total',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                            Text_Widget(
                                              text:
                                                  '${finalTotal.toStringAsFixed(2)} AED',
                                              fontSize: font14,
                                              fontweight: wt600,
                                            ),
                                          ],
                                        ),
                                        if (salesExecutivePro.cashInBills > 0 ||
                                            salesExecutivePro.cardInBills > 0 ||
                                            salesExecutivePro.bankAmountInBills > 0) ...[
                                          const Divider(
                                            color: grey9B9B,
                                            thickness: 0.5,
                                          ),
                                          sizedBoxHT5,
                                          if (salesExecutivePro.cashInBills > 0) ...[
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: 'Cash',
                                                  fontSize: font13,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                                Text_Widget(
                                                  text:
                                                      '${salesExecutivePro.cashInBills.toStringAsFixed(2)} AED',
                                                  fontSize: font13,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT5,
                                          ],
                                          if (salesExecutivePro.cardInBills > 0) ...[
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: salesExecutivePro.cardTypeInBills.isNotEmpty
                                                      ? 'Card (${salesExecutivePro.cardTypeInBills})'
                                                      : 'Card',
                                                  fontSize: font13,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                                Text_Widget(
                                                  text:
                                                      '${salesExecutivePro.cardInBills.toStringAsFixed(2)} AED',
                                                  fontSize: font13,
                                                  fontweight: wt500,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT5,
                                          ],
                                        ],
                                        if (salesExecutivePro.bankAmountInBills > 0) ...[         // ★ NEW BLOCK
                                          Row(
                                            mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text_Widget(
                                                text: salesExecutivePro.bankTypeInBills.isNotEmpty
                                                    ? 'Online (${salesExecutivePro.bankTypeInBills})'
                                                    : 'Online',
                                                fontSize: font13,
                                                fontweight: wt500,
                                                color: grey5454,
                                              ),
                                              Text_Widget(
                                                text:
                                                '${salesExecutivePro.bankAmountInBills.toStringAsFixed(2)} AED',
                                                fontSize: font13,
                                                fontweight: wt500,
                                                color: grey5454,
                                              ),
                                            ],
                                          ),
                                          sizedBoxHT5,
                                        ],
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      )
                    : const SizedBox.shrink(),
                sizedBoxHT20,
                const SizedBox(height: 50),
              ],
            ),
          ),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      floatingActionButton: Consumer2<SalesManProvider, SalesExecutiveProvider>(
        builder: (context12, salesmanPro, salesExecutivePro, child) {
          return Container(
            height: 45,
            width: width,
            margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(25),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.2),
                  spreadRadius: 1,
                  blurRadius: 3,
                  offset: const Offset(0, 1),
                ),
              ],
            ),
            child: ElevatedButton(
              onPressed: () => runOnce(() async {
                if (salesmanPro.customerDetailsLoading) {
                  showCustomLoader(context);
                  return;
                }

                final BuildContext savedContext = context;

                salesmanPro.customerDetailsLoader(true);
                showCustomLoader(context);

                try {
                  salesmanPro.toggleDismiss();
                  salesmanPro.clearExtraAgreementControllers();
                  salesmanPro.clearReturnControllers();
                  salesmanPro.clearLostControllers();
                  salesmanPro.clearCancelAgreement();
                  salesmanPro.notifyAgreementPdf(false);

                  var fetchedCustomerDetails =
                  await salesmanPro.getCustomerDetails(widget.customerData.customerId);
                  salesmanPro.clearSaleDetailsControllers(fetchedCustomerDetails);

                  if (fetchedCustomerDetails != null) {
                    final prefs = await SharedPreferences.getInstance();
                    List<String>? staffRouteId = prefs.getStringList('routeId') ?? [];
                    final String routeId = staffRouteId.isNotEmpty
                        ? staffRouteId.first
                        : widget.customerData.route;
                    final String addedById = prefs.getString('userId') ?? '';
                    final String addedByName = prefs.getString('userName') ?? '';
                    final String addedByPhone = prefs.getString('phoneNumber') ??
                        prefs.getString('commonPhoneNumber') ??
                        '';
                    final String userDesignation = prefs.getString('job_role') ?? '';


                    final String targetStockId = (userDesignation == "Sales Executive")
                        ? addedById
                        : routeId;

                    final totalDsrBottle = await salesmanPro.todayBalanceDsrBottles(
                      targetStockId,
                      fetchedCustomerDetails.customerId,
                    );

                    int balanceDsr = fetchedCustomerDetails.dsrBottles - totalDsrBottle;
                    balanceDsr = balanceDsr < 0 ? 0 : balanceDsr;

                    final totalFocBottle = await salesmanPro.todayBalanceFocBottles(
                      targetStockId,
                      fetchedCustomerDetails.customerId,
                    );

                    final totalMFocBottle = await salesmanPro.todayBalanceMarketingFocBottles(
                      targetStockId,
                      fetchedCustomerDetails.customerId,
                    );

                    int balanceFoc =
                        fetchedCustomerDetails.approvedFocBottles - totalFocBottle;

                    int balanceMFoc =
                        (fetchedCustomerDetails.approvedMarketingFocBottles ?? 0) -
                            totalMFocBottle;

                    balanceFoc = balanceFoc < 0 ? 0 : balanceFoc;

                    final updatedCustomerDetails = fetchedCustomerDetails.copyWith(
                      dsrBottles: balanceDsr,
                      approvedFocBottles: balanceFoc,
                      approvedMarketingFocBottles: balanceMFoc,
                    );
                    salesExecutivePro.clearQrControllers();
                    if (routeId.isNotEmpty) {
                      salesExecutivePro.checkStockAvailable(routeId);
                    }
                    salesmanPro.dismissSaleBool();
                    salesmanPro.showOtherProducts(updatedCustomerDetails);

                    salesmanPro.fetchPetBottlesAndTissue();
                    salesmanPro.salesDetailsGrandTotalSum(updatedCustomerDetails);
                    salesmanPro.notifySalesShowCount(updatedCustomerDetails);
                    salesmanPro.getCustomerCoupons(
                      updatedCustomerDetails.region,
                      customerId: updatedCustomerDetails.customerId,
                    );
                    salesmanPro.setMFocDetails(
                        (updatedCustomerDetails.extraRequestedMFOCCount ?? 0));
                    salesmanPro.setApprovedFocCount(
                        (updatedCustomerDetails.extraRequestedCount ?? 0));
                    await salesmanPro.getFiveGallonProductId();

                    hideCustomLoader(context);
                    await Future.delayed(const Duration(milliseconds: 200));

                    callNext(
                      SalesDetailsScreen(
                        customerData: updatedCustomerDetails,
                        addedByPhone: addedByPhone,
                        addedById: addedById,
                        addedByName: addedByName,
                        fromWhere: 'SALES',
                        phoneOrderId: '',
                        userDesignation: userDesignation,
                        fromShiftLocation: 'No',
                        newfrom: userDesignation == "Sales Executive" ? 'SALES_EXECUTIVE' : null,
                      ),
                      savedContext,
                    );
                  } else {
                    hideCustomLoader(context);
                    await Future.delayed(const Duration(milliseconds: 200));

                    ScaffoldMessenger.of(savedContext).showSnackBar(
                      const SnackBar(content: Text('Customer details not found')),
                    );
                  }
                } finally {
                  salesmanPro.customerDetailsLoader(false);
                }
              }),
              style: ElevatedButton.styleFrom(
                side: const BorderSide(color: violet3F9D),
                backgroundColor: Colors.white,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 8),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(20),
                ),
                elevation: 0,
              ),
              child: const Text(
                'Sale Again',
                style: TextStyle(
                  fontSize: 16,
                  color: violet3F9D,
                  fontFamily: "Poppins",
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Future<void> _handleShareAgreement(
    BuildContext context,
    SalesExecutiveProvider provider,
    CustomerDetailsModel customerData,
    String agreementId,
    String staffPhone,
  ) async {
    if (provider.isDownloading) {
      showCustomSnackBar(context);
      return;
    }

    provider.downloadLoaderOn();

    try {
      // Build items list
      List<Map<String, dynamic>> items = [];
      final bottle = widget.customerData.fiveGallonBottle;
      // if(widget.customerData.approvedFocBottles>0){
      //   items.add({
      //     'name': 'FOC Bottle',
      //     'type': 'Facility',
      //     'quantity': widget.customerData.approvedFocBottles,
      //     // 'rate': '6.5',
      //     'rate':'0.0',
      //     'amount': '0.0',
      //   });
      // }
      // if((widget.customerData.approvedMarketingFocBottles ?? 0) > 0){
      //   items.add({
      //     'name': 'M-FOC Bottle',
      //     'type': 'Facility',
      //     'quantity': widget.customerData.approvedMarketingFocBottles,
      //     'rate':'0.0',
      //     'amount': '0.0',
      //   });
      // }
      // Five Gallon Bottle Deposit
      if (bottle.deposit != 0) {
        final double effectiveDepositPrice = bottle.depositPrice > 0 ? bottle.depositPrice : provider.fiveGallonBottlePrice;
        final depositAmount = bottle.deposit * effectiveDepositPrice;
        items.add({
          'name': 'Five Gallon Bottle',
          'type': 'Deposit',
          'quantity': bottle.deposit,
          // 'rate': (provider.fiveGallonBottlePrice + provider.waterPrice).toString(),
          'rate': (effectiveDepositPrice).toString(),
          'amount': depositAmount.toString(),
        });
      }

      // // Five Gallon Bottle Facility
      // if (bottle.facility != 0) {
      //   items.add({
      //     'name': 'Five Gallon Bottle',
      //     'type': 'Facility',
      //     'quantity': bottle.facility,
      //     'rate': '0.0',
      //     'amount': '0.0',
      //   });
      // }

      ///  Combine Facility + FOC + Marketing FOC
int totalFacilityBottles=0;
      if (widget.customerData.addedByType == "sales executive") {
        totalFacilityBottles = (bottle.facility ?? 0) +
            (widget.customerData.extraRequestedMFOCCount ?? 0) +
            (widget.customerData.extraApprovedFocCount ?? 0);
      } else {
        totalFacilityBottles = (bottle.facility ?? 0) +
            (widget.customerData.approvedFocBottles ?? 0) +
            (widget.customerData. approvedMarketingFocBottles?? 0);
      }
      if (totalFacilityBottles > 0) {
        items.add({
          'name': 'Five Gallon Bottle',
          'type': 'Facility',
          'quantity': totalFacilityBottles,
          'rate': '0.0',
          'amount': '0.0',
        });
      }

      // Accessories (Robust coupon filtering)
      widget.customerData.products.forEach((key, value) {
        final name = value.productName.toLowerCase();
        final status = value.productStatus;
        if (name.contains('coupon') && !name.contains('cooler') && !name.contains('dispenser') && status != "COUPON_PRODUCT") {
          return;
        }

        if (widget.customerData.isExistingCustomer != "YES") {
          if (value.productCategory == "Accessories") {
            final planType = value.plans ?? 'Sale';
            final amount =
                planType == 'Facility' ? 0.0 : value.price * value.quantity;
            final rate =
                planType == 'Facility' ? '0.0' : value.price.toString();

            items.add({
              'name': value.productName,
              'type': planType,
              'quantity': value.quantity,
              'rate': rate,
              'amount': amount.toString(),
              'taxType': value.taxType,
            });
          }
        } else {
          if (value.productCategory == "Accessories" && value.plans != 'Sale') {
            final planType = value.plans ?? 'Sale';
            final amount =
                planType == 'Facility' ? 0.0 : value.price * value.quantity;
            final rate =
                planType == 'Facility' ? '0.0' : value.price.toString();

            items.add({
              'name': value.productName,
              'type': planType,
              'quantity': value.quantity,
              'rate': rate,
              'amount': amount.toString(),
              'taxType': value.taxType,
            });
          }
        }
      });

      // --- Coupons processing (Removed as per request) ---

      // Calculate total amount
      double totalAmount =
          items.fold(0.0, (sum, item) => sum + double.parse(item['amount']));

      // Generate PDF
      final pdfBytes = await AgreementPDFGenerator.generateAgreementPDF(
        customerName: widget.customerData.customerName,
        address:
            '${widget.customerData.region}, Route ${widget.customerData.route}, ${widget.customerData.buildingName}, ${widget.customerData.buildingNumber},',
        buildingName: widget.customerData.buildingName,
        buildingNumber: widget.customerData.buildingNumber,
        floorNumber: widget.customerData.floor,
        roomNumber: widget.customerData.roomNumber,
        phone: widget.customerData.customerPhone,
        staffPhone: staffPhone,
        email: widget.customerData.email,
        refNo: widget.customerData.customerId,
        date: provider.outputDateFormat.format(widget.customerData.createdAt!),
        serviceDay: widget.customerData.serviceDay.join(", "),
        salesExecutive: widget.customerData.serviceDay.join(", "),
        paymentType: widget.customerData.paymentType.join(','),
        items: items,
        totalAmount: totalAmount,
        route: widget.customerData.route,
        billid: widget.customerData.customerId.substring(2),
        region: widget.customerData.region,
        context: context,
        agreementID: agreementId,
      );

      // Share the PDF
      final randomNumber = Random().nextInt(99);
      await Printing.sharePdf(
          bytes: pdfBytes, filename: 'agreement$randomNumber.pdf');
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to generate PDF: ${e.toString()}')),
      );
    } finally {
      provider.downloadLoaderOff();
    }
  }

  Future<void> _handleViewAgreement(
    BuildContext context,
    SalesExecutiveProvider provider,
    CustomerDetailsModel customerData,
    String agreementId,
    String staffPhone,
  ) async {
    if (provider.viewAgreement) {
      showCustomSnackBar(context);
      return;
    }

    provider.isViewAgreement(true);

    try {
      // Build items list
      List<Map<String, dynamic>> items = [];
      final bottle = widget.customerData.fiveGallonBottle;
      // if(widget.customerData.approvedFocBottles>0){
      //   items.add({
      //     'name': 'FOC Bottle',
      //     'type': 'Facility',
      //     'quantity': widget.customerData.approvedFocBottles,
      //     // 'rate': '6.5',
      //     'rate':'0.0',
      //     'amount': '0.0',
      //   });
      // }
      // if((widget.customerData.approvedMarketingFocBottles ?? 0) > 0){
      //   items.add({
      //     'name': 'M-FOC Bottle',
      //     'type': 'Facility',
      //     'quantity': widget.customerData.approvedMarketingFocBottles,
      //     'rate':'0.0',
      //     'amount': '0.0',
      //   });
      // }
      // Five Gallon Bottle Deposit
      if (bottle.deposit != 0) {
        final double effectiveDepositPrice = bottle.depositPrice > 0 ? bottle.depositPrice : provider.fiveGallonBottlePrice;
        final depositAmount = bottle.deposit * effectiveDepositPrice;
        items.add({
          'name': 'Five Gallon Bottle',
          'type': 'Deposit',
          'quantity': bottle.deposit,
          'rate': (effectiveDepositPrice).toString(),
          'amount': depositAmount.toString(),
        });
      }

      // // Five Gallon Bottle Facility
      // if (bottle.facility != 0) {
      //   items.add({
      //     'name': 'Five Gallon Bottle',
      //     'type': 'Facility',
      //     'quantity': bottle.facility,
      //     'rate': '0.0',
      //     'amount': '0.0',
      //   });
      // }
      /// Combine Facility + FOC + Marketing FOC
      print(bottle.facility);
      print(widget.customerData.approvedFocBottles);
      print(widget.customerData.approvedMarketingFocBottles);
      print("widget.customerData.approvedMarketingFocBottles");
      int totalFacilityBottles = 0;
      if (widget.customerData.addedByType == "sales executive".toLowerCase()) {
        totalFacilityBottles = (bottle.facility ?? 0) +
            (widget.customerData.extraRequestedMFOCCount ?? 0) +
            (widget.customerData.extraApprovedFocCount ?? 0);
      } else {
        totalFacilityBottles = (bottle.facility ?? 0) +
            (widget.customerData.approvedFocBottles ?? 0) +
            (widget.customerData. approvedMarketingFocBottles?? 0);
      }

      if (totalFacilityBottles > 0) {
        items.add({
          'name': 'Five Gallon Bottle',
          'type': 'Facility',
          'quantity': totalFacilityBottles,
          'rate': '0.0',
          'amount': '0.0',
        });
      }
      // Accessories (Robust coupon filtering)
      widget.customerData.products.forEach((key, value) {
        final name = value.productName.toLowerCase();
        final status = value.productStatus;
        if (name.contains('coupon') && !name.contains('cooler') && !name.contains('dispenser') && status != "COUPON_PRODUCT") {
          return;
        }

        if (widget.customerData.isExistingCustomer != "YES") {
          if (value.productCategory == "Accessories") {
            final planType = value.plans ?? 'Sale';
            final amount =
                planType == 'Facility' ? 0.0 : value.price * value.quantity;
            final rate =
                planType == 'Facility' ? '0.0' : value.price.toString();

            items.add({
              'name': value.productName,
              'type': planType,
              'quantity': value.quantity,
              'rate': rate,
              'amount': amount.toString(),
              'taxType': value.taxType,
            });
          }
        } else {
          if (value.productCategory == "Accessories" && value.plans != 'Sale') {
            final planType = value.plans ?? 'Sale';
            final amount =
                planType == 'Facility' ? 0.0 : value.price * value.quantity;
            final rate =
                planType == 'Facility' ? '0.0' : value.price.toString();

            items.add({
              'name': value.productName,
              'type': planType,
              'quantity': value.quantity,
              'rate': rate,
              'amount': amount.toString(),
              'taxType': value.taxType,
            });
          }
        }
      });

      // --- Coupons processing (Removed as per request) ---

      // Calculate total amount
      double totalAmount =
          items.fold(0.0, (sum, item) => sum + double.parse(item['amount']));

      // Generate PDF bytes
      final pdfBytes = await AgreementPDFGenerator.generateAgreementPDF(
        customerName: widget.customerData.customerName,
        address:
            '${widget.customerData.region}, Route ${widget.customerData.route}, ${widget.customerData.buildingName}, ${widget.customerData.buildingNumber},',
        buildingName: widget.customerData.buildingName,
        buildingNumber: widget.customerData.buildingNumber,
        floorNumber: widget.customerData.floor,
        roomNumber: widget.customerData.roomNumber,
        phone: widget.customerData.customerPhone,
        staffPhone: staffPhone,
        email: widget.customerData.email,
        refNo: widget.customerData.customerId,
        date: provider.outputDateFormat.format(widget.customerData.createdAt!),
        serviceDay: widget.customerData.serviceDay.join(", "),
        salesExecutive: widget.customerData.serviceDay.join(", "),
        paymentType: widget.customerData.paymentType.join(','),
        items: items,
        totalAmount: totalAmount,
        route: widget.customerData.route,
        billid: widget.customerData.customerId.substring(2),
        region: widget.customerData.region,
        agreementID: agreementId,
        context: context,
      );

      // View the PDF (no missing pages)
      await Printing.layoutPdf(
        onLayout: (format) async => pdfBytes,
      );
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Failed to generate PDF: ${e.toString()}')),
      );
    } finally {
      provider.isViewAgreement(false);
    }
  }
}

