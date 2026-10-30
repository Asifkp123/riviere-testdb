import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
import 'package:riviere/Modules/SalesManager/views/homeScreen.dart/assignedToMe_Screen.dart';

import 'package:url_launcher/url_launcher.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../../modalClass/modalClass.dart';

class CustomerDetailsScreenReplacement extends StatelessWidget {
  final CustomerCareTaskClass customerData;
  final String? from;
  CustomerDetailsScreenReplacement(
      {super.key, required this.customerData, this.from});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var container = WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, customerData);
        return false;
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: yellowFBE6,
              child: ImageIcon(AssetImage('assets/icons/markVacation_Img.png'),
                  color: yellowD300, size: 20),
            ),
            sizedBoxWT10,
            Text_Widget(
              text: "Mark Vacation",
              fontSize: font14,
            ),
            const Spacer(),
            IconButton(
              onPressed: () {
                showMarkVacationDialog(context);
              }
              //  => showMarkVacationDialog(context)
              ,
              icon: const Icon(
                Icons.navigate_next_outlined,
              ),
            ),
          ],
        ),
      ),
    );
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          back(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context565, value, _) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              sizedBoxHT10,
                              const CircleAvatar(
                                radius: 22,
                                backgroundColor: whiteFFFF,
                                backgroundImage:
                                    AssetImage('assets/icons/person2_Icon.png'),
                              ),
                            ],
                          ),
                          sizedBoxWT10,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: customerData.customerName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: customerData.customerPhone,
                                fontSize: font14,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.person_2_outlined,
                                      color: blue3F9D,
                                      size: 12,
                                    ),
                                    // Padding(
                                    //   padding: const EdgeInsets.only(left: 2),
                                    //   child: Text_Widget(
                                    //     text: customerData.classification,
                                    //     fontSize: font10,
                                    //     color: blue3F9D,
                                    //   ),
                                    // )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          FittedBox(
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 20),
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
                                    text: customerData!.customerStatus,
                                    fontSize: font16,
                                    fontweight: wt700,
                                    color: greenCB00,
                                  )
                                ],
                              ),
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
                                  Consumer<SalesManagerHomeScreenProvider>(
                                      builder: (context3, sxP, child) {
                                    return Text_Widget(
                                      text: sxP.customerAverageConsumption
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
                                  text: "Customer Price",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text:
                                      "${customerData.customerPrice.toStringAsFixed(2)} AED",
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
                                    // launchMaps(customerData.latitude,
                                    //     customerData.longitude);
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
                                        number: customerData.customerPhone,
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
                                        "tel://${customerData.customerPhone}"));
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
                      Text_Widget(
                          text: "DSR Bottles",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,
                      Text_Widget(
                          text: customerData.dsrBottles.toString(),
                          fontSize: font14),
                      sizedBoxHT10,
                      Text_Widget(
                          text: "Building Name",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,

                      Text_Widget(
                          text: customerData.buildingName, fontSize: font14),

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
                                    text: customerData.region,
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
                                    text: customerData.routeNumber,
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
                                    text: customerData.floor, fontSize: font14),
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
                                    text: customerData.roomNumber,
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
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Service Day",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       // Text_Widget(
                                //       //     text:
                                //       //     customerData.serviceDay,
                                //       //     fontSize: font14),
                                //     ],
                                //   ),
                                // ),

                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    // mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Customer ID",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.customerId,
                                          fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Whatsapp",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.customerWhatsapp
                                              .toString(),
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width / 4.5,
                                ),
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Next Service Date",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.lastServiceDate != null
                                //               ? DateFormat('dd MMM yyyy').format(customerData.lastServiceDate!.add(const Duration(days: 7)))
                                //               : '', fontSize: font14),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Email ID",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: (customerData.emailId ?? '').isEmpty
                                    ? 'Nil'
                                    : customerData.emailId!,
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Building Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.buildingLocation ?? '',
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.location, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Street Name",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.streetName.isNotEmpty
                                    ? customerData.streetName
                                    : "Nil",
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Main Road",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.mainRoad.isNotEmpty
                                    ? customerData.mainRoad
                                    : 'Nil',
                                fontSize: font14),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Salesman",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.addedByType?.toLowerCase()=='salesman'?customerData.addedByName:"NIL",
                                //           fontSize: font14),
                                //     ],
                                //   ),
                                // ),
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Sales Executive",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.addedByType?.toLowerCase()=='sales executive'?customerData.addedByName:"NIL",
                                //           fontSize: font14),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                            // sizedBoxHT10,
                            // Text_Widget(
                            //     text: "Previous Supplier",
                            //     color: grey9B9B,
                            //     fontSize: font12),
                            // sizedBoxHT5,
                            // Text_Widget(
                            //     text: customerData.previousSupplier.isEmpty?'Nil':customerData.previousSupplier,
                            //     fontSize: font14),
                            // sizedBoxHT10,
                            Text_Widget(
                                text: "Remarks",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: (customerData.remarks ?? '').isEmpty
                                    ? 'Nil'
                                    : customerData.remarks!,
                                fontSize: font14),
                          ],
                        ),

                      InkWell(
                        onTap: () {
                          value.toggle(); // Toggle function from provider
                        },
                        child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(5),
                            width: width / 1.2,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: greyF4F5,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: value.isExpanded
                                      ? 'View Less'
                                      : 'View More',
                                  fontSize: font16,
                                  color: blue3F9D,
                                ),
                              ],
                            )),
                      ),
                    ],
                  ),
                );
              }),
              from == "lost"
                  ? Container(
                      width: double.infinity,
                      margin: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 8),
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.2),
                            spreadRadius: 1,
                            blurRadius: 3,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: "Product Name",
                            fontSize: font14,
                            fontweight: wt500,
                            color: grey9B9B,
                          ),
                          sizedBoxHT8,
                          if (customerData.callType == "LostAgreement") ...[
                            if (customerData.fiveGallonBottleDetails != null &&
                                customerData.fiveGallonBottleDetails![
                                        'TOTAL_COUNT'] !=
                                    null)
                              Padding(
                                padding: EdgeInsets.only(bottom: 4),
                                child: Text_Widget(
                                  text:
                                      "Five Gallon Bottle (${customerData.fiveGallonBottleDetails!['TOTAL_COUNT']})",
                                  fontSize: font13,
                                  fontweight: wt500,
                                  color: Colors.black,
                                ),
                              ),
                            if (customerData.products.isNotEmpty)
                              ...customerData.products.values.map((product) {
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 4),
                                  child: Text_Widget(
                                    text:
                                        "${product['PRODUCT_NAME'] ?? ''} (${product['QUANTITY'] ?? 0})",
                                    fontSize: font13,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  ),
                                );
                              }).toList(),
                          ],
                          if (customerData.callType == "LostAdjustment") ...[
                            if (customerData.lostProducts != null)
                              ...customerData.lostProducts!.entries
                                  .map((entry) {
                                var product = entry.value;
                                return Padding(
                                  padding: EdgeInsets.only(bottom: 4),
                                  child: Text_Widget(
                                    text:
                                        "${product['PRODUCT_NAME'] ?? ''} (${product['QUANTITY'] ?? 0})",
                                    fontSize: font13,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  ),
                                );
                              }).toList(),
                          ],
                          sizedBoxHT8,
                          Text_Widget(
                            text: "Remark",
                            fontSize: font14,
                            fontweight: wt500,
                            color: grey9B9B,
                          ),
                          sizedBoxHT4,
                          Text_Widget(
                            text: (customerData.cancelRemark != null &&
                                    customerData.cancelRemark != '-' &&
                                    customerData.cancelRemark!.trim().isNotEmpty)
                                ? customerData.cancelRemark!
                                : (customerData.remarks != null &&
                                        customerData.remarks != '-' &&
                                        customerData.remarks!.trim().isNotEmpty)
                                    ? customerData.remarks!
                                    : '-',
                            fontSize: font13,
                            fontweight: wt500,
                            color: Colors.black,
                          ),
                          sizedBoxHT8,
                        ],
                      ))
                  : from == "cancel"
                      ? Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: "Product Name",
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey9B9B,
                              ),
                              sizedBoxHT8,
                              if (customerData.fiveGallonBottleDetails !=
                                      null &&
                                  customerData.fiveGallonBottleDetails![
                                          'TOTAL_COUNT'] !=
                                      null)
                                Padding(
                                  padding: EdgeInsets.only(bottom: 4),
                                  child: Text_Widget(
                                    text:
                                        "Five Gallon Bottle (${customerData.fiveGallonBottleDetails!['TOTAL_COUNT']})",
                                    fontSize: font13,
                                    fontweight: wt500,
                                    color: Colors.black,
                                  ),
                                ),
                              if (customerData.products.isNotEmpty)
                                ...customerData.products.values.map((product) {
                                  return Padding(
                                    padding: EdgeInsets.only(bottom: 4),
                                    child: Text_Widget(
                                      text:
                                          "${product['PRODUCT_NAME'] ?? ''} (${product['QUANTITY'] ?? 0})",
                                      fontSize: font13,
                                      fontweight: wt500,
                                      color: Colors.black,
                                    ),
                                  );
                                }).toList(),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "Remark",
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey9B9B,
                              ),
                              sizedBoxHT4,
                              Text_Widget(
                                text: (customerData.cancelRemark != null &&
                                        customerData.cancelRemark != '-' &&
                                        customerData.cancelRemark!.trim().isNotEmpty)
                                    ? customerData.cancelRemark!
                                    : (customerData.remarks != null &&
                                            customerData.remarks != '-' &&
                                            customerData.remarks!.trim().isNotEmpty)
                                        ? customerData.remarks!
                                        : '-',
                                fontSize: font13,
                                fontweight: wt500,
                                color: Colors.black,
                              ),
                              sizedBoxHT8,
                            ],
                          ))
                      : Container(
                          width: double.infinity,
                          margin: const EdgeInsets.symmetric(
                              horizontal: 16, vertical: 8),
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.grey.withOpacity(0.2),
                                spreadRadius: 1,
                                blurRadius: 3,
                                offset: const Offset(0, 1),
                              ),
                            ],
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: customerData.callType,
                                fontSize: font16,
                                fontweight: wt600,
                                color: blue3F9D,
                              ),
                              customerData.callType != "Other"
                                  ? sizedBoxHT10
                                  : const SizedBox(),
                              customerData.callType != "Other"
                                  ? Text_Widget(
                                      text: (customerData.callType ==
                                                  "Replacement" ||
                                              customerData.callType ==
                                                  "Quality")
                                          ? "Product Name"
                                          : "Main Issue",
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: grey9B9B,
                                    )
                                  : const SizedBox(),
                              customerData.callType != "Other"
                                  ? Text_Widget(
                                      text: (customerData.callType ==
                                                  "Replacement" ||
                                              customerData.callType ==
                                                  "Quality")
                                          ? customerData.bottleType!
                                          : customerData.mainIssue! ?? "",
                                      fontSize: font13,
                                      fontweight: wt500,
                                      color: Colors.black,
                                    )
                                  : const SizedBox(),
                              sizedBoxHT8,
                              customerData.callType != "Other" &&
                                      customerData.callType != "Replacement" &&
                                      customerData.callType != "Quality" &&
                                      customerData.callType != "Support Agent"
                                  ? Text_Widget(
                                      text: "Sub Issue",
                                      fontSize: font14,
                                      fontweight: wt500,
                                      color: grey9B9B,
                                    )
                                  : const SizedBox(),
                              customerData.callType != "Other" &&
                                      customerData.callType != "Replacement" &&
                                      customerData.callType != "Quality" &&
                                      customerData.callType != "Support Agent"
                                  ? Text_Widget(
                                      text: customerData.subIssue! ?? "",
                                      fontSize: font13,
                                      fontweight: wt500,
                                      color: Colors.black,
                                    )
                                  : const SizedBox(),
                              customerData.callType != "Other" &&
                                      customerData.callType != "Replacement" &&
                                      customerData.callType != "Quality" &&
                                      customerData.callType != "Support Agent"
                                  ? sizedBoxHT8
                                  : const SizedBox(),
                              Text_Widget(
                                text: "Complaint",
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                text: customerData.callType ?? 'N/A',
                                fontSize: font13,
                                fontweight: wt500,
                                color: Colors.black,
                              ),
                              sizedBoxHT8,
                              Text_Widget(
                                text: "Complaint Details",
                                fontSize: font14,
                                fontweight: wt500,
                                color: grey9B9B,
                              ),
                              Text_Widget(
                                text: (customerData.complaintDetails ?? '')
                                        .isEmpty
                                    ? 'Nil'
                                    : customerData.complaintDetails!,
                                fontSize: font13,
                                fontweight: wt500,
                                color: Colors.black,
                              ),
                              sizedBoxHT12,
                              Align(
                                alignment: Alignment.bottomLeft,
                                child: Text_Widget(
                                  text:
                                      DateFormat('dd MMM yyyy, hh:mm a').format(
                                    customerData.addedDate is DateTime
                                        ? customerData.addedDate as DateTime
                                        : (DateTime.tryParse(customerData
                                                    .addedDate
                                                    ?.toString() ??
                                                '') ??
                                            DateTime.now()),
                                  ),
                                  fontSize: font12,
                                  color: grey9B9B,
                                ),
                              ),
                            ],
                          ),
                        ),
              from == "lost"
                  ? Consumer<SalesManagerHomeScreenProvider>(
                      builder: (context, value, _) {
                      return Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 15.0, vertical: 10),
                        child: PrimaryButton_Widget(
                          height: 34,
                          width: width,
                          onPressed: () {
                            TextEditingController remarkController =
                                TextEditingController();
                            showDialog(
                              context: context,
                              builder: (BuildContext dialogContext) {
                                return AlertDialog(
                                  backgroundColor: Colors.white,
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  title: Text_Widget(
                                    text: 'Complete ${customerData.callType}',
                                    fontSize: font16,
                                    fontweight: wt600,
                                    color: Colors.black,
                                  ),
                                  content: TextField(
                                    controller: remarkController,
                                    decoration: const InputDecoration(
                                      hintText: 'Enter your remark here...',
                                      border: OutlineInputBorder(),
                                      contentPadding: EdgeInsets.symmetric(
                                        vertical: 8,
                                        horizontal: 10,
                                      ),
                                    ),
                                    maxLines: 2,
                                    style: const TextStyle(fontSize: 13),
                                  ),
                                  actions: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                          child: SecondaryButton_Widget(
                                            height: 34,
                                            text: 'Cancel',
                                            onPressed: () {
                                              Navigator.of(dialogContext).pop();
                                            },
                                          ),
                                        ),
                                        sizedBoxWT10,
                                        Expanded(
                                          child: PrimaryButton_Widget(
                                            height: 34,
                                            text: 'Confirm',
                                            onPressed: () async {
                                              if (remarkController.text
                                                  .trim()
                                                  .isEmpty) {
                                                ScaffoldMessenger.of(context)
                                                    .showSnackBar(
                                                  const SnackBar(
                                                    content: Text(
                                                        'Please enter a remark before confirming.'),
                                                    backgroundColor:
                                                        Colors.redAccent,
                                                    duration:
                                                        Duration(seconds: 2),
                                                  ),
                                                );
                                                return;
                                              }
                                              Navigator.of(dialogContext).pop();
                                              value
                                                  .updateLostAdjustmentForArray(
                                                customerData.id,
                                                remarkController.text.trim(),
                                              );

                                              Navigator.pop(
                                                  context, customerData);
                                            },
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          text: "Assign",
                          fontSize: 13,
                        ),
                      );
                    })
                  : from == "cancel"
                      ? Consumer<SalesManagerHomeScreenProvider>(
                          builder: (context, value, _) {
                          return Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 15.0, vertical: 10),
                            child: PrimaryButton_Widget(
                              height: 34,
                              width: width,
                              onPressed: () {
                                TextEditingController remarkController =
                                    TextEditingController();
                                showDialog(
                                  context: context,
                                  builder: (BuildContext dialogContext) {
                                    return AlertDialog(
                                      backgroundColor: Colors.white,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      title: Text_Widget(
                                        text:
                                            'Complete ${customerData.callType}',
                                        fontSize: font16,
                                        fontweight: wt600,
                                        color: Colors.black,
                                      ),
                                      content: TextField(
                                        controller: remarkController,
                                        decoration: const InputDecoration(
                                          hintText: 'Enter your remark here...',
                                          border: OutlineInputBorder(),
                                          contentPadding: EdgeInsets.symmetric(
                                            vertical: 8,
                                            horizontal: 10,
                                          ),
                                        ),
                                        maxLines: 2,
                                        style: const TextStyle(fontSize: 13),
                                      ),
                                      actions: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(
                                              child: SecondaryButton_Widget(
                                                height: 34,
                                                text: 'Cancel',
                                                onPressed: () {
                                                  Navigator.of(dialogContext)
                                                      .pop();
                                                },
                                              ),
                                            ),
                                            sizedBoxWT10,
                                            Expanded(
                                              child: PrimaryButton_Widget(
                                                height: 34,
                                                text: 'Confirm',
                                                onPressed: () async {
                                                  if (remarkController.text
                                                      .trim()
                                                      .isEmpty) {
                                                    ScaffoldMessenger.of(
                                                            context)
                                                        .showSnackBar(
                                                      const SnackBar(
                                                        content: Text(
                                                            'Please enter a remark before confirming.'),
                                                        backgroundColor:
                                                            Colors.redAccent,
                                                        duration: Duration(
                                                            seconds: 2),
                                                      ),
                                                    );
                                                    return;
                                                  }
                                                  Navigator.of(dialogContext)
                                                      .pop();
                                                  value.updateLostAdjustment(
                                                    customerData.id,
                                                    remarkController.text.trim(),
                                                  );

                                                  Navigator.pop(
                                                      context, customerData);
                                                },
                                              ),
                                            ),
                                          ],
                                        ),
                                      ],
                                    );
                                  },
                                );
                              },
                              text: "Approve Cancellation",
                              fontSize: 13,
                            ),
                          );
                        })
                      :

                      /// replacement button.
                      customerData.callTypeStatus == "COMPLETED"
                          ? const SizedBox(
                              height: 10,
                            )
                          : Column(
                              children: [
                                customerData.callType == "Service Issue" ||
                                        // customerData.callType =="Quality" ||
                                        customerData.callType ==
                                            "CancelAgreement" ||
                                        customerData.callType ==
                                            "LostAdjustment" ||
                                        customerData.callType ==
                                            "LostAgreement" ||
                                        customerData.callType ==
                                            "Equipment Issue" ||
                                        customerData.callType ==
                                            "Support Agent" ||
                                        customerData.callType == "Other"
                                    ? const SizedBox()
                                    : Consumer<SalesManagerHomeScreenProvider>(
                                        builder: (context, value, _) {
                                          return Container(
                                            width: double.infinity,
                                            margin: const EdgeInsets.symmetric(
                                                horizontal: 16, vertical: 8),
                                            padding: const EdgeInsets.all(12),
                                            decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                              boxShadow: [
                                                BoxShadow(
                                                  color: Colors.grey
                                                      .withOpacity(0.2),
                                                  spreadRadius: 1,
                                                  blurRadius: 3,
                                                  offset: const Offset(0, 1),
                                                ),
                                              ],
                                            ),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: "Bottle Count",
                                                  fontSize: font14,
                                                  fontweight: wt600,
                                                  color: Colors.black,
                                                ),
                                                Row(
                                                  children: [
                                                    IconButton(
                                                      icon: const Icon(
                                                          Icons
                                                              .remove_circle_outline,
                                                          color: blue3F9D),
                                                      onPressed: () {
                                                        value
                                                            .decrementBottleCount();
                                                      },
                                                    ),
                                                    Text_Widget(
                                                      text: value.bottleCount
                                                          .toString(),
                                                      fontSize: font16,
                                                      fontweight: wt600,
                                                      color: Colors.black,
                                                    ),
                                                    IconButton(
                                                      icon: const Icon(
                                                          Icons
                                                              .add_circle_outline,
                                                          color: blue3F9D),
                                                      onPressed: () {
                                                        value
                                                            .incrementBottleCount();
                                                      },
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                customerData.callType == "Service Issue" ||
                                        // customerData.callType =="Quality" ||
                                        customerData.callType ==
                                            "Equipment Issue" ||
                                        customerData.callType ==
                                            "Support Agent" ||
                                        customerData.callType == "Other"
                                    ? Consumer<SalesManagerHomeScreenProvider>(
                                        builder: (context5, value, _) {
                                        return Padding(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 15.0, vertical: 10),
                                          child: SecondaryButton_Widget(
                                            height: 34,
                                            width: width,
                                            onPressed: () {
                                              TextEditingController
                                                  remarkController =
                                                  TextEditingController();
                                              showDialog(
                                                context: context,
                                                builder: (BuildContext
                                                    dialogContext) {
                                                  return AlertDialog(
                                                    backgroundColor:
                                                        Colors.white,
                                                    shape:
                                                        RoundedRectangleBorder(
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              12),
                                                    ),
                                                    title: Text_Widget(
                                                      text:
                                                          'Complete ${customerData.callType}',
                                                      fontSize: font16,
                                                      fontweight: wt600,
                                                      color: Colors.black,
                                                    ),
                                                    content: TextField(
                                                      controller:
                                                          remarkController,
                                                      decoration:
                                                          const InputDecoration(
                                                        hintText:
                                                            'Enter your remark here...',
                                                        border:
                                                            OutlineInputBorder(),
                                                        contentPadding:
                                                            EdgeInsets
                                                                .symmetric(
                                                          vertical: 8,
                                                          horizontal: 10,
                                                        ),
                                                      ),
                                                      maxLines: 2,
                                                      style: const TextStyle(
                                                          fontSize: 13),
                                                    ),
                                                    actions: [
                                                      Row(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .spaceBetween,
                                                        children: [
                                                          Expanded(
                                                            child:
                                                                SecondaryButton_Widget(
                                                              height: 34,
                                                              text: 'Cancel',
                                                              onPressed: () {
                                                                print(
                                                                    customerData
                                                                        .id);
                                                                print(
                                                                    "dbfhdsbfhdfh");
                                                                Navigator.of(
                                                                        dialogContext)
                                                                    .pop();
                                                              },
                                                            ),
                                                          ),
                                                          sizedBoxWT10,
                                                          Expanded(
                                                            child:
                                                                PrimaryButton_Widget(
                                                              height: 34,
                                                              text: 'Confirm',
                                                              onPressed:
                                                                  () async {
                                                                if (remarkController
                                                                    .text
                                                                    .trim()
                                                                    .isEmpty) {
                                                                  ScaffoldMessenger.of(
                                                                          context)
                                                                      .showSnackBar(
                                                                    const SnackBar(
                                                                      content: Text(
                                                                          'Please enter a remark before confirming.'),
                                                                      backgroundColor:
                                                                          Colors
                                                                              .redAccent,
                                                                      duration: Duration(
                                                                          seconds:
                                                                              2),
                                                                    ),
                                                                  );
                                                                  return;
                                                                }
                                                                Navigator.of(
                                                                        dialogContext)
                                                                    .pop();
                                                                await value.addCompletedRemark(
                                                                    customerData
                                                                        .id,
                                                                    remarkController
                                                                        .text,
                                                                    context);
                                                                Navigator.pop(
                                                                    context,
                                                                    customerData);
                                                              },
                                                            ),
                                                          ),
                                                        ],
                                                      ),
                                                    ],
                                                  );
                                                },
                                              );
                                            },
                                            text: 'Complete',
                                            fontSize: 13,
                                          ),
                                        );
                                      })
                                    : Consumer<SalesManagerHomeScreenProvider>(
                                        builder: (context222, value, _) {
                                          final String callTypeLower = customerData.callType.trim().toLowerCase();
                                          final String mainIssueLower = (customerData.mainIssue ?? '').trim().toLowerCase();
                                          final String subIssueLower = (customerData.subIssue ?? '').trim().toLowerCase();
                                          final bool isQuality = callTypeLower == 'quality' ||
                                              mainIssueLower == 'quality' ||
                                              subIssueLower == 'water quality' ||
                                              subIssueLower == 'bottle quality';

                                          final bool isQualityOrReplacement = customerData.callType == 'Replacement' || isQuality;

                                          final bool isCustomerCareOrCustomer =
                                              (customerData.addedBy?.any((e) =>
                                                      e.toLowerCase() ==
                                                          'customer care' ||
                                                      e.toLowerCase() ==
                                                          'customer') ??
                                                  false) ||
                                              customerData.addedAdminType.toLowerCase() == 'customer care' ||
                                              customerData.addedByName.toLowerCase().contains('customer care') ||
                                              customerData.addedByName.toLowerCase().contains('customercare') ||
                                              (customerData.forwardedByName?.toLowerCase().contains('customercare') ?? false);

                                          final bool showAssign =
                                              isQualityOrReplacement &&
                                                  isCustomerCareOrCustomer;
                                          return Container(
                                            margin: const EdgeInsets.all(16),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: SecondaryButton_Widget(
                                                    height: 34,
                                                    onPressed: () {
                                                      TextEditingController
                                                          remarkController =
                                                          TextEditingController();
                                                      showDialog(
                                                        context: context,
                                                        builder: (BuildContext
                                                            dialogContext) {
                                                          return AlertDialog(
                                                            backgroundColor:
                                                                Colors.white,
                                                            shape:
                                                                RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          12),
                                                            ),
                                                            title: Text_Widget(
                                                              text:
                                                                  'Reject Replacement',
                                                              fontSize: font16,
                                                              fontweight: wt600,
                                                              color:
                                                                  Colors.black,
                                                            ),
                                                            content: TextField(
                                                              controller:
                                                                  remarkController,
                                                              decoration:
                                                                  const InputDecoration(
                                                                hintText:
                                                                    'Enter your remark here...',
                                                                border:
                                                                    OutlineInputBorder(),
                                                                contentPadding:
                                                                    EdgeInsets
                                                                        .symmetric(
                                                                  vertical: 8,
                                                                  horizontal:
                                                                      10,
                                                                ),
                                                              ),
                                                              maxLines: 2,
                                                              style:
                                                                  const TextStyle(
                                                                      fontSize:
                                                                          13),
                                                            ),
                                                            actions: [
                                                              Row(
                                                                mainAxisAlignment:
                                                                    MainAxisAlignment
                                                                        .spaceBetween,
                                                                children: [
                                                                  Expanded(
                                                                    child:
                                                                        SecondaryButton_Widget(
                                                                      height:
                                                                          34,
                                                                      text:
                                                                          'Cancel',
                                                                      onPressed:
                                                                          () {
                                                                        Navigator.of(dialogContext)
                                                                            .pop();
                                                                      },
                                                                    ),
                                                                  ),
                                                                  sizedBoxWT10,
                                                                  Expanded(
                                                                    child:
                                                                        PrimaryButton_Widget(
                                                                      height:
                                                                          34,
                                                                      text:
                                                                          'Confirm',
                                                                      onPressed:
                                                                          () async {
                                                                        if (remarkController
                                                                            .text
                                                                            .trim()
                                                                            .isEmpty) {
                                                                          ScaffoldMessenger.of(context)
                                                                              .showSnackBar(
                                                                            const SnackBar(
                                                                              content: Text('Please enter a remark before confirming.'),
                                                                              backgroundColor: Colors.redAccent,
                                                                              duration: Duration(seconds: 2),
                                                                            ),
                                                                          );
                                                                          return;
                                                                        }
                                                                        Navigator.of(dialogContext)
                                                                            .pop();
                                                                        await value.addRejectRemark(
                                                                            customerData.id,
                                                                            remarkController.text,
                                                                            context);
                                                                        Navigator.pop(
                                                                            context,
                                                                            customerData);
                                                                      },
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ],
                                                          );
                                                        },
                                                      );
                                                    },
                                                    text: 'Reject',
                                                    fontSize: 13,
                                                  ),
                                                ),
                                                sizedBoxWT10,
                                                Expanded(
                                                  child: PrimaryButton_Widget(
                                                    height: 34,
                                                    text: showAssign
                                                        ? 'Assign'
                                                        : 'Approve',
                                                    fontSize: 13,
                                                    onPressed: () async {
                                                      if (showAssign) {
                                                        await value.fetchRoutes(
                                                            customerData
                                                                    .regionId ??
                                                                '');
                                                        // await value.fetchExecutive(
                                                        //     customerData
                                                        //             .regionId ??
                                                        //         '');

                                                        final result =
                                                            await Navigator
                                                                .push(
                                                          context,
                                                          MaterialPageRoute(
                                                            builder: (context) =>
                                                                RouteSelectionScreen(
                                                              taskId:
                                                                  customerData
                                                                      .id,
                                                              callType: isQuality
                                                                  ? 'Quality'
                                                                  : customerData
                                                                      .callType,
                                                              shiftedRegionId:
                                                                  customerData
                                                                          .regionId ??
                                                                      '',
                                                              addedById:
                                                                  customerData
                                                                          .forwardedById ??
                                                                      '',
                                                              addedByName:
                                                                  customerData
                                                                          .addedByName ??
                                                                      '',
                                                            ),
                                                          ),
                                                        );

                                                        if (result == true) {
                                                          showDialog(
                                                            context: context,
                                                            builder: (BuildContext
                                                                dialogContext) {
                                                              return AlertDialog(
                                                                backgroundColor:
                                                                    Colors
                                                                        .white,
                                                                shape:
                                                                    RoundedRectangleBorder(
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              12),
                                                                ),
                                                                title:
                                                                    Text_Widget(
                                                                  text:
                                                                      'Confirm Approval',
                                                                  fontSize:
                                                                      font16,
                                                                  fontweight:
                                                                      wt600,
                                                                  color: Colors
                                                                      .black,
                                                                ),
                                                                content:
                                                                    Text_Widget(
                                                                  text: customerData
                                                                              .bottleType ==
                                                                          'Replacement'
                                                                      ? 'Are you sure you want to approve this replacement with ${value.bottleCount} bottles?'
                                                                      : 'Are you sure you want to approve this Quality Issue with ${value.bottleCount} bottles?',
                                                                  fontSize:
                                                                      font14,
                                                                  color:
                                                                      grey9B9B,
                                                                ),
                                                                actions: [
                                                                  Row(
                                                                    mainAxisAlignment:
                                                                        MainAxisAlignment
                                                                            .spaceBetween,
                                                                    children: [
                                                                      Expanded(
                                                                        child:
                                                                            SecondaryButton_Widget(
                                                                          height:
                                                                              34,
                                                                          onPressed: () =>
                                                                              Navigator.of(dialogContext).pop(),
                                                                          text:
                                                                              'Cancel',
                                                                          fontSize:
                                                                              13,
                                                                        ),
                                                                      ),
                                                                      sizedBoxWT10,
                                                                      Expanded(
                                                                        child:
                                                                            PrimaryButton_Widget(
                                                                          height:
                                                                              34,
                                                                          text:
                                                                              'Confirm',
                                                                          fontSize:
                                                                              13,
                                                                          onPressed:
                                                                              () {
                                                                            Navigator.of(dialogContext).pop();
                                                                            value.updateBottleCount(
                                                                              customerData.id,
                                                                              value.bottleCount,
                                                                            );
                                                                            Navigator.pop(context,
                                                                                customerData);
                                                                          },
                                                                        ),
                                                                      ),
                                                                    ],
                                                                  ),
                                                                ],
                                                              );
                                                            },
                                                          );
                                                        }
                                                      } else {
                                                        // Original Approve flow for other types
                                                        showDialog(
                                                          context: context,
                                                          builder: (BuildContext
                                                              dialogContext) {
                                                            return AlertDialog(
                                                              backgroundColor:
                                                                  Colors.white,
                                                              shape:
                                                                  RoundedRectangleBorder(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            12),
                                                              ),
                                                              title:
                                                                  Text_Widget(
                                                                text:
                                                                    'Confirm Approval',
                                                                fontSize:
                                                                    font16,
                                                                fontweight:
                                                                    wt600,
                                                                color: Colors
                                                                    .black,
                                                              ),
                                                              content:
                                                                  Text_Widget(
                                                                text: customerData
                                                                            .bottleType ==
                                                                        'Replacement'
                                                                    ? 'Are you sure you want to approve this replacement with ${value.bottleCount} bottles?'
                                                                    : 'Are you sure you want to approve this Quality Issue with ${value.bottleCount} bottles?',
                                                                fontSize:
                                                                    font14,
                                                                color: grey9B9B,
                                                              ),
                                                              actions: [
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Expanded(
                                                                      child:
                                                                          SecondaryButton_Widget(
                                                                        height:
                                                                            34,
                                                                        onPressed:
                                                                            () {
                                                                          Navigator.of(dialogContext)
                                                                              .pop();
                                                                        },
                                                                        text:
                                                                            'Cancel',
                                                                        fontSize:
                                                                            13,
                                                                      ),
                                                                    ),
                                                                    sizedBoxWT10,
                                                                    Expanded(
                                                                      child:
                                                                          PrimaryButton_Widget(
                                                                        height:
                                                                            34,
                                                                        text:
                                                                            'Confirm',
                                                                        fontSize:
                                                                            13,
                                                                        onPressed:
                                                                            () {
                                                                          print(
                                                                              '=== CONFIRM APPROVAL CLICKED ===');
                                                                          print(
                                                                              'customerData.id: "${customerData.id}"');
                                                                          print(
                                                                              'customerData.bottleType: "${customerData.bottleType}"');
                                                                          print(
                                                                              'customerData.callType: "${customerData.callType}"');
                                                                          print(
                                                                              'value.bottleCount: "${value.bottleCount}"');
                                                                          Navigator.of(dialogContext)
                                                                              .pop();
                                                                          print(
                                                                              '✅ Calling updateBottleCount...');
                                                                          print(
                                                                              '   taskId: "${customerData.id}"');
                                                                          print(
                                                                              '   bottleCount: "${value.bottleCount}"');
                                                                          value
                                                                              .updateBottleCount(
                                                                            customerData.id,
                                                                            value.bottleCount,
                                                                          );
                                                                          print(
                                                                              '✅ updateBottleCount called, navigating back...');
                                                                          Navigator.pop(
                                                                              context,
                                                                              customerData);
                                                                        },
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ],
                                                            );
                                                          },
                                                        );
                                                      }
                                                    },
                                                  ),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                              ],
                            ),
            ],
          ),
        ),
      ),
    );
  }
}

class CustomerDetailsScreen extends StatelessWidget {
  final CustomerCareTaskClass customerData;
  final String? from;
  CustomerDetailsScreen(
      {super.key, required this.customerData, this.from});
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    var container = WillPopScope(
      onWillPop: () async {
        Navigator.pop(context, customerData);
        return false;
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        padding: const EdgeInsets.only(left: 15, top: 9, bottom: 9),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: whiteFFFF,
        ),
        child: Row(
          children: [
            const CircleAvatar(
              backgroundColor: yellowFBE6,
              child: ImageIcon(AssetImage('assets/icons/markVacation_Img.png'),
                  color: yellowD300, size: 20),
            ),
            sizedBoxWT10,
            Text_Widget(
              text: "Mark Vacation",
              fontSize: font14,
            ),
            const Spacer(),
            IconButton(
              onPressed: () {
                showMarkVacationDialog(context);
              }
              //  => showMarkVacationDialog(context)
              ,
              icon: const Icon(
                Icons.navigate_next_outlined,
              ),
            ),
          ],
        ),
      ),
    );
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          back(context);
        },
        height: height / 12.7,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              Consumer<MainProvider>(builder: (context565, value, _) {
                return AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Column(
                            children: [
                              sizedBoxHT10,
                              const CircleAvatar(
                                radius: 22,
                                backgroundColor: whiteFFFF,
                                backgroundImage:
                                AssetImage('assets/icons/person2_Icon.png'),
                              ),
                            ],
                          ),
                          sizedBoxWT10,
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text_Widget(
                                text: customerData.customerName,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                              Text_Widget(
                                text: customerData.customerPhone,
                                fontSize: font14,
                              ),
                              Container(
                                padding: const EdgeInsets.all(8),
                                decoration: BoxDecoration(
                                  color: blueF3FF,
                                  borderRadius: BorderRadius.circular(20),
                                ),
                                child: const Row(
                                  children: [
                                    Icon(
                                      Icons.person_2_outlined,
                                      color: blue3F9D,
                                      size: 12,
                                    ),
                                    // Padding(
                                    //   padding: const EdgeInsets.only(left: 2),
                                    //   child: Text_Widget(
                                    //     text: customerData.classification,
                                    //     fontSize: font10,
                                    //     color: blue3F9D,
                                    //   ),
                                    // )
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),

                      Row(
                        children: [
                          FittedBox(
                            child: Container(
                              margin: const EdgeInsets.only(top: 16),
                              padding: const EdgeInsets.symmetric(
                                  vertical: 11, horizontal: 20),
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
                                    text: customerData!.customerStatus,
                                    fontSize: font16,
                                    fontweight: wt700,
                                    color: greenCB00,
                                  )
                                ],
                              ),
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
                                  Consumer<SalesManagerHomeScreenProvider>(
                                      builder: (context3, sxP, child) {
                                        return Text_Widget(
                                          text: sxP.customerAverageConsumption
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
                                  text: "Customer Price",
                                  color: grey9B9B,
                                  fontSize: font12),
                              sizedBoxHT5,
                              Text_Widget(
                                  text:
                                  "${customerData.customerPrice.toStringAsFixed(2)} AED",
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
                                    // launchMaps(customerData.latitude,
                                    //     customerData.longitude);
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
                                        number: customerData.customerPhone,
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
                                        "tel://${customerData.customerPhone}"));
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
                      Text_Widget(
                          text: "DSR Bottles",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,
                      Text_Widget(
                          text: customerData.dsrBottles.toString(),
                          fontSize: font14),
                      sizedBoxHT10,
                      Text_Widget(
                          text: "Building Name",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,

                      Text_Widget(
                          text: customerData.buildingName, fontSize: font14),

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
                                    text: customerData.region,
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
                                    text: customerData.routeNumber,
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
                                    text: customerData.floor, fontSize: font14),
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
                                    text: customerData.roomNumber,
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
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Service Day",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       // Text_Widget(
                                //       //     text:
                                //       //     customerData.serviceDay,
                                //       //     fontSize: font14),
                                //     ],
                                //   ),
                                // ),

                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    // mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Customer ID",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.customerId,
                                          fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            Row(
                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Whatsapp",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.customerWhatsapp
                                              .toString(),
                                          fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  width: width / 4.5,
                                ),
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Next Service Date",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.lastServiceDate != null
                                //               ? DateFormat('dd MMM yyyy').format(customerData.lastServiceDate!.add(const Duration(days: 7)))
                                //               : '', fontSize: font14),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Email ID",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: (customerData.emailId ?? '').isEmpty
                                    ? 'Nil'
                                    : customerData.emailId!,
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Building Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.buildingLocation ?? '',
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.location, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Street Name",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.streetName.isNotEmpty
                                    ? customerData.streetName
                                    : "Nil",
                                fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Main Road",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.mainRoad.isNotEmpty
                                    ? customerData.mainRoad
                                    : 'Nil',
                                fontSize: font14),
                            const Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Salesman",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.addedByType?.toLowerCase()=='salesman'?customerData.addedByName:"NIL",
                                //           fontSize: font14),
                                //     ],
                                //   ),
                                // ),
                                // SizedBox(
                                //   child: Column(
                                //     crossAxisAlignment: CrossAxisAlignment.start,
                                //     children: [
                                //       sizedBoxHT10,
                                //       Text_Widget(
                                //           text: "Sales Executive",
                                //           color: grey9B9B,
                                //           fontSize: font12),
                                //       sizedBoxHT5,
                                //       Text_Widget(
                                //           text: customerData.addedByType?.toLowerCase()=='sales executive'?customerData.addedByName:"NIL",
                                //           fontSize: font14),
                                //     ],
                                //   ),
                                // )
                              ],
                            ),
                            // sizedBoxHT10,
                            // Text_Widget(
                            //     text: "Previous Supplier",
                            //     color: grey9B9B,
                            //     fontSize: font12),
                            // sizedBoxHT5,
                            // Text_Widget(
                            //     text: customerData.previousSupplier.isEmpty?'Nil':customerData.previousSupplier,
                            //     fontSize: font14),
                            // sizedBoxHT10,
                            Text_Widget(
                                text: "Remarks",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: (customerData.remarks ?? '').isEmpty
                                    ? 'Nil'
                                    : customerData.remarks!,
                                fontSize: font14),
                          ],
                        ),

                      InkWell(
                        onTap: () {
                          value.toggle(); // Toggle function from provider
                        },
                        child: Container(
                            margin: const EdgeInsets.symmetric(vertical: 8),
                            padding: const EdgeInsets.all(5),
                            width: width / 1.2,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: greyF4F5,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text_Widget(
                                  text: value.isExpanded
                                      ? 'View Less'
                                      : 'View More',
                                  fontSize: font16,
                                  color: blue3F9D,
                                ),
                              ],
                            )),
                      ),
                    ],
                  ),
                );
              }),
            ],
          ),
        ),
      ),
    );
  }
}
