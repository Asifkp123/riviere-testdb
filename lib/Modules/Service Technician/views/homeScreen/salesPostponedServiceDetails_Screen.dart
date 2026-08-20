import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/spareParts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../Widgets/serviceTech_Alertwidget_Screen.dart';
import '../../controllers/serviceTech_Provider.dart';

class SalesPostponedServiceDetailsScreen extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  final ServiceRequestSalesMan request;

  SalesPostponedServiceDetailsScreen(
      {super.key,
      required this.userName,
      required this.userId,
      required this.userRouteNumber,
      required this.userRegion,
      required this.userPhone,
      required this.userDesignation,
      required this.userRegionId,
      required this.userPhoto,
      required this.request});

  @override
  Widget build(BuildContext context) {
    final double totalAmountsss = request.charges.fold<double>(
      0,
      (sum, item) => sum + ((item['SERVICE_AMOUNT'] as num?) ?? 0).toDouble(),
    );
    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      appBar: Appbar_Widget(
        title: "Service  Details",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Consumer<ServiceTechProvider>(
                  builder: (context, provider, child) {
                return InkWell(
                  onTap: () {
                    provider.toggle(0);
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 300),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 16, vertical: 16),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        color: whiteFFFF),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Image.asset(
                              "assets/images/user 2.png",
                              scale: 1.9,
                            ),
                            const SizedBox(
                              width: 5,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: request.customerName,
                                  fontSize: 14,
                                  fontweight: FontWeight.w500,
                                  color: black1111,
                                ),
                                Text_Widget(
                                  text: request.customerPhone,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 10, vertical: 6),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(20),
                                      color: blueDBF3),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Image.asset(
                                        "assets/images/user.png",
                                        scale: 5,
                                        color: blue2C3F,
                                      ),
                                      const SizedBox(
                                        width: 3,
                                      ),
                                      const Text_Widget(
                                        text: "Residence Customer",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: blue2C3F,
                                      )
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              width: width / 2.5,
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteF4F4),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer Status",
                                    fontSize: 10,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text: "Active",
                                    fontSize: 16,
                                    fontweight: FontWeight.w700,
                                    color: green35CB,
                                  ),
                                  Text_Widget(
                                    text: "",
                                    fontSize: 10,
                                    fontweight: FontWeight.w700,
                                    color: green35CB,
                                  ),
                                ],
                              ),
                            ),
                            Container(
                              width: width / 2.5,
                              padding: const EdgeInsets.symmetric(vertical: 11),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: whiteF4F4),
                              child: const Column(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text_Widget(
                                    text: "Weekly Average \n Consumption",
                                    fontSize: 10,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text: "2",
                                    fontSize: 16,
                                    fontweight: FontWeight.w700,
                                    color: blue008E,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        if (provider.isExpanded(0))
                          Column(
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  InkWell(
                                    onTap: () {},
                                    child: Image.asset(
                                      "assets/mapButton.png",
                                      scale: 2.6,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      whatsappLaunch(
                                          number: request.whatsappnum,
                                          message: '');
                                    },
                                    child: Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.7,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      launchUrl(Uri.parse(
                                          "tel://${request.customerPhone}"));
                                    },
                                    child: Image.asset(
                                      'assets/callButton.png',
                                      scale: 2.6,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                            ],
                          ),
                        const Text_Widget(
                          text: "Building Name",
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: grey9B9B,
                        ),
                        const SizedBox(
                          height: 3,
                        ),
                        Text_Widget(
                          text: request.buildingname,
                          fontSize: 14,
                          fontweight: FontWeight.w400,
                          color: black1111,
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text_Widget(
                                  text: "Region",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: userRegion,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Route",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: userRouteNumber,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Floor Number",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: request.floorno,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ],
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: "Room Number",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: request.roomNo,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ],
                            ),
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: width / 2.5,
                                  child: const Text_Widget(
                                    text: "Bottle Prize",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                const Text_Widget(
                                  text: "6.5 AED",
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                              ],
                            ),
                            if (provider.isExpanded(0))
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Customer ID",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Text_Widget(
                                    text: request.customerId,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            const SizedBox()
                          ],
                        ),
                        const SizedBox(
                          height: 16,
                        ),
                        if (provider.isExpanded(0))
                          Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      SizedBox(
                                        width: width / 2.5,
                                        child: const Text_Widget(
                                          text: "Service Day",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                      ),
                                      const SizedBox(
                                        height: 3,
                                      ),
                                      const Text_Widget(
                                        text: "Wednessday",
                                        fontSize: 14,
                                        fontweight: FontWeight.w400,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                  if (provider.isExpanded(0))
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Customer ID",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        SizedBox(
                                          height: 3,
                                        ),
                                        Text_Widget(
                                          text: request.customerId,
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                  const SizedBox()
                                ],
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const Text_Widget(
                                text: "WhatsApp Number",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text_Widget(
                                text: request.whatsappnum,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const Text_Widget(
                                text: "Email ID",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text_Widget(
                                text: request.email,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const Text_Widget(
                                text: "Location",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text_Widget(
                                text: request.location,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const Text_Widget(
                                text: "Street Name",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text_Widget(
                                text: request.street,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const Text_Widget(
                                text: "Main Road",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              Text_Widget(
                                text: request.mainroad,
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: "salesman",
                                        fontSize: 12,
                                        fontweight: FontWeight.w400,
                                        color: grey9B9B,
                                      ),
                                      SizedBox(
                                        height: 3,
                                      ),
                                      Text_Widget(
                                        text: request.salesmanName,
                                        fontSize: 14,
                                        fontweight: FontWeight.w400,
                                        color: black1111,
                                      ),
                                    ],
                                  ),
                                  if (provider.isExpanded(0))
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "Sales Executive",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        SizedBox(
                                          height: 3,
                                        ),
                                        Text_Widget(
                                          text: request.salesexeutiveName,
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                ],
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const Text_Widget(
                                text: "Previous Supplier",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              const Text_Widget(
                                text: "Rainbow Water LLC",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                              const Text_Widget(
                                text: "Remarks",
                                fontSize: 12,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                              const SizedBox(
                                height: 3,
                              ),
                              const Text_Widget(
                                text: "Preffered Deliver Time 8 AM - 12 PM",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              ),
                              const SizedBox(
                                height: 16,
                              ),
                            ],
                          ),
                        provider.isExpanded(0)
                            ? InkWell(
                                onTap: () {
                                  provider.toggle(0);
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 7),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: whiteF4F4,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/foldIcon.png",
                                        scale: 4,
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      const Text_Widget(
                                        text: "View Less",
                                        fontSize: 16,
                                        fontweight: FontWeight.w400,
                                        color: blue2C3F,
                                      )
                                    ],
                                  ),
                                ),
                              )
                            : InkWell(
                                onTap: () {
                                  provider.toggle(0);
                                },
                                child: Container(
                                  padding:
                                      const EdgeInsets.symmetric(vertical: 7),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(8),
                                    color: whiteF4F4,
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Image.asset(
                                        "assets/images/foldIcon.png",
                                        scale: 4,
                                      ),
                                      const SizedBox(
                                        width: 5,
                                      ),
                                      const Text_Widget(
                                        text: "View More",
                                        fontSize: 16,
                                        fontweight: FontWeight.w400,
                                        color: blue2C3F,
                                      )
                                    ],
                                  ),
                                ),
                              ),
                      ],
                    ),
                  ),
                );
              }),
              const SizedBox(
                height: 16,
              ),
              Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text_Widget(
                            text: request.serviceRequestId,
                            fontSize: font16,
                            color: blue2C3F,
                            fontweight: wt600,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 13, vertical: 6),
                            decoration: BoxDecoration(
                              color: redDE6E6,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Text_Widget(
                                    text: "Postponed",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: yellowF395),
                                sizedBoxWT3,
                                Image.asset(
                                  "assets/images/postponedTime.png",
                                  scale: 3.5,
                                )
                              ],
                            ),
                          )
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              showDialog(
                                context: context,
                                barrierDismissible: true,
                                builder: (context) {
                                  return Dialog(
                                    backgroundColor: Colors.transparent,
                                    insetPadding: const EdgeInsets.all(16),
                                    child: Stack(
                                      alignment: Alignment.center,
                                      children: [
                                        // Blurred background
                                        Positioned.fill(
                                          child: BackdropFilter(
                                            filter: ImageFilter.blur(
                                                sigmaX: 8, sigmaY: 8),
                                            child: Container(
                                                color: Colors.transparent),
                                          ),
                                        ),

                                        ClipRRect(
                                          borderRadius:
                                              BorderRadius.circular(16),
                                          child: Container(
                                            padding: const EdgeInsets.all(8),
                                            color: Colors.transparent,
                                            child: request.serviceProductImage !=
                                                        null &&
                                                    request.serviceProductImage!
                                                        .isNotEmpty
                                                ? Image.network(
                                                    request
                                                        .serviceProductImage!,
                                                    fit: BoxFit.contain,
                                                    errorBuilder: (context,
                                                            error,
                                                            stackTrace) =>
                                                        Image.asset(
                                                      'assets/images/cooler.jpg',
                                                      fit: BoxFit.contain,
                                                    ),
                                                  )
                                                : Image.asset(
                                                    'assets/images/cooler.jpg',
                                                    fit: BoxFit.contain,
                                                  ),
                                          ),
                                        ),

                                        // Close button
                                        Positioned(
                                          top: 10,
                                          right: 10,
                                          child: GestureDetector(
                                            onTap: () => Navigator.pop(context),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.black
                                                    .withOpacity(0.6),
                                                shape: BoxShape.circle,
                                              ),
                                              padding: const EdgeInsets.all(6),
                                              child: const Icon(
                                                Icons.close,
                                                color: Colors.white,
                                                size: 20,
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  );
                                },
                              );
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(19),
                              child: GestureDetector(
                                onTap: () {
                                  showDialog(
                                    context: context,
                                    barrierDismissible: true,
                                    builder: (context) {
                                      return Dialog(
                                        backgroundColor: Colors.transparent,
                                        insetPadding: const EdgeInsets.all(16),
                                        child: Stack(
                                          alignment: Alignment.center,
                                          children: [
                                            // Blurred background
                                            Positioned.fill(
                                              child: BackdropFilter(
                                                filter: ImageFilter.blur(
                                                    sigmaX: 8, sigmaY: 8),
                                                child: Container(
                                                    color: Colors.transparent),
                                              ),
                                            ),

                                            ClipRRect(
                                              borderRadius:
                                                  BorderRadius.circular(16),
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(8),
                                                color: Colors.transparent,
                                                child: request.serviceProductImage !=
                                                            null &&
                                                        request
                                                            .serviceProductImage!
                                                            .isNotEmpty
                                                    ? Image.network(
                                                        request
                                                            .serviceProductImage!,
                                                        fit: BoxFit.contain,
                                                        errorBuilder: (context,
                                                                error,
                                                                stackTrace) =>
                                                            Image.asset(
                                                          'assets/images/cooler.jpg',
                                                          fit: BoxFit.contain,
                                                        ),
                                                      )
                                                    : Image.asset(
                                                        'assets/images/cooler.jpg',
                                                        fit: BoxFit.contain,
                                                      ),
                                              ),
                                            ),

                                            // Close button
                                            Positioned(
                                              top: 10,
                                              right: 10,
                                              child: GestureDetector(
                                                onTap: () =>
                                                    Navigator.pop(context),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.black
                                                        .withOpacity(0.6),
                                                    shape: BoxShape.circle,
                                                  ),
                                                  padding:
                                                      const EdgeInsets.all(6),
                                                  child: const Icon(
                                                    Icons.close,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  );
                                },
                                child: ClipRRect(
                                  borderRadius: BorderRadius.circular(19),
                                  child: SizedBox(
                                    height: 100,
                                    width: 100,
                                    child: request.serviceProductImage !=
                                                null &&
                                            request
                                                .serviceProductImage!.isNotEmpty
                                        ? Image.network(
                                            request.serviceProductImage!,
                                            fit: BoxFit.cover,
                                            errorBuilder:
                                                (context, error, stackTrace) =>
                                                    Image.asset(
                                              'assets/images/cooler.jpg',
                                              fit: BoxFit.cover,
                                            ),
                                          )
                                        : Image.asset(
                                            'assets/images/cooler.jpg',
                                            fit: BoxFit.cover,
                                          ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: request.complaintTitle,
                                  color: blue8ED0,
                                  fontweight: FontWeight.w600,
                                  fontSize: 16,
                                ),
                                Text_Widget(
                                  text: request.customerType,
                                  color: Colors.black,
                                  fontweight: FontWeight.w500,
                                  fontSize: 10,
                                ),
                                const SizedBox(height: 4),
                                Text_Widget(
                                  text: request.complaintDetails,
                                  fontSize: 12,
                                  fontweight: wt400,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  formatDate(request.createdDate),
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 12),
                                ),
                                const SizedBox(height: 4),
                                Consumer<ServiceTechProvider>(
                                  builder: (context, serTech, _) {
                                    return Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        if (serTech.fetchedSaleDate != null)
                                          Text(
                                            'Purchased on : ${DateFormat('dd-MM-yyyy').format(serTech.fetchedSaleDate!)}',
                                            style: const TextStyle(
                                                color: Colors.grey,
                                                fontSize: 11),
                                          ),
                                        // ✅ Amount
                                        if (request.serviceAmount != null &&
                                            request.serviceAmount!.isNotEmpty)
                                          Text(
                                            'Amount : ${request.serviceAmount} AED',
                                            style: const TextStyle(
                                              color: Colors.green,
                                              fontSize: 11,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                      ],
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(42),
                          color: const Color.fromARGB(125, 244, 244, 245),
                        ),
                        padding:
                            EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: request.customerName,
                                        color: black0000,
                                        fontweight: wt400,
                                        fontSize: font10),
                                    sizedBoxHT3,
                                    Text_Widget(
                                      text: request.customerPhone,
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5A5A,
                                    ),
                                  ],
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      InkWell(
                                        onTap: () {
                                          whatsappLaunch(
                                              number: request.whatsappnum,
                                              message: '');

                                          print('whatapp Button clicked');
                                        },
                                        child: Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 3,
                                        ),
                                      ),
                                      sizedBoxWT10,
                                      InkWell(
                                        onTap: () {
                                          launchUrl(Uri.parse(
                                              "tel://${request.customerPhone}"));
                                        },
                                        child: Image.asset(
                                          'assets/callButton.png',
                                          scale: 3,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              children: [
                                SizedBox(
                                  width: width / 5,
                                  child: Text_Widget(
                                    text: 'J14602',
                                    fontweight: wt400,
                                    fontSize: font10,
                                    color: grey5A5A,
                                  ),
                                ),
                                SizedBox(
                                  width: width / 2,
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/location.png",
                                            scale: 4.5,
                                            color: grey5454,
                                          ),
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Text_Widget(
                                            text: 'Ajman',
                                            fontweight: wt400,
                                            fontSize: font10,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/routeimg.png",
                                            scale: 4.5,
                                            color: grey5454,
                                          ),
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Text_Widget(
                                            text: '109',
                                            fontweight: wt400,
                                            fontSize: font10,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Image.asset(
                                            "assets/images/userIcon.png",
                                            scale: 4.5,
                                            color: grey5454,
                                          ),
                                          const SizedBox(
                                            width: 2,
                                          ),
                                          Text_Widget(
                                            text: 'Rahman Ali',
                                            fontweight: wt400,
                                            fontSize: font10,
                                            color: grey5454,
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    sizedBoxHT10,
                  ],
                ),
              ),
              sizedBoxHT16,
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
                decoration: BoxDecoration(
                  color: whiteFFFF,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // const Padding(
                    //   padding: EdgeInsets.only(left: 5),
                    //   child: Text_Widget(
                    //     text: "Service Charge",
                    //     fontSize: 16,
                    //     fontweight: FontWeight.w600,
                    //     color: blue2C3F,
                    //   ),
                    // ),
                    const SizedBox(
                      height: 16,
                    ),
                    sizedBoxHT10,
                    Consumer<ServiceTechProvider>(
                      builder: (context, serTech, _) {
                        final serviceReqPro =
                            Provider.of<Servicerequestcontrollers>(context,
                                listen: false);
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            InkWell(
                              onTap: serTech.selectedSpareParts.isNotEmpty ||
                                      serTech.isSparePartsOpen
                                  ? null
                                  : () => serTech.toggleMarkDamage(),
                              child: Opacity(
                                opacity:
                                    serTech.selectedSpareParts.isNotEmpty ||
                                            serTech.isSparePartsOpen
                                        ? 0.4
                                        : 1.0,
                                child: Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 12, horizontal: 16),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(12),
                                    color: whiteFAFA,
                                    border:
                                        Border.all(color: black0000, width: 1),
                                  ),
                                  child: const Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "Mark Damage",
                                        fontSize: 14,
                                        fontweight: FontWeight.w500,
                                        color: black0000,
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                            if (serTech.isDamageMarked) ...[
                              const SizedBox(height: 12),
                              const Padding(
                                padding: EdgeInsets.only(left: 2, bottom: 6),
                                child: Text_Widget(
                                  text: "Damage Reason",
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black0000,
                                ),
                              ),
                              Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: whiteFAFA,
                                ),
                                child: TextFormField(
                                  controller: serTech.damageReasonController,
                                  maxLines: 3,
                                  decoration: InputDecoration(
                                    hintText: "Describe the damage...",
                                    hintStyle: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: black0000,
                                    ),
                                    contentPadding: const EdgeInsets.all(12),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide:
                                          const BorderSide(color: black0000),
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide:
                                          const BorderSide(color: black0000),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: BorderSide(
                                          color: Colors.red.shade200),
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ],
                        );
                      },
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Consumer2<ServiceTechProvider, Servicerequestcontrollers>(
                      builder: (context, serTech, serviceReqPro, _) {
                        return FutureBuilder<String>(
                          future: FirebaseFirestore.instance
                              .collection('SERVICE_REQUEST')
                              .doc(request.serviceRequestId)
                              .get()
                              .then((doc) => (doc.data()?['SPARE_STATUS'] ?? '')
                                  .toString()),
                          builder: (context, snapshot) {
                            final spareStatus = snapshot.data ?? '';
                            final isRejected =
                                spareStatus.toLowerCase() == 'rejected';

                            final showChips =
                                serTech.selectedSpareParts.isNotEmpty &&
                                    !isRejected;

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (showChips) ...[
                                  Wrap(
                                    spacing: 6,
                                    runSpacing: 6,
                                    children:
                                        serTech.selectedSpareParts.map((entry) {
                                      final part = entry.key;
                                      final qty = entry.value;
                                      return Container(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 6),
                                        decoration: BoxDecoration(
                                          color: blue2C3F,
                                          borderRadius:
                                              BorderRadius.circular(20),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Text(
                                              '${part.productName} x$qty',
                                              style: const TextStyle(
                                                fontSize: 12,
                                                fontWeight: FontWeight.w500,
                                                color: whiteFFFF,
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }).toList(),
                                  ),
                                  const SizedBox(height: 8),
                                ],

                                // Spare Parts button
                                InkWell(
                                  onTap: () async {
                                    if (serTech.isDamageMarked) return;

                                    final doc = await FirebaseFirestore.instance
                                        .collection('SERVICE_REQUEST')
                                        .doc(request.serviceRequestId)
                                        .get();
                                    final status =
                                        (doc.data()?['SPARE_STATUS'] ?? '')
                                            .toString()
                                            .toLowerCase();

                                    if (status == 'rejected') {
                                      if (context.mounted) {
                                        showToast(
                                            "Spare parts request rejected.");
                                      }
                                      return;
                                    }

                                    serTech.clearSparePartsSearch();
                                    if (serTech.sparePartsList.isEmpty) {
                                      serTech.fetchSpareParts(context);
                                    }
                                    if (context.mounted) {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const SparePartsPage(),
                                        ),
                                      );
                                    }
                                  },
                                  child: Opacity(
                                    opacity:
                                        (serTech.isDamageMarked || isRejected)
                                            ? 0.4
                                            : 1.0,
                                    child: Container(
                                      width: double.infinity,
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 12, horizontal: 16),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: whiteFAFA,
                                        border: Border.all(
                                          color: black0000,
                                          width: 1,
                                        ),
                                      ),
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Text(
                                            (serTech.selectedSpareParts.isEmpty
                                                ? "Spare Parts"
                                                : "${serTech.selectedSpareParts.length} selected"),
                                            style: const TextStyle(
                                              fontSize: 14,
                                              fontWeight: FontWeight.w500,
                                              color: black0000,
                                            ),
                                          ),
                                          Icon(
                                            Icons.arrow_forward_ios,
                                            color: isRejected
                                                ? Colors.grey
                                                : black0000,
                                            size: 16,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            );
                          },
                        );
                      },
                    ),
                    sizedBoxHT10,
                    Consumer<Servicerequestcontrollers>(
                      builder: (context, serviceReqPro, _) {
                        if (!serviceReqPro.isSparePartsRequested)
                          return const SizedBox.shrink();

                        return Consumer<ServiceTechProvider>(
                          builder: (context, serTech, _) {
                            return StreamBuilder<DocumentSnapshot>(
                              stream: FirebaseFirestore.instance
                                  .collection('SERVICE_REQUEST')
                                  .doc(request.serviceRequestId)
                                  .snapshots(), // ✅ FutureBuilder → StreamBuilder
                              builder: (context, snapshot) {
                                if (!snapshot.hasData)
                                  return const SizedBox.shrink();

                                final data = snapshot.data!.data()
                                    as Map<String, dynamic>?;
                                final sparePartsList = data?['SPARE_PARTS_LIST']
                                        as List<dynamic>? ??
                                    [];

                                final firestoreParts = sparePartsList
                                    .map((e) => Map<String, dynamic>.from(e))
                                    .where((part) =>
                                        part['SPARE_STATUS'] == 'Approved' ||
                                        part['SPARE_STATUS'] == 'Used')
                                    .toList();

                                final newlySelectedIds = serTech
                                    .selectedSpareParts
                                    .map((e) => e.key.productId.toString())
                                    .toSet();

                                final firestoreIds = firestoreParts
                                    .map((p) => p['PRODUCT_ID'].toString())
                                    .toSet();

                                final newParts = serTech.selectedSpareParts
                                    .where((e) => !firestoreIds
                                        .contains(e.key.productId.toString()))
                                    .map((e) => {
                                          'PRODUCT_NAME': e.key.productName,
                                          'PRODUCT_ID':
                                              e.key.productId.toString(),
                                          'REQUESTED_QUANTITY': e.value,
                                          'SPARE_STATUS':
                                              'Pending', // newly selected
                                        })
                                    .toList();

                                // ── Merge: Firestore parts + New parts ──
                                final allParts = [
                                  ...firestoreParts,
                                  ...newParts
                                ];

                                if (allParts.isEmpty)
                                  return const SizedBox.shrink();

                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    const Text(
                                      "Spare Parts",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.w600,
                                        color: blue2C3F,
                                      ),
                                    ),
                                    const SizedBox(height: 8),
                                    ...allParts.map((part) {
                                      final status = part['SPARE_STATUS'] ?? '';
                                      final isUsed = status == 'Used';
                                      final isApproved = status == 'Approved';
                                      final isPending = status == 'Pending';

                                      Color bgColor =
                                          Colors.grey.withOpacity(0.06);
                                      Color borderColor =
                                          Colors.grey.withOpacity(0.3);
                                      Color badgeColor = Colors.grey;
                                      String badgeText = status;

                                      if (isUsed) {
                                        bgColor = Colors.blue.withOpacity(0.06);
                                        borderColor =
                                            Colors.blue.withOpacity(0.3);
                                        badgeColor = Colors.blue;
                                        badgeText = 'Used';
                                      } else if (isApproved) {
                                        bgColor =
                                            Colors.green.withOpacity(0.06);
                                        borderColor =
                                            Colors.green.withOpacity(0.3);
                                        badgeColor = Colors.green;
                                        badgeText = 'Approved';
                                      } else if (isPending) {
                                        bgColor =
                                            Colors.orange.withOpacity(0.06);
                                        borderColor =
                                            Colors.orange.withOpacity(0.3);
                                        badgeColor = Colors.orange;
                                        badgeText = 'New';
                                      }

                                      return Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 6),
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 14, vertical: 10),
                                        decoration: BoxDecoration(
                                          color: bgColor,
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          border:
                                              Border.all(color: borderColor),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              part['PRODUCT_NAME'] ?? '',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              'x${part['REQUESTED_QUANTITY']}',
                                              style: const TextStyle(
                                                fontSize: 13,
                                                color: Colors.grey,
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 10,
                                                      vertical: 3),
                                              decoration: BoxDecoration(
                                                color:
                                                    badgeColor.withOpacity(0.1),
                                                borderRadius:
                                                    BorderRadius.circular(20),
                                              ),
                                              child: Text(
                                                badgeText,
                                                style: TextStyle(
                                                  fontSize: 11,
                                                  color: badgeColor,
                                                  fontWeight: FontWeight.w500,
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      );
                                    }),
                                    const SizedBox(height: 8),
                                  ],
                                );
                              },
                            );
                          },
                        );
                      },
                    ),
                    sizedBoxHT10,
                    Consumer<Servicerequestcontrollers>(
                      builder: (context, serReq, _) {
                        return Column(
                          children: [
                            Container(
                              height: 43,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: greyEBEB,
                              ),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: TextFormField(
                                controller: serReq.serviceAmountController,
                                keyboardType:
                                    const TextInputType.numberWithOptions(
                                        decimal: true),
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(
                                      RegExp(r'^\d+\.?\d{0,2}')),
                                ],
                                decoration: InputDecoration(
                                  hintText: 'Enter Amount',
                                  hintStyle: GoogleFonts.poppins(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w400,
                                      color: grey9B9B),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: greyEBEB,
                              ),
                              padding:
                                  const EdgeInsets.symmetric(horizontal: 12),
                              child: TextFormField(
                                controller: serReq.serviceDescriptionController,
                                maxLines: 2,
                                decoration: InputDecoration(
                                  hintText: 'Description',
                                  hintStyle: GoogleFonts.poppins(
                                      fontSize: 13,
                                      fontWeight: FontWeight.w400,
                                      color: grey9B9B),
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ],
                        );
                      },
                    ),

                    // Consumer<Servicerequestcontrollers>(
                    //     builder: (context, provider, child) {
                    //   return Container(
                    //     padding: const EdgeInsets.symmetric(
                    //         vertical: 16, horizontal: 17),
                    //     decoration: const BoxDecoration(
                    //       borderRadius: BorderRadius.only(
                    //           bottomLeft: Radius.circular(16),
                    //           bottomRight: Radius.circular(16)),
                    //       color: whiteFFFF,
                    //     ),
                    //     child: Column(
                    //       mainAxisSize: MainAxisSize.min,
                    //       children: [
                    //         ListView.builder(
                    //             shrinkWrap: true,
                    //             itemCount: request.charges.length,
                    //             physics: const NeverScrollableScrollPhysics(),
                    //             itemBuilder: (context, index) {
                    //               final item = request.charges[index];
                    //               return Row(
                    //                 mainAxisAlignment:
                    //                     MainAxisAlignment.spaceBetween,
                    //                 children: [
                    //                   Text_Widget(
                    //                     text: item['SERVICE_NAME'] ?? '',
                    //                     fontSize: 12,
                    //                     fontweight: FontWeight.w400,
                    //                     color: black1111,
                    //                   ),
                    //                   Text_Widget(
                    //                     text:
                    //                         "${(item['SERVICE_AMOUNT'] as num?)?.toStringAsFixed(2) ?? '0.00'} AED",
                    //                     fontSize: 13,
                    //                     fontweight: FontWeight.w400,
                    //                     color: black1111,
                    //                   ),
                    //                 ],
                    //               );
                    //             }),
                    //         const Divider(
                    //           height: 0.9,
                    //           color: greyE8E8,
                    //         ),
                    //         Row(
                    //           mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    //           children: [
                    //             Text_Widget(
                    //               text: "Total Amount",
                    //               fontSize: 16,
                    //               fontweight: FontWeight.w600,
                    //               color: blue2C3F,
                    //             ),
                    //             Text_Widget(
                    //               text: totalAmountsss.toString(),
                    //               fontSize: 16,
                    //               fontweight: FontWeight.w600,
                    //               color: blue2C3F,
                    //             ),
                    //           ],
                    //         ),
                    //       ],
                    //     ),
                    //   );
                    // }),
                    const SizedBox(
                      height: 16,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        SizedBox(
                          width: width / 2.5,
                          child: SecondaryButton_Widget(
                            text: "Postponed",
                            onPressed: () {
                              // alertDialogForPostponed(context, userId,
                              //    userName,
                              //    userPhone,
                              //    userRouteNumber,
                              //    userRegionId,
                              //    userRegion,
                              //    userDesignation,
                              // userPhoto);
                            },
                          ),
                        ),
                        Consumer<ServiceTechProvider>(
                          builder: (context, serTechPro, _) {
                            final serviceReqPro =
                                Provider.of<Servicerequestcontrollers>(context);

                            return InkWell(
                              onTap: () async {
                                final db = FirebaseFirestore.instance;
                                final requestDoc = await db
                                    .collection("SERVICE_REQUEST")
                                    .doc(request.serviceRequestId)
                                    .get();

                                final spareStatus =
                                    (requestDoc.data()?['SPARE_STATUS'] ?? '')
                                        .toString()
                                        .toLowerCase();

                                print(
                                    "🔵 Serviced button — SPARE_STATUS: '$spareStatus'");

                                if (serTechPro.isDamageMarked) {
                                  final damageReason = serTechPro
                                      .damageReasonController.text
                                      .trim();
                                  if (damageReason.isEmpty) {
                                    showToast('Please enter damage reason');
                                    return;
                                  }
                                  serTechPro.setDamageSubmitting(true);
                                  await serviceReqPro.submitDamagedRequest(
                                    request.serviceRequestId,
                                    request.serialNumber,
                                    damageReason,
                                  );
                                  serTechPro.damageReasonController.clear();
                                  serTechPro.setDamageMarked(false);
                                  serTechPro.setDamageSubmitting(false);
                                  pushAndRemoveUntil(
                                    ServiceTechnicianHomeScreen(
                                      userName: userName,
                                      userId: userId,
                                      userPhone: userPhone,
                                      userRouteNumber: userRouteNumber,
                                      userRegionId: userRegionId,
                                      userRegion: userRegion,
                                      userDesignation: userDesignation,
                                      userPhoto: userPhoto,
                                    ),
                                    context,
                                  );
                                  return;
                                }

                                if (spareStatus == 'rejected') {
                                  showToast(
                                      'Spare parts rejected. Please mark damage to proceed.');
                                  return;
                                }

                                if (spareStatus == 'requested' ||
                                    spareStatus == 'pending') {
                                  showToast(
                                      'Spare parts request is pending approval. Please wait.');
                                  return;
                                }

                                final amountText = serviceReqPro
                                    .serviceAmountController.text
                                    .trim();
                                final descText = serviceReqPro
                                    .serviceDescriptionController.text
                                    .trim();

                                if (serTechPro
                                        .selectedSparePartsQty.isNotEmpty) {
                                  if (amountText.isEmpty) {
                                    showToast('Please enter service amount');
                                    return;
                                  }

                                  if (descText.isEmpty) {
                                    showToast('Please enter service description');
                                    return;
                                  }
                                }
// ── New spare parts request ──
                                if (serTechPro
                                        .selectedSparePartsQty.isNotEmpty &&
                                    spareStatus != 'requested' &&
                                    spareStatus != 'approved') {
                                  await serviceReqPro.requestForSpareParts(
                                    request.serviceRequestId,
                                    DateTime.now(),
                                    serTechPro.selectedSpareParts,
                                    serviceAmount: serviceReqPro
                                        .serviceAmountController.text
                                        .trim(), // ✅
                                    amountDescription: serviceReqPro
                                        .serviceDescriptionController.text
                                        .trim(),
                                  );
                                  showToastGreen('Spare request sent to admin successfully');
                                  if (context.mounted) {
                                    pushAndRemoveUntil(
                                      ServiceTechnicianHomeScreen(
                                        userName: userName,
                                        userId: userId,
                                        userPhone: userPhone,
                                        userRouteNumber: userRouteNumber,
                                        userRegionId: userRegionId,
                                        userRegion: userRegion,
                                        userDesignation: userDesignation,
                                        userPhoto: userPhoto,
                                      ),
                                      context,
                                    );
                                  }
                                  return;
                                }

// ── Approved + changed → re-request ──
                                if (spareStatus == 'approved' &&
                                    serTechPro.hasSparePartsChanged) {
                                  await serviceReqPro.requestForSpareParts(
                                    request.serviceRequestId,
                                    DateTime.now(),
                                    serTechPro.selectedSpareParts,
                                    serviceAmount: serviceReqPro
                                        .serviceAmountController.text
                                        .trim(), // ✅
                                    amountDescription: serviceReqPro
                                        .serviceDescriptionController.text
                                        .trim(),
                                  );
                                  showToastGreen('Spare request sent to admin successfully');
                                  if (context.mounted) {
                                    pushAndRemoveUntil(
                                      ServiceTechnicianHomeScreen(
                                        userName: userName,
                                        userId: userId,
                                        userPhone: userPhone,
                                        userRouteNumber: userRouteNumber,
                                        userRegionId: userRegionId,
                                        userRegion: userRegion,
                                        userDesignation: userDesignation,
                                        userPhoto: userPhoto,
                                      ),
                                      context,
                                    );
                                  }
                                  return;
                                }

                                // ── Normal serviced flow ──
                                serTechPro.setSendRequestLoading(true);

                                final sparePartsList =
                                    requestDoc.data()?['SPARE_PARTS_LIST']
                                            as List<dynamic>? ??
                                        [];

                                print(
                                    "🔍 Total spare parts in list: ${sparePartsList.length}");

                                // ✅ Step 1: Collect approved parts & write SPARE_SALE
                                final List<Map<String, dynamic>> approvedParts =
                                    [];
                                final updatedList = <Map<String, dynamic>>[];

                                if (sparePartsList.isNotEmpty) {
                                  for (final item in sparePartsList) {
                                    final partData =
                                        Map<String, dynamic>.from(item as Map);
                                    final productId =
                                        partData['PRODUCT_ID'] as String? ?? '';
                                    final productName =
                                        partData['PRODUCT_NAME'] as String? ??
                                            '';
                                    final qty = partData['REQUESTED_QUANTITY']
                                            as int? ??
                                        0;
                                    final status =
                                        partData['SPARE_STATUS'] as String? ??
                                            '';

                                    if (status == 'Approved' &&
                                        productId.isNotEmpty &&
                                        qty > 0) {
                                      // Write SPARE_SALE
                                      final spareSaleId = DateTime.now()
                                          .millisecondsSinceEpoch
                                          .toString();
                                      await db
                                          .collection("SERVICE_REQUEST")
                                          .doc(request.serviceRequestId)
                                          .collection("SPARE_PARTS")
                                          .doc(productId)
                                          .collection("SPARE_SALE")
                                          .doc(spareSaleId)
                                          .set({
                                        "PRODUCT_ID": productId,
                                        "PRODUCT_NAME": productName,
                                        "QUANTITY": qty,
                                        "CREATED_AT":
                                            FieldValue.serverTimestamp(),
                                      });
                                      print(
                                          "✅ SPARE_SALE added: $productName x$qty");

                                      // ✅ Keep original status as 'Approved' for deduction
                                      approvedParts.add(
                                          Map<String, dynamic>.from(partData));

                                      // Now mark as Used for the list update
                                      partData['SPARE_STATUS'] = 'Used';
                                    } else {
                                      print(
                                          "⏭️ Skipping ($status): $productId");
                                    }

                                    updatedList.add(partData);
                                  }

                                  // ✅ Step 2: Deduct stock BEFORE updating status in Firestore
                                  if (approvedParts.isNotEmpty) {
                                    await _deductSparePartsStock(
                                      spareParts:
                                          approvedParts, // ← still 'Approved' status
                                      technicianRegionId: userRegionId,
                                      currentRequestId:
                                          request.serviceRequestId,
                                    );
                                  }

                                  // ✅ Step 3: NOW update SPARE_PARTS_LIST with 'Used' status
                                  await db
                                      .collection("SERVICE_REQUEST")
                                      .doc(request.serviceRequestId)
                                      .update(
                                          {'SPARE_PARTS_LIST': updatedList});

                                  print(
                                      "✅ SPARE_PARTS_LIST updated with Used status");
                                } else {
                                  print("ℹ️ No spare parts — skipping");
                                }

                                serTechPro.setSendRequestLoading(false);

                                serviceReqPro.servicedRequest(
                                  request.serviceRequestId,
                                  request.serialNumber,
                                  amountText,
                                  descText,
                                );
                                serviceReqPro.serviceAmountController.clear();
                                serviceReqPro.serviceDescriptionController
                                    .clear();

                                showServicedSuccessDialog(
                                  context: context,
                                  onDismiss: () {
                                    pushAndRemoveUntil(
                                      ServiceTechnicianHomeScreen(
                                        userName: userName,
                                        userId: userId,
                                        userPhone: userPhone,
                                        userRouteNumber: userRouteNumber,
                                        userRegionId: userRegionId,
                                        userRegion: userRegion,
                                        userDesignation: userDesignation,
                                        userPhoto: userPhoto,
                                      ),
                                      context,
                                    );
                                  },
                                );
                              },
                              child: Container(
                                width: width / 2.25,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 10),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(50),
                                  color: blue2C3F,
                                ),
                                child: Center(
                                  child: serTechPro.isDamageSubmitting ||
                                          serTechPro
                                              .isSendRequestLoading // ✅ loader condition
                                      ? const SizedBox(
                                          height: 18,
                                          width: 18,
                                          child: CircularProgressIndicator(
                                            strokeWidth: 2,
                                            color: Colors.white,
                                          ),
                                        )
                                      : Text_Widget(
                                          text: () {
                                            if (serTechPro.isDamageMarked)
                                              return 'Submit';
                                            if (serviceReqPro
                                                    .isSparePartsApproved &&
                                                !serTechPro
                                                    .hasSparePartsChanged)
                                              return 'Serviced';
                                            if (serviceReqPro
                                                    .isSparePartsApproved &&
                                                serTechPro.hasSparePartsChanged)
                                              return 'Request';
                                            if (serTechPro.selectedSparePartsQty
                                                    .isNotEmpty &&
                                                !serviceReqPro
                                                    .isSparePartsRequested &&
                                                !serviceReqPro
                                                    .isSparePartsApproved)
                                              return 'Request';
                                            return 'Serviced';
                                          }(),
                                          fontSize: font14,
                                          color: whiteFFFF,
                                          fontweight: wt600,
                                        ),
                                ),
                              ),
                            );
                          },
                        ),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _deductSparePartsStock({
    required List<Map<String, dynamic>> spareParts,
    required String technicianRegionId,
    required String currentRequestId,
  }) async {
    try {
      print("🚀 Starting Optimized Stock Deduction");

      final db = FirebaseFirestore.instance;
      // --- Step 1: Filter only 'Approved' parts from THIS request ---
      final List<Map<String, dynamic>> approvedSpares = [];

      for (var item in spareParts) {
        Map<String, dynamic> actualData = {};

        if (item.containsKey('SPARE_STATUS')) {
          actualData = item;
        } else {
          final nestedKey = item.keys.firstWhere(
            (k) => item[k] is Map,
            orElse: () => '',
          );
          if (nestedKey.isNotEmpty) {
            actualData = Map<String, dynamic>.from(item[nestedKey]);
          }
        }

        final status =
            (actualData['SPARE_STATUS'] ?? '').toString().trim().toLowerCase();
        if (status == 'approved') {
          approvedSpares.add(actualData);
        }
      }

      if (approvedSpares.isEmpty) {
        print("ℹ️ No 'Approved' spare parts found to deduct.");
        return;
      }

      print("✅ Approved spares to deduct: ${approvedSpares.length}");

      // --- Step 2: Fetch all totals in parallel ---
      final transferQueries = await Future.wait([
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: technicianRegionId)
            .where('INVENTORY_STATUS', isEqualTo: 'Inventory In')
            .get(),
        db
            .collection('STOCK_TRANSFER')
            .where('REGION_ID', isEqualTo: technicianRegionId)
            .where('INVENTORY_STATUS', isEqualTo: 'OUT')
            .get(),
        db
            .collectionGroup('SPARE_SALE')
            .get(), // ← already includes current sale
      ]);

      final inTotals = _aggregateTransferQuantities(transferQueries[0].docs);
      final outTotals = _aggregateTransferQuantities(transferQueries[1].docs);

      // SPARE_SALE already has the current sale saved — just sum it as-is
      final Map<String, int> spareSaleTotals = {};
      for (var doc in (transferQueries[2] as QuerySnapshot).docs) {
        final pid = doc.reference.parent.parent?.id ?? '';
        final data = doc.data() as Map<String, dynamic>;
        final qty = (data['QUANTITY'] ?? 0) as int;
        if (pid.isNotEmpty) {
          spareSaleTotals[pid] = (spareSaleTotals[pid] ?? 0) + qty;
        }
      }

      // --- Step 3: Find warehouse stock doc ---
      final stockSnapshot = await db
          .collection('STOCKS')
          .where('TYPE', isEqualTo: 'WAREHOUSE')
          .where('REGION_ID', isEqualTo: technicianRegionId)
          .limit(1)
          .get();

      if (stockSnapshot.docs.isEmpty) {
        print("⚠️ No Warehouse found for Region: $technicianRegionId");
        return;
      }

      final batch = db.batch();
      final productsSnapshot =
          await stockSnapshot.docs.first.reference.collection('PRODUCTS').get();

      print("--- 📊 CALCULATION LOGS ---");

      // --- Step 4: Only loop approved spares from THIS request ---
      for (final sparePart in approvedSpares) {
        final pid = sparePart['PRODUCT_ID'] as String;
        final pName = sparePart['PRODUCT_NAME'] ?? 'Unknown';

        final matchingDocs = productsSnapshot.docs.where(
          (d) => (d.data() as Map<String, dynamic>)['PRODUCT_ID'] == pid,
        );

        if (matchingDocs.isNotEmpty) {
          final int sIn = inTotals[pid] ?? 0;
          final int sOutTransfer = outTotals[pid] ?? 0;

          // ✅ FIXED: Don't add requestedQty — SPARE_SALE already has it
          final int sOutSale = spareSaleTotals[pid] ?? 0;

          final int calculated = sIn - sOutTransfer - sOutSale;
          final int finalStock = calculated.clamp(0, 999999);

          print("""
📦 Product: $pName ($pid)
   ➕ Total IN        : $sIn
   ➖ Transfer OUT    : $sOutTransfer
   ➖ Total SOLD      : $sOutSale
   ---------------------------
   🟰 RESULTING STOCK : $finalStock ${finalStock != calculated ? '(Clamped to 0)' : ''}
""");

          batch.update(matchingDocs.first.reference, {'STOCK': finalStock});
        } else {
          print("❌ Product $pName ($pid) not found in Warehouse.");
        }
      }

      // --- Step 5: Update SPARE_PARTS_LIST status to 'Used' ---
      final updatedSpareList = spareParts.map((item) {
        bool isApproved = false;
        String nestedKey = '';

        if ((item['SPARE_STATUS'] ?? '').toString().toLowerCase() ==
            'approved') {
          isApproved = true;
        } else {
          nestedKey = item.keys.firstWhere(
            (k) => item[k] is Map,
            orElse: () => '',
          );
          if (nestedKey.isNotEmpty &&
              (item[nestedKey]['SPARE_STATUS'] ?? '')
                      .toString()
                      .toLowerCase() ==
                  'approved') {
            isApproved = true;
          }
        }

        if (isApproved) {
          if (nestedKey.isEmpty) {
            return {...item, 'SPARE_STATUS': 'Used'};
          } else {
            final nestedMap = Map<String, dynamic>.from(item[nestedKey]);
            nestedMap['SPARE_STATUS'] = 'Used';
            return {nestedKey: nestedMap};
          }
        }
        return item;
      }).toList();

      batch.update(
        db.collection('SERVICE_REQUEST').doc(currentRequestId),
        {'SPARE_PARTS_LIST': updatedSpareList},
      );

      await batch.commit();
      print("✅ Stock Deducted & Status Updated to 'Used' successfully!");
    } catch (e) {
      print("❌ Error in _deductSparePartsStock: $e");
    }
  }

  Map<String, int> _aggregateTransferQuantities(
      List<QueryDocumentSnapshot> docs) {
    final Map<String, int> totals = {};
    for (var doc in docs) {
      final data = doc.data() as Map<String, dynamic>?;
      final products = List.from(data?['OTHER_PRODUCTS'] ?? []);
      for (var p in products) {
        final productMap = p as Map<String, dynamic>;
        if (productMap['productCategory'] == 'Spare Parts') {
          final pid = productMap['productId'] as String? ?? '';
          if (pid.isNotEmpty) {
            final qty = (productMap['quantity'] ?? 0) as int;
            totals[pid] = (totals[pid] ?? 0) + qty;
          }
        }
      }
    }
    return totals;
  }
}
