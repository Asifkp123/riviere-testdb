import 'dart:convert';
import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Salesman/views/serviceAgreementScreen/views/Service%20Agreement%20For%20PhoneOrder.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../../Constants/my_functions.dart';
import '../../../Service Technician/views/homeScreen/scanQr_Screen.dart';
import '../../controllers/ServiceRequestControllers.dart';
import '../../models/serviceRequestSalesman.dart';
import '../homeScreen/views/phoneOrderScreen/replace_screen.dart';
import '../homeScreen/views/phoneOrderScreen/service_screen_for_phone_orders.dart';
import '../homeScreen/views/phoneOrderScreen/serviced_for_servicedList.dart';
import '../../controllers/salesmanHomeScreenController.dart';

class Pendingservicerequestlist extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRoute;
  final String region;
  final String regionId;
  final String routeId;

  const Pendingservicerequestlist({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRoute,
    required this.region,
    required this.regionId,
    required this.routeId,
  });

  @override
  Widget build(BuildContext context) {
    return IssueListScreen(
      addedById: addedById,
      addedByName: addedByName,
      addedByPhone: addedByPhone,
      region: region,
      regionId: regionId,
      routeId: routeId,
    );
  }
}

class IssueListScreen extends StatelessWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String region;
  final String regionId;
  final String routeId;

  const IssueListScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.region,
    required this.regionId,
    required this.routeId,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<Servicerequestcontrollers>(
      builder: (context, controller, child) {
        if (controller.isLoading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (controller.error != null) {
          return Center(child: Text("Error: ${controller.error}"));
        }

        return ListView.builder(
          physics: const ScrollPhysics(),
          shrinkWrap: true,
          itemCount: controller.pendingserviceRequests.length,
          itemBuilder: (context, index) {
            final request = controller.pendingserviceRequests[index];
            return Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
              child: InkWell(
                onTap: () async {
                  if (request.acknowledgmentStatus != 'ACCEPTED') {
                    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                      content: Text("Please Accept the task first"),
                    ));
                    return;
                  }
                  if (request.requestStatus == 'PENDING') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => ServiceScreenForPhoneOrders(
                                addedByPhone: addedByPhone,
                                addedById: addedById,
                                addedByName: addedByName,
                                request: request,
                                region: region,
                                regionId: regionId,
                              )),
                    );
                  } else if (request.requestStatus == 'SERVICED') {
                    print("skkkkkkkkkkkkk ${request.serviceRequestId}");
                    final prefs = await SharedPreferences.getInstance();
                    controller.clearSerialNumber();
                    String route = prefs.getString('route') ?? "";
                    String jobRole = prefs.getString('job_role') ?? "";
                    callNext(
                        ScanQrScreen(
                          userId: addedById,
                          userName: addedByName,
                          userPhone: addedByPhone,
                          userRouteNumber: route,
                          userRegionId: regionId,
                          userRegion: region,
                          userDesignation: jobRole,
                          userPhoto: '',
                          request: request,
                          from: 'Sales',
                          fromWhere: 'SERVICED',
                          routeId: routeId,
                        ),
                        context);

                    // Navigator.push(
                    //   context,
                    //   MaterialPageRoute(
                    //       builder: (context) =>  ServicedForServicedList(addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName,request:request, regionId: regionId,)),
                    // );
                  } else if (request.requestStatus == 'RETURNED FROM STORE') {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) =>
                              ServiceAgreementForStandBySecond(
                                  addedByPhone: addedByPhone,
                                  addedById: addedById,
                                  addedByName: addedByName,
                                  requestId: request.serviceRequestId)),
                    );
                  }
                },
                child: IssueCard(
                  request: request,
                ),
              ),
            );
          },
        );
      },
    );
  }
}


class IssueCard extends StatelessWidget {
  final ServiceRequestSalesMan request;

  const IssueCard({
    super.key,
    required this.request,
  });

  String formatDate(Timestamp timestamp) {
    final date = timestamp.toDate();
    return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Consumer<Servicerequestcontrollers>(
      builder: (context, controller, child) {
        return Consumer<SalesmenHomescreenProvider>(
          builder: (context1, value1, child) {
            return Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 5,
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              const Icon(
                                Icons.corporate_fare_outlined,
                                color: black0000,
                                size: 24,
                              ),
                              Flexible(
                                child: Padding(
                                  padding:
                                      const EdgeInsets.only(left: 8, right: 2),
                                  child: Text_Widget(
                                    text: request.buildingname,
                                    fontSize: font14,
                                    fontweight: wt500,
                                    textOverflow: TextOverflow.ellipsis,
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Container(
                          constraints: const BoxConstraints(maxWidth: 180),
                          padding: const EdgeInsets.symmetric(
                              horizontal: 13, vertical: 6),
                          decoration: BoxDecoration(
                            color: request.requestStatus == "PENDING"
                                ? redDE6E6
                                : greenFCE6,
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Flexible(
                                child: Text_Widget(
                                  text: request.requestStatus,
                                  fontSize: request.requestStatus ==
                                          "RETURNED FROM STORE"
                                      ? width / 40
                                      : width / 36.25,
                                  fontweight: FontWeight.w400,
                                  color: request.requestStatus == 'PENDING'
                                      ? orange8000
                                      : greenA140,
                                  textOverflow: TextOverflow.ellipsis,
                                ),
                              ),
                              sizedBoxWT3,
                              Image.asset(
                                request.requestStatus == 'PENDING'
                                    ? 'assets/images/avg_pace.png'
                                    : request.requestStatus == 'SERVICED'
                                        ? "assets/images/power-service.png"
                                        : "assets/images/truck-return.png",
                                scale: 4,
                                width: 16,
                                height: 16,
                              ),
                            ],
                          ),
                        ),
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
                                            color: Colors.transparent,
                                          ),
                                        ),
                                      ),

                                      // Expanded image
                                      ClipRRect(
                                        borderRadius: BorderRadius.circular(16),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius:
                                                BorderRadius.circular(16),
                                          ),
                                          padding: const EdgeInsets.all(8),
                                          child:
                                          request.serviceProductImage !=
                                                      null &&
                                                  request.serviceProductImage!
                                                      .isNotEmpty
                                              ? Image.network(
                                                  request.serviceProductImage!,
                                                  fit: BoxFit.contain,
                                                  errorBuilder: (context, error,
                                                      stackTrace) {
                                                    return Image.asset(
                                                      'assets/images/cooler.jpg',
                                                      fit: BoxFit.contain,
                                                    );
                                                  },
                                                )
                                              : Image.asset(
                                                  'assets/images/cooler.jpg',
                                                  fit: BoxFit.contain,
                                                ),
                                        ),
                                      ),

                                      // Close button (Top-right)
                                      Positioned(
                                        top: 10,
                                        right: 10,
                                        child: GestureDetector(
                                          onTap: () => Navigator.pop(context),
                                          child: Container(
                                            decoration: BoxDecoration(
                                              color:
                                                  Colors.black.withOpacity(0.6),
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

                          // Original thumbnail Container
                          child: Container(
                            height: 100,
                            width: 100,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(19),
                              image: DecorationImage(
                                image: request.serviceProductImage != null &&
                                        request.serviceProductImage!.isNotEmpty
                                    ? NetworkImage(request.serviceProductImage!)
                                    : const AssetImage(
                                            'assets/images/cooler.jpg')
                                        as ImageProvider,
                                fit: BoxFit.cover,
                                onError: (exception, stackTrace) =>
                                    const AssetImage(
                                        'assets/images/cooler.jpg'),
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
                                text: request.customerType, // Adjust if needed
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
                              SizedBox(height: 4),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text(
                                    formatDate(request.createdDate),
                                    style: TextStyle(
                                        color: Colors.grey, fontSize: 12),
                                  ),
                                  Text_Widget(
                                    text: request.requestStatus ==
                                            'RETURNED FROM STORE'
                                        ? "4 AED"
                                        : "",
                                    fontSize: 15,
                                    fontweight: wt600,
                                    color: blue3F9D,
                                  )
                                ],
                              ),
                              if (request.requestStatus ==
                                  'RETURNED FROM STORE')
                                Text_Widget(
                                  text: "Service Charge - 4 AED",
                                  fontSize: 15,
                                  fontweight: wt600,
                                  color: blue3F9D,
                                ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: const Color.fromARGB(125, 244, 244, 245),
                      ),
                      padding: const EdgeInsets.symmetric(
                          vertical: 7, horizontal: 13),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: request.customerName,
                            color: black0000,
                            fontweight: wt400,
                            fontSize: font10,
                          ),
                          sizedBoxHT3,
                          Row(
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: request.customerPhone,
                                    fontweight: wt400,
                                    fontSize: font10,
                                    color: grey5A5A,
                                  ),
                                  Text_Widget(
                                    text: request.customerCode.isNotEmpty
                                        ? request.customerCode
                                        : request.customerId,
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
                                        value1.launchGoogleMaps();
                                        print('map Button clicked');
                                      },
                                      child: Image.asset(
                                        'assets/mapButton.png',
                                        scale: 2.9,
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    InkWell(
                                      onTap: () {
                                        whatsappLaunch(
                                            number: request.customerPhone,
                                            message: '');
                                        print('whatsapp Button clicked');
                                      },
                                      child: Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.9,
                                      ),
                                    ),
                                    sizedBoxWT10,
                                    InkWell(
                                      onTap: () {
                                        launchUrl(Uri.parse(
                                            "tel://${request.customerPhone}"));
                                        print('call Button clicked');
                                      },
                                      child: Image.asset(
                                        'assets/callButton.png',
                                        scale: 2.67,
                                      ),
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
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(42),
                          color: greyF4F5,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.corporate_fare_outlined,
                              color: black0000,
                              size: 14,
                            ),
                            const SizedBox(width: 2),
                            Text_Widget(
                              text:
                                  request.floorno ?? '1025', // Use dynamic data
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(42),
                          color: greyF4F5,
                        ),
                        child: Row(
                          children: [
                            const ImageIcon(
                              AssetImage('assets/icons/stackIcon.png'),
                              color: black0000,
                              size: 14,
                            ),
                            const SizedBox(width: 2),
                            Text_Widget(
                              text: request.routeno ?? '5', // Use dynamic data
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 6),
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 8),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(42),
                          color: greyF4F5,
                        ),
                        child: Row(
                          children: [
                            const Icon(
                              Icons.bed_outlined,
                              color: black0000,
                              size: 16,
                            ),
                            const SizedBox(width: 2),
                            Text_Widget(
                              text: request.buildingno ??
                                  '200', // Use dynamic data
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (request.customerMessage.isNotEmpty)
                    Padding(
                      padding: const EdgeInsets.only(left: 10, bottom: 8),
                      child: Text(
                        "Customer Message : ${request.customerMessage}",
                        style: GoogleFonts.inter(
                          fontSize: 14,
                          color: Colors.blueAccent,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  sizedBoxHT10,
                  if (request.acknowledgmentStatus == 'PENDING')
                    Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 8),
                      child: Row(
                        children: [
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                final remarkController = TextEditingController();
                                bool showError = false;
                                showDialog(
                                  context: context,
                                  builder: (ctx) => StatefulBuilder(
                                    builder: (context, setState) {
                                      return AlertDialog(
                                        shape: RoundedRectangleBorder(
                                            borderRadius:
                                                BorderRadius.circular(16)),
                                        title: const Row(
                                          children: [
                                            Icon(Icons.warning_amber_rounded,
                                                color: Colors.red),
                                            SizedBox(width: 8),
                                            Text("Reject Task",
                                                style: TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 16)),
                                          ],
                                        ),
                                        content: Column(
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            const Text(
                                              "Please provide a reason for rejecting this service request:",
                                              style: TextStyle(
                                                  color: Colors.black87,
                                                  fontSize: 13),
                                            ),
                                            const SizedBox(height: 12),
                                            TextField(
                                              controller: remarkController,
                                              maxLines: 3,
                                              decoration: InputDecoration(
                                                hintText:
                                                    "Enter rejection reason...",
                                                hintStyle: const TextStyle(
                                                    fontSize: 13,
                                                    color: Colors.black38),
                                                border: OutlineInputBorder(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  borderSide: BorderSide(
                                                      color: showError
                                                          ? Colors.red
                                                          : Colors
                                                              .grey.shade300),
                                                ),
                                                errorText: showError
                                                    ? "Reason is required"
                                                    : null,
                                              ),
                                            ),
                                          ],
                                        ),
                                        actions: [
                                          TextButton(
                                            onPressed: () =>
                                                Navigator.pop(context),
                                            child: const Text("Cancel",
                                                style: TextStyle(
                                                    color: Colors.grey)),
                                          ),
                                          ElevatedButton(
                                            onPressed: () {
                                              if (remarkController.text
                                                  .trim()
                                                  .isEmpty) {
                                                setState(
                                                    () => showError = true);
                                                return;
                                              }
                                              Navigator.pop(context);
                                              controller
                                                  .updateAcknowledgmentStatus(
                                                request.serviceRequestId,
                                                'REJECTED',
                                                context,
                                                remarks: remarkController.text
                                                    .trim(),
                                              );
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.red,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                            ),
                                            child: const Text("Reject",
                                                style: TextStyle(
                                                    color: Colors.white)),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.red,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text("Reject",
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ),
                          const SizedBox(width: 10),
                          request.complaintTitle != 'Other Brand Cooler'?Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text("Accept Task"),
                                    content: const Text(
                                        "Are you sure you want to accept this task?"),
                                    actions: [
                                      TextButton(
                                        onPressed: (){
                                   Navigator.pop(context);
                                   // Navigator.pop(context);
                                  },
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          controller.updateAcknowledgmentStatus(
                                              request.serviceRequestId,
                                              'ACCEPTED',
                                              context);
                                        },
                                        child: const Text("Accept",
                                            style:
                                                TextStyle(color: Colors.green)),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text("Accept",
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ):
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) => AlertDialog(
                                    title: const Text("Request Task"),
                                    content: const Text(
                                        "Are you sure you want to Request this task?"),
                                    actions: [
                                      TextButton(
                                        onPressed: () => Navigator.pop(context),
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(context);
                                          controller.requestServiceRequestStatus(request.serviceRequestId,context);
                                        },
                                        child: const Text("Request",
                                            style: TextStyle(color: Colors.green)),
                                      ),
                                    ],
                                  ),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(10),
                                ),
                              ),
                              child: const Text("Request",
                                  style: TextStyle(color: Colors.white)),
                            ),
                          ),
                        ],
                      ),
                    ),
                  if (request.acknowledgmentStatus == 'REJECTED')
                    const Padding(
                      padding: EdgeInsets.all(8.0),
                      child: Center(
                        child: Text(
                          "Task Rejected",
                          style: TextStyle(
                              color: Colors.red, fontWeight: FontWeight.bold),
                        ),
                      ),
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
