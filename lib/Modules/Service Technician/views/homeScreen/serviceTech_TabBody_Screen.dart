import 'dart:ui';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/controllers/serviceTech_Provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/facilityPickedUpServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesCompletedServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesInProgressServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesPendingServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesPostponedServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesReturnedServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/salesServiced_ServiceDetails_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/scanQr_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceReport_Screen.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_TabBar_Screen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/comingSoon_view.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../SalesManager/views/Customers/widgets/CustomCustomersTabBar.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../Widgets/serviceTech_Alertwidget_Screen.dart';
import 'SalesAwaitApprovalServiceDetailsScreen.dart';
import 'facilityInProgressServiceDetails_Screen.dart';
import 'facilityPendingServiceDetails_Screen.dart';
import 'facilityPostponedServiceDetails_Screen.dart';
import 'facilityReturnServiceDetails_Screen.dart';
import 'facilityServicedServiceDetails_Screen.dart';
import 'fecilityCompletedServiceDetails_Screen.dart';
import 'otherBrandProduct_Screen.dart';

class ServiceTechTabAll extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  String selectedStatus;
  ServiceTechTabAll({
    super.key,
    required this.userName,
    required this.userId,
    required this.userRouteNumber,
    required this.userRegion,
    required this.userPhone,
    required this.userDesignation,
    required this.userRegionId,
    required this.userPhoto,
    required this.selectedStatus,
  });

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Consumer<ServiceTechProvider>(
        builder: (context, value, _) {
          String selectedCategory = value.selectedCategoryForServiceTech;
          final selected = value.selectedCategoryForServiceTech;
          return SizedBox(
            height: MediaQuery.of(context)
                .size
                .height, // Constrain to screen height
            child: Column(
              children: [
                sizedBoxHT12,
                ServiceTechTabBar2(
                  selectedCategory: selected,
                  onCategorySelected: (category) async {
                    final serviceRequestPro =
                        Provider.of<Servicerequestcontrollers>(context,
                            listen: false);
                    final mainPro =
                        Provider.of<MainProvider>(context, listen: false);
                    value.setCategoryForServiceTechCategory(category);
                    serviceRequestPro.hideDateFilter();
                    final now = DateTime.now();
                    final firstDate = DateTime(now.year, now.month, now.day);
                    final endDate = firstDate.add(
                        const Duration(hours: 23, minutes: 59, seconds: 59));
                    await serviceRequestPro.fetchAllServiceRequests(
                        userRegionId,
                        selectedStatus,
                        category,
                        firstDate,
                        endDate);
                  },
                  firstCategory: 'Facility',
                  secondCategory: 'Sale',
                ),
                sizedBoxHT8,
                Expanded(
                  // Use Expanded to give remaining space to content
                  child: _getContentForAllSelectedCategoryForServiceTech(
                    selectedCategory,
                    context,
                    userName,
                    userId,
                    userPhone,
                    userRouteNumber,
                    userRegionId,
                    userRegion,
                    userDesignation,
                    userPhoto,
                  ),
                ),
                sizedBoxHT25,
              ],
            ),
          );
        },
      ),
    );
  }
}

class IssueListScreen extends StatelessWidget {
  final String userName;
  final String userId;
  final String userPhone;
  final String userRouteNumber;
  final String userRegionId;
  final String userRegion;
  final String userDesignation;
  final String userPhoto;

  // Static const list of issues
  Map<String, String> statusImageMap = {
    'PICKED_UP': 'assets/images/pickupVan.png',
    'SERVICE_PENDING': 'assets/images/avg_pace.png',
    'APPROVAL_WAITING': 'assets/images/avg_pace.png',
    'PENDING': 'assets/images/avg_pace.png',
    'IN_PROGRESS': 'assets/images/loading.png',
    'POSTPONED': 'assets/images/postponedTime.png',
    'SERVICED': 'assets/images/power-service.png',
    'RETURNED_FROM_STORE': 'assets/images/truck-return.png',
    'COMPLETED': 'assets/images/tick.png',
    'STAND_BY': 'assets/images/avg_pace.png',
    'RETURN_PRODUCT_STANDBY': 'assets/images/truck-return.png',
    'DAMAGE': 'assets/images/pickupVan.png',
  };

  IssueListScreen({
    super.key,
    required this.userName,
    required this.userId,
    required this.userPhone,
    required this.userRouteNumber,
    required this.userRegionId,
    required this.userRegion,
    required this.userDesignation,
    required this.userPhoto,
  });

  // Map index to destination screen
  Widget _getDestinationScreen(ServiceRequestSalesMan request) {
    switch (request.requestStatus) {
      case 'PICKED_UP':
        return ScanQrScreen(
          userName: userName,
          userId: userId,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
          from: 'Facility',
          fromWhere: '',
          routeId: '',
        );
      case 'SERVICE_PENDING':
        return FacilityPendingServiceDetailsScreen(
          userName: userName,
          userId: userId,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'IN_PROGRESS':
        return FacilityInProgressServiceDetailsScreen(
            userName: userName,
            userId: userId,
            userPhone: userPhone,
            userRouteNumber: userRouteNumber,
            userRegionId: userRegionId,
            userRegion: userRegion,
            userDesignation: userDesignation,
            userPhoto: userPhoto,
            request: request);
      case 'POSTPONED':
        return FacilityPostponedServiceDetailsScreen(
            userName: userName,
            userId: userId,
            userPhone: userPhone,
            userRouteNumber: userRouteNumber,
            userRegionId: userRegionId,
            userRegion: userRegion,
            userDesignation: userDesignation,
            userPhoto: userPhoto,
            request: request);
      case 'SERVICED':
        return FacilityServicedServiceDetailsScreen(
          userName: userName,
          userId: userId,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'RETURNED_FROM_STORE':
        return FacilityReturnServiceDetailsScreen(
          userName: userName,
          userId: userId,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'COMPLETED':
      default:
        return FacilityCompletedServiceDetailsScreen(
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          userId: userId,
          request: request,
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF4F4,
      body: Column(
        children: [
          Expanded(
            // Add Expanded to constrain ListView height
            child: Consumer<Servicerequestcontrollers>(
              builder: (context, controller, child) {
                if (controller.isLoading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (controller.error != null) {
                  return Center(child: Text("Error: ${controller.error}"));
                }

                if (controller.allServiceRequests.isEmpty) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 80),
                    child: Center(
                        child: Text_Widget(
                      text: "No Service Requests ",
                      fontSize: 16,
                      fontweight: wt400,
                    )),
                  );
                }

                return ListView.builder(
                  // Remove physics: NeverScrollableScrollPhysics() to allow scrolling
                  shrinkWrap: true,
                  itemCount: controller.allServiceRequests.length,
                  itemBuilder: (context, index) {
                    final request = controller.allServiceRequests[index];
                    return Padding(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 4, vertical: 8),
                      child: InkWell(
                        onTap: () async {
                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (BuildContext context) {
                              return Center(
                                child: Center(
                                    child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                        scale: 5)),
                              );
                            },
                          );

                          try {
                            final servTech = Provider.of<ServiceTechProvider>(
                                context,
                                listen: false);
                            final serviceReqPro =
                                Provider.of<Servicerequestcontrollers>(context,
                                    listen: false);
                            final customerDetailsPro =
                                Provider.of<CustomerDetailsProvider>(context,
                                    listen: false);

                            controller.clearSerialNumber();
                            servTech.clearEstimateDateTime();

                            serviceReqPro.setIsSparePartsRequested(false);
                            serviceReqPro.setSparePartsApproved(false);
                            serviceReqPro.setSparePartsRejected(false);
                            serviceReqPro.setCurrentServiceRequestId(
                                request.serviceRequestId);

                            await servTech
                                .loadSavedSpareParts(request.serviceRequestId);

                            final spareStatus = await FirebaseFirestore.instance
                                .collection('SERVICE_REQUEST')
                                .doc(request.serviceRequestId)
                                .get()
                                .then(
                                    (doc) => doc.data()?['SPARE_STATUS'] ?? '');

                            if (spareStatus == 'Approved' ||
                                spareStatus == 'Pending') {
                              serviceReqPro.setIsSparePartsRequested(true);
                            }
                            serviceReqPro.setSparePartsApproved(
                                spareStatus == 'Approved');

                            if (spareStatus == 'Pending') {
                              if (context.mounted)
                                Navigator.pop(context); // ✅ Loader close
                              showToast(
                                  'Spare parts request is pending approval.');
                              return;
                            }

                            await servTech.fetchSaleDate(request.serialNumber);

                            if (context.mounted) Navigator.pop(context);

                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                  builder: (context) =>
                                      _getDestinationScreen(request)),
                            ).then((_) {
                              if (context.mounted) {
                                serviceReqPro.setIsSparePartsRequested(false);
                                serviceReqPro.setSparePartsApproved(false);
                                serviceReqPro.setSparePartsRejected(false);
                                serviceReqPro.setCurrentServiceRequestId('');
                              }
                            });

                            await customerDetailsPro
                                .weeklyAverageConsumption(request.customerId);
                          } catch (e) {
                            if (context.mounted) Navigator.pop(context);
                          }
                        },
                        child: IssueCard(
                          request: request,
                          statusImageMap: statusImageMap,
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class IssueCard extends StatelessWidget {
  final ServiceRequestSalesMan request;
  final Map<String, String> statusImageMap;
  IssueCard({super.key, required this.request, required this.statusImageMap});

  @override
  Widget build(BuildContext context) {
    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }

    String formatDate1(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy ').format(date);
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text_Widget(
                    // text: request.serviceRequestId,
                    text: request.serialNumber,
                    fontSize: font16,
                    textOverflow: TextOverflow.ellipsis,
                    maxLine: 2,
                    color: blue2C3F,
                    fontweight: wt600,
                  ),
                ),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 6),
                      decoration: BoxDecoration(
                        color: request.requestStatus == "SERVICE_PENDING"
                            ? orange9501.withOpacity(0.06)
                            : request.requestStatus == "PICKED_UP"
                                ? yellowFFCC00.withOpacity(0.06)
                                : request.requestStatus == "IN_PROGRESS"
                                    ? orange9501.withOpacity(0.06)
                                    : request.requestStatus == "POSTPONED"
                                        ? orange9501.withOpacity(0.06)
                                        : request.requestStatus == "STAND_BY"
                                            ? orange9501.withOpacity(0.06)
                                            : request.requestStatus ==
                                                    "RETURN_PRODUCT_STANDBY"
                                                ? orange9501.withOpacity(0.06)
                                                : request.requestStatus ==
                                                        "DAMAGE"
                                                    ? red40000.withOpacity(0.06)
                                                    : greenFCE6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: statusOpposite[request.requestStatus] ?? "",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: statusColors[request.requestStatus] ??
                                greenA140,
                          ),
                          sizedBoxWT3,
                          Image.asset(
                            statusImageMap[request.requestStatus] ??
                                'assets/images/default.png',
                            scale: 3.5,
                            color: request.requestStatus == 'PICKED_UP'
                                ? yellowFFCC00
                                : null,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      request.statusDate != null
                          ? formatDate(request.statusDate!)
                          : "--",
                      style:
                          GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    )
                  ],
                )
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Listener(
                  onPointerDown: (event) {},
                  child: GestureDetector(
                    behavior: HitTestBehavior.opaque,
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
                                Positioned.fill(
                                  child: BackdropFilter(
                                    filter:
                                        ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                                    child: Container(color: Colors.transparent),
                                  ),
                                ),
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(16),
                                  child: Container(
                                    padding: const EdgeInsets.all(8),
                                    color: Colors.transparent,
                                    child: request.serviceProductImage !=
                                                null &&
                                            request
                                                .serviceProductImage!.isNotEmpty
                                        ? Image.network(
                                            request.serviceProductImage!,
                                            fit: BoxFit.contain,
                                            errorBuilder:
                                                (context, error, stackTrace) =>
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
                                Positioned(
                                  top: 10,
                                  right: 10,
                                  child: GestureDetector(
                                    onTap: () => Navigator.pop(context),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: Colors.black.withOpacity(0.6),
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
                      child: SizedBox(
                        height: 100,
                        width: 100,
                        child: request.serviceProductImage != null &&
                                request.serviceProductImage!.isNotEmpty
                            ? Image.network(
                                request.serviceProductImage!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) =>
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
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 4),
                      FutureBuilder<DateTime?>(
                        future: Provider.of<ServiceTechProvider>(context,
                                listen: false)
                            .fetchSaleDateAndReturn(request.serialNumber),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (snapshot.hasData && snapshot.data != null)
                                Text(
                                  'Purchased on : ${DateFormat('dd-MM-yyyy').format(snapshot.data!)}',
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 11),
                                ),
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
                              if (request.rejectedReason.isNotEmpty ||
                                  request.requestStatus == 'REJECTED' ||
                                  request.spareStatus == 'Rejected') ...[
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Colors.red.withOpacity(0.3)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.cancel_outlined,
                                          size: 13, color: Colors.red),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          request.rejectedReason.isNotEmpty
                                              ? 'Rejected: ${request.rejectedReason}'
                                              : (request.spareStatus == 'Rejected'
                                                  ? 'Spare Request Rejected'
                                                  : 'Request Rejected'),
                                          style: GoogleFonts.poppins(
                                            color: Colors.red.shade800,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ],
                          );
                        },
                      ),
                      // Visibility(
                      //   visible: request.finishServiceBy != null,
                      //   child: Column(
                      //     children: [
                      //       const SizedBox(height: 4),
                      //       Text(
                      //         "Finish Service By : ${formatDate1(request.finishServiceBy!)}",
                      //         style: const TextStyle(
                      //             color: Colors.red, fontSize: 10),
                      //       ),
                      //     ],
                      //   ),
                      // )
                      if (request.finishServiceBy != null) ...[
                        const SizedBox(height: 4),
                        Text(
                          "Finish Service By : ${formatDate1(request.finishServiceBy!)}",
                          style:
                              const TextStyle(color: Colors.red, fontSize: 10),
                        ),
                      ]
                    ],
                  ),
                ),
              ],
            ),
          ),
          // request.requestStatus == 'SERVICE_PENDING'?Align(
          //   alignment: Alignment.centerRight,
          //   child: Container(
          //     margin: const EdgeInsets.symmetric(horizontal: 4),
          //     padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
          //     width: width/1.5,
          //     decoration: BoxDecoration(
          //       borderRadius: BorderRadius.circular(15),
          //       color: blueDBF3,
          //     ),
          //     child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //       children: [
          //         Image.asset("assets/images/pendingTime.png",scale: 3.5,),
          //         Container(
          //           padding: const EdgeInsets.symmetric(horizontal: 9,vertical: 4),
          //           decoration: BoxDecoration(
          //               color: blue2C3F,
          //               borderRadius: BorderRadius.circular(12)
          //           ),
          //           child: const Text_Widget(
          //             text: 'Update Service Date & Time',
          //             fontSize: 12,
          //             fontweight: FontWeight.w400,
          //             color: whiteFFFF,
          //           ),
          //         )
          //       ],
          //     ),
          //   ),
          // ):const SizedBox(),
          //
          // request.requestStatus == "IN_PROGRESS"?Consumer<ServiceTechProvider>(
          //   builder: (context32,serviceTech,child) {
          //     return InkWell(
          //       onTap:(){
          //         serviceTech.fetchEstimateDateTime(request);
          //         dateTimeUpdateAlertDialog(context,"IN_PROGRESS",request.serviceRequestId,request.serialNumber);
          //       },
          //       child: Align(
          //         alignment: Alignment.centerRight,
          //         child: Container(
          //           margin: const EdgeInsets.symmetric(horizontal: 4),
          //           padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
          //           width: width/1.5,
          //           decoration: BoxDecoration(
          //             borderRadius: BorderRadius.circular(15),
          //             color: blueDBF3,
          //           ),
          //           child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //             children: [
          //                SizedBox(child: Row(
          //                 children: [
          //                   const Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
          //                   Text_Widget(text: formattedDate, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
          //                 ],
          //               )),
          //               SizedBox(child: Row(
          //                 children: [
          //                   Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
          //                   const SizedBox(width: 3,),
          //                    Text_Widget(text: formattedTime, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
          //                 ],
          //               )),
          //               Container(
          //               padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
          //                 decoration: BoxDecoration(
          //                   color: blue2C3F,
          //                   borderRadius: BorderRadius.circular(12),
          //                 ),
          //                   child:const Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
          //               )
          //
          //             ],
          //           ),
          //         ),
          //       ),
          //     );
          //   }
          // ):const SizedBox(),
          // request.requestStatus == "POSTPONED"?Column(
          //   crossAxisAlignment: CrossAxisAlignment.end,
          //   mainAxisAlignment: MainAxisAlignment.start,
          //   children: [
          //       Container(
          //         width: width,
          //         margin: const EdgeInsets.symmetric(horizontal: 13),
          //         padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 6),
          //         decoration: BoxDecoration(
          //           color: whiteF4F5,
          //           borderRadius: BorderRadius.circular(42)
          //         ),
          //         child: Align(
          //           alignment: Alignment.centerLeft,
          //           child: Padding(
          //             padding: const EdgeInsets.all(5.0),
          //             child: Text_Widget(
          //               // text: 'Awaiting required spare parts or materials',
          //               text: request.postponedReason,
          //               fontSize: 12,maxLine: 3,textOverflow: TextOverflow.ellipsis,
          //               fontweight: FontWeight.w400,
          //               color: yellowF395,
          //             ),
          //           ),
          //         ),
          //       ),
          //     const SizedBox(height: 10,),
          //     Container(
          //       margin: const EdgeInsets.symmetric(horizontal: 4),
          //       padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
          //       width: width/1.5,
          //       decoration: BoxDecoration(
          //         borderRadius: BorderRadius.circular(15),
          //         color: blueDBF3,
          //       ),
          //       child: Row(
          //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
          //         children: [
          //            SizedBox(child:
          //            Row(
          //             children: [
          //               const Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
          //               Text_Widget(text: formattedDate, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
          //             ],
          //           )),
          //           SizedBox(child: Row(
          //             children: [
          //               Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
          //               const SizedBox(width: 3,),
          //                Text_Widget(text:formattedTime, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
          //             ],
          //           )),
          //           Container(
          //               padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
          //               decoration: BoxDecoration(
          //                 color: blue2C3F,
          //                 borderRadius: BorderRadius.circular(12),
          //               ),
          //               child:const Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
          //           )
          //
          //         ],
          //       ),
          //     ),
          //     const SizedBox(height: 3,),
          //   ],
          // ):const SizedBox(),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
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
                      Consumer<ServiceTechProvider>(
                          builder: (context, serValue, child) {
                        return Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () {
                                  whatsappLaunch(
                                      number: request.customerPhone,
                                      message: '');
                                },
                                child: Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 2.50,
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  launchUrl(Uri.parse(
                                      "tel:${request.customerPhone}"));
                                  print('call Button clicked');
                                },
                                child: Image.asset(
                                  'assets/callButton.png',
                                  scale: 2.30,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: width / 2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                  text: request.region,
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
                                  text: request.routeno,
                                  fontweight: wt400,
                                  fontSize: font10,
                                  color: grey5454,
                                ),
                              ],
                            ),
                            if (request.serviceAmount != null &&
                                request.serviceAmount!.isNotEmpty)
                              sizedBoxHT10,
                            // Row(
                            //   children: [
                            //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                            //     const SizedBox(width: 2,),
                            //     Text_Widget(
                            //       text: 'Rahman Ali',
                            //       fontweight: wt400,
                            //       fontSize: font10,
                            //       color: grey5454,
                            //     ),
                            //
                            //   ],
                            // ),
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
    );
  }

  Timestamp? getRequestDate(ServiceRequestSalesMan request) {
    switch (request.requestStatus) {
      case 'PICKED_UP':
        return request.pickedupDate;
      case 'IN_PROGRESS':
        print("inprogress datetime  ${request.inProgressDate}");
        return request.inProgressDate;
      case 'POSTPONED':
        return request.postponedDate;
      case 'SERVICE_PENDING':
        return request.servicePendingDate;
      case 'RETURNED_FROM_STORE':
        return request.returnDate;
      case 'COMPLETED':
        return request.completedDate;
      default:
        return request.serviceDate;
    }
  }

  final statusColors = {
    'SERVICE_PENDING': orange9501,
    'PICKED_UP': yellowFFCC00,
    'IN_PROGRESS': orange9501,
    'POSTPONED': orange9501,
    'STAND_BY': orange9501,
    'RETURN_PRODUCT_STANDBY': orange9501,
    'DAMAGE': red40000,
  };

  final statusOpposite = {
    "PICKED_UP": "Picked Up",
    "SERVICE_PENDING": "Pending",
    "IN_PROGRESS": "In Progress",
    "POSTPONED": "Postponed",
    "SERVICED": "Serviced",
    "RETURNED_FROM_STORE": "Returned",
    "DAMAGE": "Damage",
  };
}

class SalesIssueListScreen extends StatelessWidget {
  final String userName;
  final String userId;
  final String userPhone;
  final String userRouteNumber;
  final String userRegionId;
  final String userRegion;
  final String userDesignation;
  final String userPhoto;

  Map<String, String> statusImageMap = {
    'PICKED_UP': 'assets/images/pickupVan.png',
    'APPROVAL WAITING': 'assets/images/avg_pace.png',
    'SERVICE_PENDING': 'assets/images/avg_pace.png',
    'PENDING': 'assets/images/avg_pace.png',
    'IN_PROGRESS': 'assets/images/loading.png',
    'POSTPONED': 'assets/images/postponedTime.png',
    'SERVICED': 'assets/images/power-service.png',
    'RETURNED_FROM_STORE': 'assets/images/truck-return.png',
    'COMPLETED': 'assets/images/tick.png',
    'STAND_BY': 'assets/images/avg_pace.png',
    'RETURN_PRODUCT_STANDBY': 'assets/images/truck-return.png',
    'DAMAGE': 'assets/images/pickupVan.png',
  };
  Widget _getDestinationScreen(int index, ServiceRequestSalesMan request) {
    switch (request.requestStatus) {
      case 'PICKED_UP':
        return ScanQrScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
          from: 'Sales',
          fromWhere: '',
          routeId: '',
        );
      case 'Awaiting Customer Approval':
        return SalesAwaitApprovalServiceDetailsScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'SERVICE_PENDING':
        return SalesPendingServiceDetailsScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'IN_PROGRESS':
        return SalesInProgressServiceDetailsScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'POSTPONED':
        return SalesPostponedServiceDetailsScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'SERVICED':
        return SalesServicedServiceDetailsScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 'RETURNED_FROM_STORE':
        return SalesReturnServiceDetailsScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
      case 6:
      default:
        return SalesCompletedServiceDetailsScreen(
          userId: userId,
          userName: userName,
          userPhone: userPhone,
          userRouteNumber: userRouteNumber,
          userRegionId: userRegionId,
          userRegion: userRegion,
          userDesignation: userDesignation,
          userPhoto: userPhoto,
          request: request,
        );
    }
  }

  SalesIssueListScreen({
    super.key,
    required this.userName,
    required this.userId,
    required this.userPhone,
    required this.userRouteNumber,
    required this.userRegionId,
    required this.userRegion,
    required this.userDesignation,
    required this.userPhoto,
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

      if (controller.allServiceRequests.isEmpty) {
        return Padding(
          padding: const EdgeInsets.only(top: 80),
          child: Center(
              child: Text_Widget(
            text: "No Service Requests sale",
            fontSize: 16,
            fontweight: wt400,
          )),
        );
      }

      return ListView.builder(
        physics: const ScrollPhysics(),
        // shrinkWrap: true,
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
        itemCount: controller.allServiceRequests.length,
        itemBuilder: (context, index) {
          final request = controller.allServiceRequests[index];
          // if (request.products!.isEmpty) {
          //   return const SizedBox.shrink();
          // }

          return InkWell(
            onTap: () async {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (BuildContext context) {
                  return Center(
                    child: Center(
                        child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5)),
                  );
                },
              );
              try {
                final servTech =
                    Provider.of<ServiceTechProvider>(context, listen: false);
                final serviceReqPro = Provider.of<Servicerequestcontrollers>(
                    context,
                    listen: false);
                final customerDetailsPro = Provider.of<CustomerDetailsProvider>(
                    context,
                    listen: false);

                controller.clearSerialNumber();
                servTech.clearEstimateDateTime();

                serviceReqPro.setIsSparePartsRequested(false);
                serviceReqPro.setSparePartsApproved(false);
                serviceReqPro.setSparePartsRejected(false);

                await servTech.loadSavedSpareParts(request.serviceRequestId);

                final spareStatus = await FirebaseFirestore.instance
                    .collection('SERVICE_REQUEST')
                    .doc(request.serviceRequestId)
                    .get()
                    .then((doc) => doc.data()?['SPARE_STATUS'] ?? '');

                if (spareStatus == 'Pending') {
                  if (context.mounted)
                    Navigator.pop(context); // ✅ Bug fix — pop before return
                  showToast('Spare parts request is pending approval.');
                  return;
                }

                await servTech.fetchSaleDate(request.serialNumber);

                serviceReqPro.setSparePartsApproved(spareStatus == 'Approved');
                serviceReqPro.setSparePartsRejected(spareStatus == 'Rejected');
                if (spareStatus == 'Approved' ||
                    spareStatus == 'Pending' ||
                    spareStatus == 'Rejected') {
                  serviceReqPro.setIsSparePartsRequested(true);
                }

                if (context.mounted)
                  Navigator.pop(context); // ✅ Loader close → navigate

                Navigator.push(
                  context,
                  MaterialPageRoute(
                      builder: (context) =>
                          _getDestinationScreen(index, request)),
                ).then((_) {
                  if (context.mounted) {
                    serviceReqPro.setIsSparePartsRequested(false);
                    serviceReqPro.setSparePartsApproved(false);
                    serviceReqPro.setSparePartsRejected(false);
                  }
                });

                await customerDetailsPro
                    .weeklyAverageConsumption(request.customerId);
              } catch (e) {
                if (context.mounted) Navigator.pop(context);
              }
            },
            child: SalesIssueCard(
              request: request,
              statusImageMap: statusImageMap,
            ),
          );
        },
      );
    });
  }
}

class SalesIssueCard extends StatelessWidget {
  final ServiceRequestSalesMan request;
  final Map<String, String> statusImageMap;
  SalesIssueCard({
    super.key,
    required this.request,
    required this.statusImageMap,
  });

  @override
  Widget build(BuildContext context) {
    print(request.requestStatus + "requesssttt");
    String formattedDate = '';
    String formattedTime = '';
    if (request.requestStatus == "PENDING" ||
        request.requestStatus == "RETURN_PRODUCT_STANDBY" ||
        request.requestStatus == "STAND_BY") {
      return const SizedBox.shrink();
    }
    if (request.serviceDate is Timestamp) {
      final DateTime estimatedTime =
          (request.serviceDate as Timestamp).toDate();
      formattedDate = DateFormat("dd-MM-yyyy").format(estimatedTime);
      formattedTime = DateFormat("hh:mm a").format(estimatedTime);
    }
    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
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
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text_Widget(
                  text: request.serialNumber,
                  fontSize: font16,
                  color: blue2C3F,
                  fontweight: wt600,
                ),
                Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 13, vertical: 6),
                      decoration: BoxDecoration(
                        color: request.requestStatus == "SERVICE_PENDING"
                            ? orange9501.withOpacity(0.06)
                            : request.requestStatus == "PICKED_UP"
                                ? yellowFFCC00.withOpacity(0.06)
                                : request.requestStatus == "IN_PROGRESS"
                                    ? orange9501.withOpacity(0.06)
                                    : request.requestStatus == "POSTPONED"
                                        ? orange9501.withOpacity(0.06)
                                        : request.requestStatus == "STAND_BY"
                                            ? orange9501.withOpacity(0.06)
                                            : request.requestStatus ==
                                                    "RETURN_PRODUCT_STANDBY"
                                                ? orange9501.withOpacity(0.06)
                                                : request.requestStatus ==
                                                        "DAMAGE"
                                                    ? red40000.withOpacity(0.06)
                                                    : greenFCE6,
                        borderRadius: BorderRadius.circular(18),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text_Widget(
                            text: statusOpposite[request.requestStatus] ?? "",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: statusColors[request.requestStatus] ??
                                greenA140,
                          ),
                          sizedBoxWT3,
                          Image.asset(
                            statusImageMap[request.requestStatus] ??
                                'assets/images/default.png',
                            scale: 3.5,
                            color: request.requestStatus == 'PICKED_UP'
                                ? yellowFFCC00
                                : null,
                          )
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 4,
                    ),
                    Text(
                      getRequestDate(request) != null
                          ? formatDate(getRequestDate(request)!)
                          : "--",
                      style:
                          GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                    )
                  ],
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
                  behavior: HitTestBehavior.opaque,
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
                              Positioned.fill(
                                child: BackdropFilter(
                                  filter:
                                      ImageFilter.blur(sigmaX: 8, sigmaY: 8),
                                  child: Container(color: Colors.transparent),
                                ),
                              ),
                              ClipRRect(
                                borderRadius: BorderRadius.circular(16),
                                child: Container(
                                  padding: const EdgeInsets.all(8),
                                  color: Colors.transparent,
                                  child: request.serviceProductImage != null &&
                                          request
                                              .serviceProductImage!.isNotEmpty
                                      ? Image.network(
                                          request.serviceProductImage!,
                                          fit: BoxFit.contain,
                                          errorBuilder:
                                              (context, error, stackTrace) =>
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
                              Positioned(
                                top: 10,
                                right: 10,
                                child: GestureDetector(
                                  onTap: () => Navigator.pop(context),
                                  child: Container(
                                    decoration: BoxDecoration(
                                      color: Colors.black.withOpacity(0.6),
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
                    child: SizedBox(
                      height: 100,
                      width: 100,
                      child: request.serviceProductImage != null &&
                              request.serviceProductImage!.isNotEmpty
                          ? Image.network(
                              request.serviceProductImage!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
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
                        style:
                            const TextStyle(color: Colors.grey, fontSize: 12),
                      ),
                      const SizedBox(height: 4),
                      FutureBuilder<DateTime?>(
                        future: Provider.of<ServiceTechProvider>(context,
                                listen: false)
                            .fetchSaleDateAndReturn(request.serialNumber),
                        builder: (context, snapshot) {
                          if (snapshot.connectionState ==
                              ConnectionState.waiting) {
                            return const SizedBox.shrink();
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              if (snapshot.hasData && snapshot.data != null)
                                Text(
                                  'Purchased on : ${DateFormat('dd-MM-yyyy').format(snapshot.data!)}',
                                  style: const TextStyle(
                                      color: Colors.grey, fontSize: 11),
                                ),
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
                              if (request.rejectedReason.isNotEmpty ||
                                  request.requestStatus == 'REJECTED' ||
                                  request.spareStatus == 'Rejected') ...[
                                const SizedBox(height: 4),
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 8, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.red.withOpacity(0.08),
                                    borderRadius: BorderRadius.circular(8),
                                    border: Border.all(
                                        color: Colors.red.withOpacity(0.3)),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      const Icon(Icons.cancel_outlined,
                                          size: 13, color: Colors.red),
                                      const SizedBox(width: 4),
                                      Flexible(
                                        child: Text(
                                          request.rejectedReason.isNotEmpty
                                              ? 'Rejected: ${request.rejectedReason}'
                                              : (request.spareStatus == 'Rejected'
                                                  ? 'Spare Request Rejected'
                                                  : 'Request Rejected'),
                                          style: GoogleFonts.poppins(
                                            color: Colors.red.shade800,
                                            fontSize: 11,
                                            fontWeight: FontWeight.w500,
                                          ),
                                          maxLines: 2,
                                          overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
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
          request.requestStatus == 'SERVICE_PENDING'
              ? Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      // dateTimeUpdateAlertDialog(context,"SERVICE_PENDING",request.serviceRequestId,request.serialNumber);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      width: width / 1.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: blueDBF3,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Image.asset(
                            "assets/images/pendingTime.png",
                            scale: 3.5,
                          ),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 9, vertical: 4),
                            decoration: BoxDecoration(
                                color: blue2C3F,
                                borderRadius: BorderRadius.circular(12)),
                            child: const Text_Widget(
                              text: 'Update Service Date & Time',
                              fontSize: 12,
                              fontweight: FontWeight.w400,
                              color: whiteFFFF,
                            ),
                          )
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
          request.requestStatus == "IN_PROGRESS"
              ? Align(
                  alignment: Alignment.centerRight,
                  child: InkWell(
                    onTap: () {
                      dateTimeUpdateAlertDialog(context, "IN_PROGRESS",
                          request.serviceRequestId, request.serialNumber);
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 8, vertical: 5),
                      width: width / 1.5,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(15),
                        color: blueDBF3,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          SizedBox(
                              child: Row(
                            children: [
                              Icon(
                                Icons.calendar_month_outlined,
                                color: black1111,
                                size: 20,
                              ),
                              Text_Widget(
                                text: formattedDate,
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              )
                            ],
                          )),
                          SizedBox(
                              child: Row(
                            children: [
                              Image.asset(
                                "assets/images/pendingTime.png",
                                scale: 3.5,
                                color: black1111,
                              ),
                              const SizedBox(
                                width: 3,
                              ),
                              Text_Widget(
                                text: formattedTime,
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: black1111,
                              )
                            ],
                          )),
                          Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 5),
                              decoration: BoxDecoration(
                                color: blue2C3F,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: const Center(
                                  child: Text_Widget(
                                text: "Edit",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                                color: whiteFFFF,
                              )))
                        ],
                      ),
                    ),
                  ),
                )
              : const SizedBox(),
          request.requestStatus == "POSTPONED"
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Container(
                      width: width,
                      margin: const EdgeInsets.symmetric(horizontal: 13),
                      padding: const EdgeInsets.symmetric(
                          vertical: 5, horizontal: 6),
                      decoration: BoxDecoration(
                          color: whiteF4F5,
                          borderRadius: BorderRadius.circular(42)),
                      child: const Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Awaiting required spare parts or materials.',
                          fontSize: 12,
                          fontweight: FontWeight.w400,
                          color: yellowF395,
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    InkWell(
                      onTap: () {
                        dateTimeUpdateAlertDialog(context, 'POSTPONED',
                            request.serviceRequestId, request.serialNumber);
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 5),
                        width: width / 1.5,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(15),
                          color: blueDBF3,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            SizedBox(
                                child: Row(
                              children: [
                                const Icon(
                                  Icons.calendar_month_outlined,
                                  color: black1111,
                                  size: 20,
                                ),
                                Text_Widget(
                                  text: formattedDate,
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                )
                              ],
                            )),
                            SizedBox(
                                child: Row(
                              children: [
                                Image.asset(
                                  "assets/images/pendingTime.png",
                                  scale: 3.5,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  width: 3,
                                ),
                                Text_Widget(
                                  text: formattedTime,
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                )
                              ],
                            )),
                            Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 12, vertical: 5),
                                decoration: BoxDecoration(
                                  color: blue2C3F,
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: const Center(
                                    child: Text_Widget(
                                  text: "Edit",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                  color: whiteFFFF,
                                )))
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(
                      height: 3,
                    ),
                  ],
                )
              : const SizedBox(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
            child: Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(42),
                color: const Color.fromARGB(125, 244, 244, 245),
              ),
              padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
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
                      Consumer<ServiceTechProvider>(
                          builder: (context, serValue, child) {
                        return Expanded(
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: () {
                                  whatsappLaunch(
                                      number: request.customerPhone,
                                      message: '');
                                },
                                child: Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 2.50,
                                ),
                              ),
                              sizedBoxWT10,
                              InkWell(
                                onTap: () {
                                  launchUrl(Uri.parse(
                                      "tel:${request.customerPhone}"));
                                  print('call Button clicked');
                                },
                                child: Image.asset(
                                  'assets/callButton.png',
                                  scale: 2.30,
                                ),
                              ),
                            ],
                          ),
                        );
                      }),
                    ],
                  ),
                  sizedBoxHT3,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        width: width / 2,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                            // Row(
                            //   children: [
                            //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                            //     const SizedBox(width: 2,),
                            //     Text_Widget(
                            //       text: 'Rahman Ali',
                            //       fontweight: wt400,
                            //       fontSize: font10,
                            //       color: grey5454,
                            //     ),
                            //
                            //   ],
                            // ),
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
    );
  }

  Timestamp? getRequestDate(ServiceRequestSalesMan request) {
    switch (request.requestStatus) {
      case 'PICKED_UP':
        return request.pickedupDate;
      case 'IN_PROGRESS':
        return request.inProgressDate;
      case 'POSTPONED':
        return request.postponedDate;
      case 'SERVICE_PENDING':
        return request.servicePendingDate;
      case 'RETURNED_FROM_STORE':
        return request.returnDate;
      case 'COMPLETED':
        return request.completedDate;
      default:
        return request.serviceDate;
    }
  }

  final statusColors = {
    'SERVICE_PENDING': orange9501,
    'PICKED_UP': yellowFFCC00,
    'IN_PROGRESS': orange9501,
    'POSTPONED': orange9501,
    'STAND_BY': orange9501,
    'RETURN_PRODUCT_STANDBY': orange9501,
    'DAMAGE': red40000,
  };

  final statusOpposite = {
    "PICKED_UP": "Picked Up",
    "SERVICE_PENDING": "Pending",
    "IN_PROGRESS": "In Progress",
    "POSTPONED": "Postponed",
    "SERVICED": "Serviced",
    "RETURN": "Return",
    "DAMAGE": "Damage",
  };
}

Widget _getContentForAllSelectedCategoryForServiceTech(
  String category,
  BuildContext context,
  String userName,
  String userId,
  String userPhone,
  String userRouteNumber,
  String userRegionId,
  String userRegion,
  String userDesignation,
  String userPhoto,
) {
  switch (category) {
    case "Facility":
      return IssueListScreen(
        userName: userName,
        userId: userId,
        userPhone: userPhone,
        userRouteNumber: userRouteNumber,
        userRegionId: userRegionId,
        userRegion: userRegion,
        userDesignation: userDesignation,
        userPhoto: userPhoto,
      );
    case "Sale":
      // return ComingSoonScreen();
      return SalesIssueListScreen(
        userId: userId,
        userName: userName,
        userPhone: userPhone,
        userRouteNumber: userRouteNumber,
        userRegionId: userRegionId,
        userRegion: userRegion,
        userDesignation: userDesignation,
        userPhoto: userPhoto,
      );
    default:
      return Padding(
        padding: const EdgeInsets.only(top: 80),
        child: Center(
            child: Text_Widget(
          text: "No Data Available",
          fontSize: 16,
          fontweight: wt700,
        )),
      );
  }
}

// class ServiceTechTabBodyScreenPickedUp extends StatelessWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//   String? selectedServiceSubCategory;
//   ServiceTechTabBodyScreenPickedUp({super.key,this.selectedServiceSubCategory,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto});
//
//   @override
//   Widget build(BuildContext context) {
//     final serTechPro = Provider.of<ServiceTechProvider>(context,listen: false);
//
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   if (selectedServiceSubCategory != null && selectedServiceSubCategory!.isNotEmpty) {
//     //     serTechPro.setCategoryForServiceTechCategory(selectedServiceSubCategory!);
//     //   }
//     // });
//
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body:Consumer<ServiceTechProvider>(
//           builder: (context,value,_) {
//             // String selectedCategory = value.selectedCategoryForServiceTech;
//             return SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 10,),
//                   ServiceTechTabBar2(
//                     firstCategory: 'Facility',
//                     secondCategory: 'Sale',
//                     selectedCategory: value.selectedCategoryForServiceTech,
//                     onCategorySelected: (category) async {
//                       final serviceRequestPro = Provider.of<Servicerequestcontrollers>(context, listen: false);
//                       final mainPro = Provider.of<MainProvider>(context, listen: false);
//                       value.setCategoryForServiceTechCategory(category);
//                       await serviceRequestPro.fetchAllServiceRequests(userRegionId, categoryToRequestStatus(mainPro.selectedServiceTechCategory),category.trim());
//                     },
//
//                   ),
//
//                   const SizedBox(height: 10,),
//                   _getContentForPickupSelectedCategoryForServiceTech(value.selectedCategoryForServiceTech,context, userId,
//                      userName,
//                      userPhone,
//                      userRouteNumber,
//                      userRegionId,
//                      userRegion,
//                      userDesignation,userPhoto),
//
//                 ],
//               ),
//             );
//           }
//       ),
//       resizeToAvoidBottomInset: false,
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//               return ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                   elevation: 5,
//                   backgroundColor: blue008E,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {
//                   print(userRegion+"Regionnnnn");
//                   mainPro.getRouteNumbers(userRegion); // Fetch
//
//                   mainPro.fetchServiceReports( userRouteNumber,'PICKED_UP',userRegion);
//                   // mainPro.fetchKeyServiceRequestCounts( widget.userRouteNumber,widget.userRegion);
//                   print("Service Report Button clicked");
//                   callNext(ServiceReportScreen(userRoute: userRouteNumber,status: 'PICKED_UP',userRegion:userRegion), context);
//
//                 },
//                 child: Container(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset("assets/images/report.png", scale: 4),
//                       const SizedBox(width: 5),
//                       Text(
//                         "Service Report",
//                         style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }

// Widget _getContentForPickupSelectedCategoryForServiceTech(String category,BuildContext context,  String userName,
// String userId,
// String userPhone,
// String userRouteNumber,
// String userRegionId,
// String userRegion,
// String userDesignation,
// String userPhoto,
//     ) {
//   switch (category) {
//     case "Facility":
//       return IssueListScreenPickedUp(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Sale":
//       return SalesIssueListScreenPickedUp(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto,);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
//
// class IssueListScreenPickedUp extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//
//   const IssueListScreenPickedUp({
//     super.key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   });
//
//   String formatDate(Timestamp timestamp) {
//     final date = timestamp.toDate();
//     return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//   }
//
//   @override
//   Widget build(BuildContext context) {
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Consumer<Servicerequestcontrollers>(
//       builder: (context, controller, child) {
//         if (controller.isLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (controller.error != null) {
//           return Center(child: Text("Error: ${controller.error}"));
//         }
//
//         if (controller.allServiceRequests.isEmpty) {
//           return const Center(child: Text("No Pickedup Service Requests"));
//         }
//
//         return ListView.builder(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemCount: controller.allServiceRequests.length,
//           // itemCount: controller.filteredPickedUpFacilityServiceRequests.length,
//           itemBuilder: (context, index) {
//             final request = controller.allServiceRequests[index];
//             // final request = controller.filteredPickedUpFacilityServiceRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap: () {
//                   controller.clearSerialNumber();
//                   if(request.requestStatus=="PICKED_UP"){
//                     callNext(ScanQrScreen(
//                       userId: userId,
//                       userName: userName,
//                       userPhone: userPhone,
//                       userRouteNumber: userRouteNumber,
//                       userRegionId: userRegionId,
//                       userRegion: userRegion,
//                       userDesignation: userDesignation,
//                       userPhoto: userPhoto,request: request,from:'Facility',),context,
//                     );
//                   }else{
//                     callNext(
//                     OtherBrandProductScreen(
//                           userId: userId,
//                           userName: userName,
//                           userPhone: userPhone,
//                           userRouteNumber: userRouteNumber,
//                           userRegionId: userRegionId,
//                           userRegion: userRegion,
//                           userDesignation: userDesignation,
//                           userPhoto: userPhoto),
//                       context,
//                     );
//
//
//                   }
//
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.3),
//                         spreadRadius: 2,
//                         blurRadius: 5,
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Top row with ID and status
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Expanded(
//                               child: Text_Widget(
//                                 text: request.serialNumber,
//                                 maxLine: 2,
//                                 textOverflow: TextOverflow.ellipsis,
//                                 fontSize: font16,
//                                 color: blue2C3F,
//                                 fontweight: wt600,
//                               ),
//                             ),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
//                                   decoration: BoxDecoration(
//                                     color: yellowFFCC00.withOpacity(0.06),
//                                     borderRadius: BorderRadius.circular(18),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                        Text_Widget(
//                                         text: 'Picked Up',
//                                         fontSize: 12,
//                                         fontweight: FontWeight.w400,
//                                         color: yellowFFCC00,
//                                       ),
//                                       sizedBoxWT3,
//                                       Image.asset(
//                                         "assets/images/pickupVan.png",
//                                         scale: 3.5,
//                                         color: yellowFFCC00,
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   formatDate(request.pickedupDate),
//                                   style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//
//                       // Details Row
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               height: 100,
//                               width: 100,
//                               decoration: BoxDecoration(
//                                border: Border.all(color: Colors.grey.shade100),
//                                 borderRadius: BorderRadius.circular(19),
//                                 image: DecorationImage(
//                                   image: request.serviceProductImage!=null
//                                       ? MemoryImage(request.serviceProductImage!)
//                                       : const AssetImage('assets/images/cooler.jpg')
//                                   as ImageProvider,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text_Widget(
//                                     text: request.complaintTitle,
//                                     color: blue8ED0,
//                                     fontweight: FontWeight.w600,
//                                     fontSize: 16,
//                                   ),
//                                   Text_Widget(
//                                     text: request.customerType,
//                                     color: Colors.black,
//                                     fontweight: FontWeight.w500,
//                                     fontSize: 10,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text_Widget(
//                                     text: request.complaintDetails,
//                                     fontSize: 12,
//                                     fontweight: wt400,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     formatDate(request.createdDate),
//                                     style: const TextStyle(color: Colors.grey, fontSize: 12),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(42),
//                             color: const Color.fromARGB(125, 244, 244, 245),
//                           ),
//                           padding:
//                           const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text_Widget(
//                                           text: request.customerName,
//                                           color: black0000,
//                                           fontweight: wt400,
//                                           fontSize: font10),
//                                       sizedBoxHT3,
//
//                                       Text_Widget(
//                                         text: request.customerPhone,
//                                         fontweight: wt400,
//                                         fontSize: font10,
//                                         color: grey5A5A,
//                                       ),
//                                     ],
//                                   ),
//                                   Consumer<ServiceTechProvider>(
//                                       builder: (context1,value1,child) {
//                                         return Expanded(
//                                           child: Row(
//                                             mainAxisAlignment: MainAxisAlignment.end,
//                                             children: [
//                                               InkWell(
//                                                 onTap: () {
//                                                   print('whatapp Button clicked');
//                                                   whatsappLaunch(number: request.customerPhone, message: '');
//                                                 },
//                                                 child: Image.asset(
//                                                   'assets/whatsAppButton.png',
//                                                   scale: 2.50,
//                                                 ),
//                                               ),
//                                               sizedBoxWT10,
//                                               InkWell(
//                                                 onTap: () {
//                                                   launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                                   print('call Button clicked');
//                                                 },
//                                                 child: Image.asset(
//                                                   'assets/callButton.png',
//                                                   scale: 2.30,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         );
//                                       }
//                                   ),
//                                 ],
//                               ),
//                               sizedBoxHT3,
//                               Row(
//                                 mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   // if(request.buildingno.isNotEmpty)
//                                   // SizedBox(
//                                   //   width:width/5,
//                                   //   child: Text_Widget(
//                                   //     text: request.buildingno,
//                                   //     fontweight: wt400,
//                                   //     fontSize: font10,
//                                   //     color: grey5A5A,
//                                   //   ),
//                                   // ),
//                                   SizedBox(
//                                     width:width/2,
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                             const SizedBox(width: 2,),
//                                             Text_Widget(
//                                               text: request.region,
//                                               fontweight: wt400,
//                                               fontSize: font10,
//                                               color: grey5454,
//                                             ),
//
//                                           ],
//                                         ),
//
//                                         Row(
//                                           children: [
//                                             Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                             const SizedBox(width: 2,),
//                                             Text_Widget(
//                                               text: request.routeno,
//                                               fontweight: wt400,
//                                               fontSize: font10,
//                                               color: grey5454,
//                                             ),
//
//                                           ],
//                                         ),
//                                         // Row(
//                                         //   children: [
//                                         //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                                         //     const SizedBox(width: 2,),
//                                         //     Text_Widget(
//                                         //       text: 'Rahman Ali',
//                                         //       fontweight: wt400,
//                                         //       fontSize: font10,
//                                         //       color: grey5454,
//                                         //     ),
//                                         //
//                                         //   ],
//                                         // ),
//
//                                       ],
//                                     ),
//                                   ),
//
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }

//
// class IssueCardPickedUp extends StatelessWidget {
//   final String status;
//   final String title;
//   final String subtitle;
//   final String image;
//
//   const IssueCardPickedUp({
//     required this.status,
//     required this.title,
//     required this.subtitle,
//     required this.image,
//   });
//   String formatDate(Timestamp timestamp) {
//     final date = timestamp.toDate();
//     return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//
//     return  Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredPickedUpFacilityServiceRequests.isEmpty) {
//             return const Center(child: Text("No Pickedup Service Requests"));
//           }
//         return Container(
//           decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(12),
//             boxShadow: [
//               BoxShadow(
//                 color: Colors.grey.withOpacity(0.3),
//                 spreadRadius: 2,
//                 blurRadius: 5,
//               ),
//             ],
//           ),
//           child:SizedBox(
//             height: MediaQuery.of(context).size.height,
//             child: ListView.builder(
//                 physics: const NeverScrollableScrollPhysics(),
//                 shrinkWrap: true,
//                 itemCount: controller.filteredPickedUpFacilityServiceRequests.length,
//                 itemBuilder: (context, index) {
//                   final request = controller.filteredPickedUpFacilityServiceRequests[index];
//                 return Column(
//                   crossAxisAlignment: CrossAxisAlignment.start,
//                   children: [
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text_Widget(
//                             text: request.serialNumber,
//                             fontSize: font16,
//                             color: blue2C3F,
//                             fontweight: wt600,),
//                           Column(
//                             children: [
//                               Container(
//                                 padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                                 decoration: BoxDecoration(
//                                   color:yellowFFCC00.withOpacity(0.06),
//                                   borderRadius: BorderRadius.circular(18),
//                                 ),
//                                 child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
//                                         color:  yellowFFCC00),
//                                     sizedBoxWT3,
//                                     Image.asset(image,scale: 3.5,color: yellowFFCC00,)
//                                   ],
//                                 ),
//                               ),
//                               const SizedBox(height: 4,),
//                               Text(
//                                 formatDate(request.pickedupDate),
//                                 style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                               ),
//                             ],
//                           )
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.all(8.0),
//                       child: Row(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Container(
//                             height: 100,
//                             width: 100,
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(19),
//                               image:  DecorationImage(
//                                 image: request.serviceProductImage!=null
//                                     ? MemoryImage(request.serviceProductImage!)
//                                     : const AssetImage('assets/images/cooler.jpg')
//                                 as ImageProvider,
//                                 fit: BoxFit.cover,
//                               ),
//                             ),
//                           ),
//                           SizedBox(width: 8),
//                           Expanded(
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text_Widget(
//                                   text: request.complaintTitle,
//                                   color: blue8ED0,
//                                   fontweight: FontWeight.w600,
//                                   fontSize: 16,
//                                 ),
//                                 Text_Widget(
//                                   text: request.customerType, // Adjust if needed
//                                   color: Colors.black,
//                                   fontweight: FontWeight.w500,
//                                   fontSize: 10,
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text_Widget(
//                                   text: request.complaintDetails,
//                                   fontSize: 12,
//                                   fontweight: wt400,
//                                 ),
//                                 SizedBox(height: 4),
//                                 Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Text(
//                                       formatDate(request.createdDate),
//                                       style: TextStyle(color: Colors.grey, fontSize: 12),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Padding(
//                       padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
//                       child: Consumer<SalesmenHomescreenProvider>(
//                           builder: (context1, value1, child) {
//                           return Container(
//                             decoration: BoxDecoration(
//                               borderRadius: BorderRadius.circular(12),
//                               color: const Color.fromARGB(125, 244, 244, 245),
//                             ),
//                             padding: const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//                             child: Column(
//                               crossAxisAlignment: CrossAxisAlignment.start,
//                               children: [
//                                 Text_Widget(
//                                   text: request.customerName,
//                                   color: black0000,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                 ),
//                                 sizedBoxHT3,
//                                 Row(
//                                   children: [
//                                     Column(
//                                       crossAxisAlignment: CrossAxisAlignment.start,
//                                       children: [
//                                         Text_Widget(
//                                           text: request.customerPhone,
//                                           fontweight: wt400,
//                                           fontSize: font10,
//                                           color: grey5A5A,
//                                         ),
//                                         Text_Widget(
//                                           text: request.customerId,
//                                           fontweight: wt400,
//                                           fontSize: font10,
//                                           color: grey5A5A,
//                                         ),
//                                       ],
//                                     ),
//                                     Expanded(
//                                       child: Row(
//                                         mainAxisAlignment: MainAxisAlignment.end,
//                                         children: [
//                                           InkWell(
//                                             onTap: () {
//                                               value1.launchGoogleMaps();
//                                               print('map Button clicked');
//                                             },
//                                             child: Image.asset(
//                                               'assets/mapButton.png',
//                                               scale: 2.9,
//                                             ),
//                                           ),
//                                           sizedBoxWT10,
//                                           InkWell(
//                                             onTap: () {
//                                               whatsappLaunch(number: request.customerPhone, message: '');
//                                               print('whatsapp Button clicked');
//                                             },
//                                             child: Image.asset(
//                                               'assets/whatsAppButton.png',
//                                               scale: 2.9,
//                                             ),
//                                           ),
//                                           sizedBoxWT10,
//                                           InkWell(
//                                             onTap: () {
//                                               launchUrl(Uri.parse("tel://${request.customerPhone}"));
//                                               print('call Button clicked');
//                                             },
//                                             child: Image.asset(
//                                               'assets/callButton.png',
//                                               scale: 2.67,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     ),
//                                   ],
//                                 ),
//                               ],
//                             ),
//                           );
//                         }
//                       ),
//                     ),
//                     Row(
//                       mainAxisAlignment: MainAxisAlignment.start,
//                       children: [
//                         Container(
//                           margin: const EdgeInsets.symmetric(horizontal: 6),
//                           padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(42),
//                             color: greyF4F5,
//                           ),
//                           child: Row(
//                             children: [
//                               const Icon(
//                                 Icons.corporate_fare_outlined,
//                                 color: black0000,
//                                 size: 14,
//                               ),
//                               const SizedBox(width: 2),
//                               Text_Widget(
//                                 text: request.floorno ?? '1025', // Use dynamic data
//                                 fontSize: font14,
//                                 fontweight: wt500,
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(42),
//                             color: greyF4F5,
//                           ),
//                           child: Row(
//                             children: [
//                               const ImageIcon(
//                                 AssetImage('assets/icons/stackIcon.png'),
//                                 color: black0000,
//                                 size: 14,
//                               ),
//                               const SizedBox(width: 2),
//                               Text_Widget(
//                                 text: request.routeno ?? '5', // Use dynamic data
//                                 fontSize: font14,
//                                 fontweight: wt500,
//                               ),
//                             ],
//                           ),
//                         ),
//                         Container(
//                           margin: const EdgeInsets.symmetric(horizontal: 6),
//                           padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(42),
//                             color: greyF4F5,
//                           ),
//                           child: Row(
//                             children: [
//                               const Icon(
//                                 Icons.bed_outlined,
//                                 color: black0000,
//                                 size: 16,
//                               ),
//                               const SizedBox(width: 2),
//                               Text_Widget(
//                                 text: request.buildingno ?? '200', // Use dynamic data
//                                 fontSize: font14,
//                                 fontweight: wt500,
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//
//                     sizedBoxHT10,
//                   ],
//                 );
//               }
//             ),
//           ),
//         );
//       }
//     );
//   }
// }
//
// class SalesIssueListScreenPickedUp extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//
//
//    const SalesIssueListScreenPickedUp({
//     super.key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//
//   });
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Consumer<Servicerequestcontrollers>(
//       builder: (context, controller, child) {
//         if (controller.isLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (controller.error != null) {
//           return Center(child: Text("Error: ${controller.error}"));
//         }
//
//         if (controller.allServiceRequests.isEmpty) {
//           return const Center(child: Text("No Pickedup Service Requests"));
//         }
//
//         return ListView.builder(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           itemCount: controller.allServiceRequests.length,
//           itemBuilder: (context, index) {
//             final request = controller.allServiceRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap: () {
//                  controller.clearSerialNumber();
//                   callNext(
//                     index == 0
//                         ? ScanQrScreen(
//                       userId: userId,
//                       userName: userName,
//                       userPhone: userPhone,
//                       userRouteNumber: userRouteNumber,
//                       userRegionId: userRegionId,
//                       userRegion: userRegion,
//                       userDesignation: userDesignation,
//                       userPhoto: userPhoto,request: request,from:'Sales')
//                         : OtherBrandProductScreen(
//                         userId: userId,
//                         userName: userName,
//                         userPhone: userPhone,
//                         userRouteNumber: userRouteNumber,
//                         userRegionId: userRegionId,
//                         userRegion: userRegion,
//                         userDesignation: userDesignation,
//                         userPhoto: userPhoto),
//                     context,
//                   );
//                 },
//                 child: Container(
//                   decoration: BoxDecoration(
//                     color: Colors.white,
//                     borderRadius: BorderRadius.circular(12),
//                     boxShadow: [
//                       BoxShadow(
//                         color: Colors.grey.withOpacity(0.3),
//                         spreadRadius: 2,
//                         blurRadius: 5,
//                       ),
//                     ],
//                   ),
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       // Top row with ID and status
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Text_Widget(
//                               text: request.serialNumber,
//                               fontSize: font16,
//                               color: blue2C3F,
//                               fontweight: wt600,
//                             ),
//                             Column(
//                               crossAxisAlignment: CrossAxisAlignment.end,
//                               children: [
//                                 Container(
//                                   padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
//                                   decoration: BoxDecoration(
//                                     color: yellowFFCC00.withOpacity(0.06),
//                                     borderRadius: BorderRadius.circular(18),
//                                   ),
//                                   child: Row(
//                                     children: [
//                                       Text_Widget(
//                                         text: 'Picked Up',
//                                         fontSize: 12,
//                                         fontweight: FontWeight.w400,
//                                         color: yellowFFCC00,
//                                       ),
//                                       sizedBoxWT3,
//                                       Image.asset(
//                                         "assets/images/pickupVan.png",
//                                         scale: 3.5,
//                                         color: yellowFFCC00,
//                                       )
//                                     ],
//                                   ),
//                                 ),
//                                 const SizedBox(height: 4),
//                                 Text(
//                                   formatDate(request.pickedupDate),
//                                   style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                                 ),
//                               ],
//                             )
//                           ],
//                         ),
//                       ),
//
//                       // Details Row
//                       Padding(
//                         padding: const EdgeInsets.all(8.0),
//                         child: Row(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Container(
//                               height: 100,
//                               width: 100,
//                               decoration: BoxDecoration(
//                                 borderRadius: BorderRadius.circular(19),
//                                 image: DecorationImage(
//                                   image: request.serviceProductImage!=null
//                                       ? MemoryImage(request.serviceProductImage!)
//                                       : const AssetImage('assets/images/cooler.jpg')
//                                   as ImageProvider,
//                                   fit: BoxFit.cover,
//                                 ),
//                               ),
//                             ),
//                             const SizedBox(width: 8),
//                             Expanded(
//                               child: Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text_Widget(
//                                     text: request.complaintTitle,
//                                     color: blue8ED0,
//                                     fontweight: FontWeight.w600,
//                                     fontSize: 16,
//                                   ),
//                                   Text_Widget(
//                                     text: request.customerType,
//                                     color: Colors.black,
//                                     fontweight: FontWeight.w500,
//                                     fontSize: 10,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text_Widget(
//                                     text: request.complaintDetails,
//                                     fontSize: 12,
//                                     fontweight: wt400,
//                                   ),
//                                   const SizedBox(height: 4),
//                                   Text(
//                                     formatDate(request.createdDate),
//                                     style: const TextStyle(color: Colors.grey, fontSize: 12),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ],
//                         ),
//                       ),
//                       Padding(
//                         padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//                         child: Container(
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(42),
//                             color: const Color.fromARGB(125, 244, 244, 245),
//                           ),
//                           padding:
//                           const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//                           child: Column(
//                             children: [
//                               Row(
//                                 children: [
//                                   Column(
//                                     crossAxisAlignment: CrossAxisAlignment.start,
//                                     children: [
//                                       Text_Widget(
//                                           text: request.customerName,
//                                           color: black0000,
//                                           fontweight: wt400,
//                                           fontSize: font10),
//                                       sizedBoxHT3,
//
//                                       Text_Widget(
//                                         text: request.customerPhone,
//                                         fontweight: wt400,
//                                         fontSize: font10,
//                                         color: grey5A5A,
//                                       ),
//                                     ],
//                                   ),
//                                   Consumer<ServiceTechProvider>(
//                                       builder: (context1,value1,child) {
//                                         return Expanded(
//                                           child: Row(
//                                             mainAxisAlignment: MainAxisAlignment.end,
//                                             children: [
//                                               InkWell(
//                                                 onTap: () {
//                                                   print('whatapp Button clicked');
//                                                   whatsappLaunch(number: request.customerPhone, message: '');
//                                                 },
//                                                 child: Image.asset(
//                                                   'assets/whatsAppButton.png',
//                                                   scale: 2.50,
//                                                 ),
//                                               ),
//                                               sizedBoxWT10,
//                                               InkWell(
//                                                 onTap: () {
//                                                   whatsappLaunch(number:request.customerPhone, message: '');
//                                                   print('call Button clicked');
//                                                 },
//                                                 child: Image.asset(
//                                                   'assets/callButton.png',
//                                                   scale: 2.30,
//                                                 ),
//                                               ),
//                                             ],
//                                           ),
//                                         );
//                                       }
//                                   ),
//                                 ],
//                               ),
//                               Row(mainAxisAlignment: MainAxisAlignment.start,
//                                 children: [
//                                   // SizedBox(
//                                   //   width:width/5,
//                                   //   child: Text_Widget(
//                                   //     text: request.buildingno,
//                                   //     fontweight: wt400,
//                                   //     fontSize: font10,
//                                   //     color: grey5A5A,
//                                   //   ),
//                                   // ),
//                                   sizedBoxHT3,
//                                   SizedBox(
//                                     width:width/2,
//                                     child: Row(
//                                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                       children: [
//                                         Row(
//                                           children: [
//                                             Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                             const SizedBox(width: 2,),
//                                             Text_Widget(
//                                               text: request.region,
//                                               fontweight: wt400,
//                                               fontSize: font10,
//                                               color: grey5454,
//                                             ),
//
//                                           ],
//                                         ),
//
//                                         Row(
//                                           children: [
//                                             Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                             const SizedBox(width: 2,),
//                                             Text_Widget(
//                                               text: request.routeno,
//                                               fontweight: wt400,
//                                               fontSize: font10,
//                                               color: grey5454,
//                                             ),
//
//                                           ],
//                                         ),
//                                         // Row(
//                                         //   children: [
//                                         //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                                         //     const SizedBox(width: 2,),
//                                         //     Text_Widget(
//                                         //       text: 'Rahman Ali',
//                                         //       fontweight: wt400,
//                                         //       fontSize: font10,
//                                         //       color: grey5454,
//                                         //     ),
//                                         //
//                                         //   ],
//                                         // ),
//
//                                       ],
//                                     ),
//                                   ),
//
//                                 ],
//                               ),
//                             ],
//                           ),
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
// class SalesIssueCardPickedUp extends StatelessWidget {
//   final String status;
//   final String title;
//   final String subtitle;
//   final String image;
//
//   const SalesIssueCardPickedUp({
//     required this.status,
//     required this.title,
//     required this.subtitle,
//     required this.image,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: 'RD20012304',
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:yellowFFCC00.withOpacity(0.06),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: status, fontSize: 12,fontweight: FontWeight.w400,
//                               color: yellowFFCC00),
//                           sizedBoxWT3,
//                           Image.asset(image,scale: 3.5,color: yellowFFCC00,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       '12-08-2024  12:40 PM',
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: const DecorationImage(
//                       image: AssetImage('assets/images/water.png'),
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(text: title, color: blue8ED0,fontweight: FontWeight.w600,
//                         fontSize: 16,),
//                       Text_Widget(text: subtitle, color: Colors.black,fontweight: FontWeight.w500, fontSize: 10,),
//                       const SizedBox(height: 4),
//                       Text_Widget(text: "I Received A Water Dispenser That Is Leaking, Causing Inconvenience.", fontSize: 12,fontweight: wt400,),
//                       const SizedBox(height: 4),
//                       const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Text(
//                             '12-08-2024   12:40 PM',
//                             style: TextStyle(color: Colors.grey, fontSize: 12),
//                           ),
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: 'Muhammed Faris kk',
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: '055 7483347 ',
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       value1.launchWhatsApp();
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       value1.launchPhoneDialer();
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class ServiceTechTabBodyScreenPending extends StatefulWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//    ServiceTechTabBodyScreenPending({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto});
//
//   @override
//   State<ServiceTechTabBodyScreenPending> createState() => _ServiceTechTabBodyScreenPendingState();
// }
//
// class _ServiceTechTabBodyScreenPendingState extends State<ServiceTechTabBodyScreenPending> {
//   @override
//   void initState() {
//     super.initState();
//     // Schedule fetch after the build phase
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchServicePendingRequests(widget.userRegionId!);
//     // });
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchServiceFacilityServiceRequests(widget.userRegionId!);
//     // });
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Consumer<ServiceTechProvider>(
//           builder: (context,value,_) {
//             String selectedCategory = value.selectedCategoryForServiceTech;
//             return SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 10,),
//                   ServiceTechTabBar2(
//                     firstCategory: 'Facility',
//                     secondCategory: 'Sale',
//                     selectedCategory: selectedCategory,
//                     onCategorySelected: (category) {
//                       value.setCategoryForServiceTechCategory(category);
//                     },
//
//                   ),
//
//                   const SizedBox(height: 10,),
//                   _getContentForPendingSelectedCategoryForServiceTech(selectedCategory,context, widget.userId,
//                      widget.userName,
//                      widget.userPhone,
//                      widget.userRouteNumber,
//                      widget.userRegionId,
//                      widget.userRegion,
//                      widget.userDesignation,widget.userPhoto),
//
//                 ],
//               ),
//             );
//           }
//       ),
//       resizeToAvoidBottomInset: false,
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//               return ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                   elevation: 5,
//                   backgroundColor: blue008E,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {
//                   print(widget.userRegion+"Regionnnnn");
//                   mainPro.getRouteNumbers(widget.userRegion); // Fetch
//
//                   mainPro.fetchServiceReports( widget.userRouteNumber,'SERVICE_PENDING',widget.userRegion);
//                   print("Service Report Button clicked");
//
//                   callNext(ServiceReportScreen(userRoute: widget.userRouteNumber,status: 'SERVICE_PENDING',userRegion:widget.userRegion), context);
//
//                 },
//                 child: Container(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset("assets/images/report.png", scale: 4),
//                       const SizedBox(width: 5),
//                       Text(
//                         "Service Report",
//                         style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }
//
// Widget _getContentForPendingSelectedCategoryForServiceTech(String category,BuildContext context, String userName,
// String userId,
// String userPhone,
// String userRouteNumber,
// String userRegionId,
// String userRegion,
// String userDesignation,
// String userPhoto) {
//   switch (category) {
//     case "Facility":
//       return IssueListScreenPending(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Sale":
//       return SalesIssueListScreenPending(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
//
//
// class IssueListScreenPending extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//
//   const IssueListScreenPending({
//     super.key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//       builder: (context, controller, child) {
//         if (controller.isLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (controller.error != null) {
//           return Center(child: Text('Error: ${controller.error}'));
//         }
//
//         if (controller.allServiceRequests.isEmpty) {
//           return const Center(child: Text('No Pending Service Requests'));
//         }
//
//         return ListView.builder(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//           itemCount: controller.allServiceRequests.length,
//
//           itemBuilder: (context, index) {
//             final request = controller.allServiceRequests[index];
//             return InkWell(
//               onTap: () => callNext(
//                 FacilityPendingServiceDetailsScreen(
//                   userId: userId,
//                   userName: userName,
//                   userPhone: userPhone,
//                   userRouteNumber: userRouteNumber,
//                   userRegionId: userRegionId,
//                   userRegion: userRegion,
//                   userDesignation: userDesignation,
//                   userPhoto: userPhoto,
//                   request: request,
//                 ),
//                 context,
//               ),
//               child: IssueCardPending(request: request),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
//
// class IssueCardPending extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//
//   const IssueCardPending({super.key,
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//             return Container(
//               margin: const EdgeInsets.only(bottom: 15),
//               decoration: BoxDecoration(
//                 color: Colors.white,
//                 borderRadius: BorderRadius.circular(12),
//                 boxShadow: [
//                   BoxShadow(
//                     color: Colors.grey.withOpacity(0.3),
//                     spreadRadius: 2,
//                     blurRadius: 5,
//                   ),
//                 ],
//               ),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.start,
//                 children: [
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                       children: [
//                         Expanded(
//                           child: Text_Widget(
//                             text: request.serialNumber,
//                             maxLine: 2,
//                             textOverflow: TextOverflow.ellipsis,
//                             fontSize: font16,
//                             color: blue2C3F,
//                             fontweight: wt600,),
//                         ),
//                         Column(
//                           children: [
//                             Container(
//                               padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                               decoration: BoxDecoration(
//                                 color:orange9501.withOpacity(0.06),
//                                 borderRadius: BorderRadius.circular(18),
//                               ),
//                               child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                                 children: [
//                                   const Text_Widget(text: 'SERVICE_PENDING', fontSize: 12,fontweight: FontWeight.w400,
//                                       color: orange9501),
//                                   sizedBoxWT3,
//                                   Image.asset('assets/images/avg_pace.png',scale: 3.5,)
//                                 ],
//                               ),
//                             ),
//                             const SizedBox(height: 4,),
//                             Text(
//                               formatDate(request.servicePendingDate),
//                               style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                             ),
//                           ],
//                         )
//                       ],
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.all(8.0),
//                     child: Row(
//                       crossAxisAlignment: CrossAxisAlignment.start,
//                       children: [
//                         Container(
//                           height: 100,
//                           width: 100,
//                           decoration: BoxDecoration(
//                             borderRadius: BorderRadius.circular(19),
//                             image: DecorationImage(
//                               image: request.serviceProductImage!=null
//                                   ? MemoryImage(request.serviceProductImage!)
//                                   : const AssetImage('assets/images/cooler.jpg')
//                               as ImageProvider,
//                               fit: BoxFit.cover,
//                             ),
//                           ),
//                         ),
//                         const SizedBox(width: 8),
//                         Expanded(
//                           child: Column(
//                             crossAxisAlignment: CrossAxisAlignment.start,
//                             children: [
//                               Text_Widget(
//                                 text: request.complaintTitle,
//                                 color: blue8ED0,
//                                 fontweight: FontWeight.w600,
//                                 fontSize: 16,
//                               ),
//                               Text_Widget(
//                                 text: request.customerType,
//                                 color: Colors.black,
//                                 fontweight: FontWeight.w500,
//                                 fontSize: 10,
//                               ),
//                               const SizedBox(height: 4),
//                               Text_Widget(
//                                 text: request.complaintDetails,
//                                 fontSize: 12,
//                                 fontweight: wt400,
//                               ),
//                               const SizedBox(height: 4),
//                               Text(
//                                 formatDate(request.createdDate),
//                                 style: const TextStyle(color: Colors.grey, fontSize: 12),
//                               ),
//                             ],
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//
//                   Align(
//                     alignment: Alignment.centerRight,
//                     child: Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
//                       width: width/1.5,
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(15),
//                         color: blueDBF3,
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                         children: [
//                           Image.asset("assets/images/pendingTime.png",scale: 3.5,),
//                           Container(
//                             padding: const EdgeInsets.symmetric(horizontal: 9,vertical: 4),
//                             decoration: BoxDecoration(
//                                 color: blue2C3F,
//                                 borderRadius: BorderRadius.circular(12)
//                             ),
//                             child: const Text_Widget(
//                               text: 'Update Service Date & Time',
//                               fontSize: 12,
//                               fontweight: FontWeight.w400,
//                               color: whiteFFFF,
//                             ),
//                           )
//                         ],
//                       ),
//                     ),
//                   ),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//                     child: Container(
//                       decoration: BoxDecoration(
//                         borderRadius: BorderRadius.circular(42),
//                         color: const Color.fromARGB(125, 244, 244, 245),
//                       ),
//                       padding:
//                       const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//                       child: Column(
//                         children: [
//                           Row(
//                             children: [
//                               Column(
//                                 crossAxisAlignment: CrossAxisAlignment.start,
//                                 children: [
//                                   Text_Widget(
//                                       text: request.customerName,
//                                       color: black0000,
//                                       fontweight: wt400,
//                                       fontSize: font10),
//                                   sizedBoxHT3,
//
//                                   Text_Widget(
//                                     text: request.customerPhone,
//                                     fontweight: wt400,
//                                     fontSize: font10,
//                                     color: grey5A5A,
//                                   ),
//                                 ],
//                               ),
//                               Consumer<ServiceTechProvider>(
//                                   builder: (context1,value1,child) {
//                                     return Expanded(
//                                       child: Row(
//                                         mainAxisAlignment: MainAxisAlignment.end,
//                                         children: [
//                                           InkWell(
//                                             onTap: () {
//                                               print('whatapp Button clicked');
//                                               whatsappLaunch(number: request.customerPhone, message: '');
//                                             },
//                                             child: Image.asset(
//                                               'assets/whatsAppButton.png',
//                                               scale: 2.50,
//                                             ),
//                                           ),
//                                           sizedBoxWT10,
//                                           InkWell(
//                                             onTap: () {
//                                               launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                               print('call Button clicked');
//                                             },
//                                             child: Image.asset(
//                                               'assets/callButton.png',
//                                               scale: 2.30,
//                                             ),
//                                           ),
//                                         ],
//                                       ),
//                                     );
//                                   }
//                               ),
//                             ],
//                           ),
//                           Row(mainAxisAlignment: MainAxisAlignment.start,
//                             children: [
//                               // SizedBox(
//                               //   width:width/5,
//                               //   child: Text_Widget(
//                               //     text: request.buildingno,
//                               //     fontweight: wt400,
//                               //     fontSize: font10,
//                               //     color: grey5A5A,
//                               //   ),
//                               // ),
//                               sizedBoxHT3,
//                               SizedBox(
//                                 width:width/2,
//                                 child: Row(
//                                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                                   children: [
//                                     Row(
//                                       children: [
//                                         Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                         const SizedBox(width: 2,),
//                                         Text_Widget(
//                                           text: request.region,
//                                           fontweight: wt400,
//                                           fontSize: font10,
//                                           color: grey5454,
//                                         ),
//
//                                       ],
//                                     ),
//
//                                     Row(
//                                       children: [
//                                         Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                         const SizedBox(width: 2,),
//                                         Text_Widget(
//                                           text: request.routeno,
//                                           fontweight: wt400,
//                                           fontSize: font10,
//                                           color: grey5454,
//                                         ),
//
//                                       ],
//                                     ),
//                                     // Row(
//                                     //   children: [
//                                     //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                                     //     const SizedBox(width: 2,),
//                                     //     Text_Widget(
//                                     //       text: 'Rahman Ali',
//                                     //       fontweight: wt400,
//                                     //       fontSize: font10,
//                                     //       color: grey5454,
//                                     //     ),
//                                     //
//                                     //   ],
//                                     // ),
//
//                                   ],
//                                 ),
//                               ),
//
//                             ],
//                           ),
//                         ],
//                       ),
//                     ),
//                   ),
//
//                   sizedBoxHT10,
//                 ],
//               ),
//             );
//           }
//
// }
//
// class SalesIssueListScreenPending extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//
//   const SalesIssueListScreenPending({
//     super.key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//       builder: (context, controller, child) {
//         if (controller.isLoading) {
//           return const Center(child: CircularProgressIndicator());
//         }
//
//         if (controller.error != null) {
//           return Center(child: Text('Error: ${controller.error}'));
//         }
//
//         if (controller.allServiceRequests.isEmpty) {
//           return const Center(child: Text('No Pending Service Requests'));
//         }
//
//         return ListView.builder(
//           physics: const NeverScrollableScrollPhysics(),
//           shrinkWrap: true,
//           padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//           itemCount: controller.allServiceRequests.length,
//           itemBuilder: (context, index) {
//             final request = controller.allServiceRequests[index];
//
//             return InkWell(
//               onTap: () => callNext(
//                 SalesPendingServiceDetailsScreen(
//                   userId: userId,
//                   userName: userName,
//                   userPhone: userPhone,
//                   userRouteNumber: userRouteNumber,
//                   userRegionId: userRegionId,
//                   userRegion: userRegion,
//                   userDesignation: userDesignation,
//                   userPhoto: userPhoto,request: request,
//                 ),
//                 context,
//               ),
//               child: SalesIssueCardPending(request: request),
//             );
//           },
//         );
//       },
//     );
//   }
// }
//
// class SalesIssueCardPending extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//   const SalesIssueCardPending({
//     required this.request,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:orange9501.withOpacity(0.06),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'SERVICE_PENDING', fontSize: 12,fontweight: FontWeight.w400,
//                               color: orange9501),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/avg_pace.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//     formatDate(request.servicePendingDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image:  DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//           Align(
//             alignment: Alignment.centerRight,
//             child: Container(
//               padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
//               width: width/1.5,
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(15),
//                 color: blueDBF3,
//               ),
//               child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Image.asset("assets/images/pendingTime.png",scale: 3.5,),
//                   Container(
//                     padding: const EdgeInsets.symmetric(horizontal: 9,vertical: 4),
//                     decoration: BoxDecoration(
//                         color: blue2C3F,
//                         borderRadius: BorderRadius.circular(12)
//                     ),
//                     child: const Text_Widget(
//                       text: 'Update Service Date & Time',
//                       fontSize: 12,
//                       fontweight: FontWeight.w400,
//                       color: whiteFFFF,
//                     ),
//                   )
//                 ],
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number: request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: request.buildingno,
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.floorno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.routeno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class ServiceTechTabBodyScreenInProgress extends StatefulWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//    ServiceTechTabBodyScreenInProgress({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto});
//
//   @override
//   State<ServiceTechTabBodyScreenInProgress> createState() => _ServiceTechTabBodyScreenInProgressState();
// }
//
// class _ServiceTechTabBodyScreenInProgressState extends State<ServiceTechTabBodyScreenInProgress> {
//   @override
//   void initState() {
//     super.initState();
//     // Schedule fetch after the build phase
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchInProgressServiceRequests(widget.userRouteNumber!);
//     // });
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchInProgressFacilityServiceRequests(widget.userRouteNumber!);
//     // });
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Consumer<ServiceTechProvider>(
//           builder: (context,value,_) {
//             String selectedCategory = value.selectedCategoryForServiceTech;
//             return SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 10,),
//                   ServiceTechTabBar2(
//                     firstCategory: 'Facility',
//                     secondCategory: 'Sale',
//                     selectedCategory: selectedCategory,
//                     onCategorySelected: (category) {
//                       value.setCategoryForServiceTechCategory(category);
//                     },
//
//                   ),
//
//                   const SizedBox(height: 10,),
//                   _getContentForInProgressSelectedCategoryForServiceTech(selectedCategory,context, widget.userId,
//                      widget.userName,
//                      widget.userPhone,
//                      widget.userRouteNumber,
//                      widget.userRegionId,
//                      widget.userRegion,  widget.userDesignation,widget.userPhoto),
//
//                 ],
//               ),
//             );
//           }
//       ),
//       resizeToAvoidBottomInset: false,
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//               return ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                   elevation: 5,
//                   backgroundColor: blue008E,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {
//                   print(widget.userRegion+"Regionnnnn");
//                   mainPro.getRouteNumbers(widget.userRegion); // Fetch
//
//                   mainPro.fetchServiceReports( widget.userRouteNumber,'IN_PROGRESS',widget.userRegion);
//                   print("Service Report Button clicked");
//
//                   callNext(ServiceReportScreen(userRoute: widget.userRouteNumber,status: 'IN_PROGRESS',userRegion:widget.userRegion), context);
//
//                 },
//                 child: Container(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset("assets/images/report.png", scale: 4),
//                       const SizedBox(width: 5),
//                       Text(
//                         "Service Report",
//                         style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }
//
// Widget _getContentForInProgressSelectedCategoryForServiceTech(String category,BuildContext context,  String userName,
// String userId,
// String userPhone,
// String userRouteNumber,
// String userRegionId,
// String userRegion,
// String userDesignation,
// String userPhoto) {
//   switch (category) {
//     case "Facility":
//       return IssueListScreenInProgress(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Sale":
//       return SalesIssueListScreenInProgress(userId: userId,
//         userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
//
// class IssueListScreenInProgress extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//   // final List<Map<String, dynamic>> issues = [
//   //   {'status': 'In Progress', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/loading.png"},
//   //   {'status': 'In Progress', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/loading.png"},
//   // ];
//    IssueListScreenInProgress({
//     super.key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.allServiceRequests.isEmpty) {
//             return const Center(child: Text("No In progress Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.allServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.allServiceRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap: (){
//                   callNext(FacilityInProgressServiceDetailsScreen(userId: userId,
//                     userName: userName,
//                     userPhone: userPhone,
//                     userRouteNumber: userRouteNumber,
//                     userRegionId: userRegionId,
//                     userRegion: userRegion,
//                     userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//                 },
//                 child: IssueCardInProgress(
//                  request:request  // Correct key
//                 ),
//               ),
//             );
//           },
//         );
//       }
//     );
//
//
//   }
// }
//
// class IssueCardInProgress extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//   const IssueCardInProgress({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     String formattedDate = '';
//     String formattedTime = '';
//
//     if (request.serviceDate is Timestamp) {
//       final DateTime estimatedTime = (request.serviceDate as Timestamp).toDate();
//       formattedDate = DateFormat("dd-MM-yyyy").format(estimatedTime);
//       formattedTime = DateFormat("hh:mm a").format(estimatedTime);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Expanded(
//                   child: Text_Widget(
//                     text: request.serialNumber,
//                     maxLine: 2,
//                     textOverflow: TextOverflow.ellipsis,
//                     fontSize: font16,
//                     color: blue2C3F,
//                     fontweight: wt600,),
//                 ),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:redDE6E6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           const Text_Widget(text: 'In Progress', fontSize: 12,fontweight: FontWeight.w400,
//                               color: yellowF395),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/loading.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.inProgressDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//
//
//           Align(
//             alignment: Alignment.centerRight,
//             child: InkWell(
//               onTap: (){
//                 dateTimeUpdateAlertDialog(context,'IN_PROGRESS',request.serialNumber);
//               },
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
//                 width: width/1.5,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   color: blueDBF3,
//                 ),
//                 child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                      SizedBox(child: Row(
//                       children: [
//                         Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
//                         Text_Widget(text: formattedDate, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                       ],
//                     )),
//                     SizedBox(child: Row(
//                       children: [
//                         Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
//                         const SizedBox(width: 3,),
//                          Text_Widget(text: formattedTime, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                       ],
//                     )),
//                     Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
//                         decoration: BoxDecoration(
//                           color: blue2C3F,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child:const Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
//                     )
//
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number: request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       // SizedBox(
//                       //   width:width/5,
//                       //   child: Text_Widget(
//                       //     text: request.buildingno,
//                       //     fontweight: wt400,
//                       //     fontSize: font10,
//                       //     color: grey5A5A,
//                       //   ),
//                       // ),
//                       sizedBoxHT3,
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.region,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.routeno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class SalesIssueListScreenInProgress extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'In Progress', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/loading.png"},
//     {'status': 'In Progress', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/loading.png"},
//   ];
//    SalesIssueListScreenInProgress({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   }) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredInProgressServiceRequests.isEmpty) {
//             return const Center(child: Text("No In progress Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredInProgressServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredInProgressServiceRequests[index];
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//                 child: InkWell(
//                   onTap: (){
//                     callNext(FacilityInProgressServiceDetailsScreen(userId: userId,
//                         userName: userName,
//                         userPhone: userPhone,
//                         userRouteNumber: userRouteNumber,
//                         userRegionId: userRegionId,
//                         userRegion: userRegion,
//                         userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//                   },
//                   child: IssueCardInProgress(
//                       request:request  // Correct key
//                   ),
//                 ),
//               );
//             },
//           );
//         }
//     );
//
//
//   }
// }
// class SalesIssueCardInProgress extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//   const SalesIssueCardInProgress({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     String formattedDate = '';
//     String formattedTime = '';
//
//     if (request.serviceDate is Timestamp) {
//       final DateTime estimatedTime = (request.serviceDate as Timestamp).toDate();
//       formattedDate = DateFormat("dd-MM-yyyy").format(estimatedTime);
//       formattedTime = DateFormat("hh:mm a").format(estimatedTime);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:redDE6E6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'In Progress', fontSize: 12,fontweight: FontWeight.w400,
//                               color: yellowF395),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/loading.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.inProgressDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image:  DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//
//
//
//           Align(
//             alignment: Alignment.centerRight,
//             child: InkWell(
//               onTap: (){
//                 dateTimeUpdateAlertDialog(context,'IN_PROGRESS',request.serialNumber);
//               },
//               child: Container(
//                 padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
//                 width: width/1.5,
//                 decoration: BoxDecoration(
//                   borderRadius: BorderRadius.circular(15),
//                   color: blueDBF3,
//                 ),
//                 child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                      SizedBox(child: Row(
//                       children: [
//                         Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
//                         Text_Widget(text: formattedDate, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                       ],
//                     )),
//                     SizedBox(child: Row(
//                       children: [
//                         Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
//                         const SizedBox(width: 3,),
//                          Text_Widget(text: formattedTime, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                       ],
//                     )),
//                     Container(
//                         padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
//                         decoration: BoxDecoration(
//                           color: blue2C3F,
//                           borderRadius: BorderRadius.circular(12),
//                         ),
//                         child:const Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
//                     )
//
//                   ],
//                 ),
//               ),
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number: request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: request.buildingno,
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.floorno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.routeno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
//
// class ServiceTechTabBodyScreenInPostponed extends StatefulWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//    ServiceTechTabBodyScreenInPostponed({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto});
//
//   @override
//   State<ServiceTechTabBodyScreenInPostponed> createState() => _ServiceTechTabBodyScreenInPostponedState();
// }
//
// class _ServiceTechTabBodyScreenInPostponedState extends State<ServiceTechTabBodyScreenInPostponed> {
//   @override
//   void initState() {
//     super.initState();
//     // Schedule fetch after the build phase
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchPostponedServiceRequests(widget.userRouteNumber!);
//     // });
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchPostponedFacilityServiceRequests(widget.userRouteNumber!);
//     // });
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Consumer<ServiceTechProvider>(
//           builder: (context,value,_) {
//             String selectedCategory = value.selectedCategoryForServiceTech;
//             return SingleChildScrollView(
//               child: Column(
//                 children: [
//                   const SizedBox(height: 10,),
//                   ServiceTechTabBar2(
//                     firstCategory: 'Facility',
//                     secondCategory: 'Sale',
//                     selectedCategory: selectedCategory,
//                     onCategorySelected: (category) {
//                       value.setCategoryForServiceTechCategory(category);
//                     },
//
//                   ),
//
//                   const SizedBox(height: 10,),
//                   _getContentForInPostponedSelectedCategoryForServiceTech(selectedCategory,context, widget.userId,  widget.userName,
//                      widget.userPhone,
//                      widget.userRouteNumber,
//                      widget.userRegionId,
//                      widget.userRegion,
//                      widget.userDesignation,widget.userPhoto),
//
//                 ],
//               ),
//             );
//           }
//       ),
//       resizeToAvoidBottomInset: false,
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//               return ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                   elevation: 5,
//                   backgroundColor: blue008E,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {
//                   print(widget.userRegion+"Regionnnnn");
//                   mainPro.getRouteNumbers(widget.userRegion); // Fetch
//
//                   mainPro.fetchServiceReports( widget.userRouteNumber,'POSTPONED',widget.userRegion);
//                   print("Service Report Button clicked");
//
//                   callNext(ServiceReportScreen(userRoute: widget.userRouteNumber,status: 'POSTPONED',userRegion:widget.userRegion), context);
//
//                 },
//                 child: Container(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset("assets/images/report.png", scale: 4),
//                       const SizedBox(width: 5),
//                       Text(
//                         "Service Report",
//                         style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }
//
// Widget _getContentForInPostponedSelectedCategoryForServiceTech(String category,BuildContext context,  String userName,
// String userId,
// String userPhone,
// String userRouteNumber,
// String userRegionId,
// String userRegion,
// String userDesignation,
// String userPhoto
//     ) {
//   switch (category) {
//     case "Facility":
//       return IssueListScreenInPostponed(userId: userId,
// userName: userName,
// userPhone: userPhone,
// userRouteNumber: userRouteNumber,
// userRegionId: userRegionId,
// userRegion: userRegion,
// userDesignation: userDesignation,userPhoto: userPhoto);
//     case "Sale":
//       return SalesIssueListScreenInPostponed(userId: userId,
// userName: userName,
// userPhone: userPhone,
// userRouteNumber: userRouteNumber,
// userRegionId: userRegionId,
// userRegion: userRegion,
// userDesignation: userDesignation,userPhoto: userPhoto);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
//
// class IssueListScreenInPostponed extends StatelessWidget {
// final String userName;
// final String userId;
// final String userPhone;
// final String userRouteNumber;
// final String userRegionId;
// final String userRegion;
// final String userDesignation;
// final String userPhoto;
//   // final List<Map<String, dynamic>> issues = [
//   //   {'status': 'Postponed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/postponedTime.png"},
//   //   {'status': 'Postponed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/postponedTime.png"},
//   // ];
//  const IssueListScreenInPostponed({
// super.key,
// required this.userName,
// required this.userId,
// required this.userPhone,
// required this.userRouteNumber,
// required this.userRegionId,
// required this.userRegion,
// required this.userDesignation,
// required this.userPhoto,
// });
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.allServiceRequests.isEmpty) {
//             return const Center(child: Text("No Postponed Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.allServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.allServiceRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap:(){
//                   callNext(FacilityPostponedServiceDetailsScreen(userId: userId,
//                   userName: userName,
//         userPhone: userPhone,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userRegion: userRegion,
//         userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//                 },
//                 child: IssueCardInPostponed(
//                     request:request
//                 ),
//               ),
//             );
//           },
//         );
//       }
//     );
//
//
//   }
// }
//
// class IssueCardInPostponed extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//
//   const IssueCardInPostponed({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     String formattedDate = '';
//     String formattedTime = '';
//
//     if (request.serviceDate is Timestamp) {
//       final DateTime estimatedTime = (request.serviceDate as Timestamp).toDate();
//       formattedDate = DateFormat("dd-MM-yyyy").format(estimatedTime);
//       formattedTime = DateFormat("hh:mm a").format(estimatedTime);
//     }
//
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text:request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:orange9501.withOpacity(0.06),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'Postponed', fontSize: 12,fontweight: FontWeight.w400,
//                               color: orange9501),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/postponedTime.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.postponedDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Container(
//                 width: width,
//                 margin: const EdgeInsets.symmetric(horizontal: 13),
//                 padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 6),
//                 decoration: BoxDecoration(
//                     color: whiteF4F5,
//                     borderRadius: BorderRadius.circular(42)
//                 ),
//                 child: const Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text_Widget(
//                     text: 'Awaiting required spare parts or materials.',
//                     fontSize: 12,
//                     fontweight: FontWeight.w400,
//                     color: yellowF395,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10,),
//               InkWell(
//                 onTap:(){
//                   dateTimeUpdateAlertDialog(context,'POSTPONED',request.serialNumber);
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
//                   width: width/1.5,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     color: blueDBF3,
//                   ),
//                   child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                        SizedBox(child: Row(
//                         children: [
//                           Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
//                           Text_Widget(text: formattedDate, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                         ],
//                       )),
//                       SizedBox(child: Row(
//                         children: [
//                           Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
//                           const SizedBox(width: 3,),
//                            Text_Widget(text:formattedTime, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                         ],
//                       )),
//                       Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
//                           decoration: BoxDecoration(
//                             color: blue2C3F,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child:const Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
//                       )
//
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 3,),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number: request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       // SizedBox(
//                       //   width:width/5,
//                       //   child: Text_Widget(
//                       //     text: request.buildingno,
//                       //     fontweight: wt400,
//                       //     fontSize: font10,
//                       //     color: grey5A5A,
//                       //   ),
//                       // ),
//                       sizedBoxHT3,
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.floorno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.routeno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class SalesIssueListScreenInPostponed extends StatelessWidget {
// final String userName;
// final String userId;
// final String userPhone;
// final String userRouteNumber;
// final String userRegionId;
// final String userRegion;
// final String userDesignation;
// final String userPhoto;
//
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Postponed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/postponedTime.png"},
//     {'status': 'Postponed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/postponedTime.png"},
//   ];
//  SalesIssueListScreenInPostponed({
// Key? key,
// required this.userName,
// required this.userId,
// required this.userPhone,
// required this.userRouteNumber,
// required this.userRegionId,
// required this.userRegion,
// required this.userDesignation,
// required this.userPhoto,
// }) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredPostponedServiceRequests.isEmpty) {
//             return const Center(child: Text("No Postponed Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredPostponedServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredPostponedServiceRequests[index];
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//                 child: InkWell(
//                   onTap:(){
//                     callNext(FacilityPostponedServiceDetailsScreen(userId: userId,
//                         userName: userName,
//                         userPhone: userPhone,
//                         userRouteNumber: userRouteNumber,
//                         userRegionId: userRegionId,
//                         userRegion: userRegion,
//                         userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//                   },
//                   child: IssueCardInPostponed(
//                       request:request
//                   ),
//                 ),
//               );
//             },
//           );
//         }
//     );
//
//
//   }
// }
// class SalesIssueCardInPostponed extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//
//   const SalesIssueCardInPostponed({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     String formattedDate = '';
//     String formattedTime = '';
//
//     if (request.serviceDate is Timestamp) {
//       final DateTime estimatedTime = (request.serviceDate as Timestamp).toDate();
//       formattedDate = DateFormat("dd-MM-yyyy").format(estimatedTime);
//       formattedTime = DateFormat("hh:mm a").format(estimatedTime);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text:request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:orange9501.withOpacity(0.06),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'Postponed', fontSize: 12,fontweight: FontWeight.w400,
//                               color: orange9501),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/postponedTime.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.postponedDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.end,
//             mainAxisAlignment: MainAxisAlignment.start,
//             children: [
//               Container(
//                 width: width,
//                 margin: const EdgeInsets.symmetric(horizontal: 13),
//                 padding: const EdgeInsets.symmetric(vertical: 5,horizontal: 6),
//                 decoration: BoxDecoration(
//                     color: whiteF4F5,
//                     borderRadius: BorderRadius.circular(42)
//                 ),
//                 child: const Align(
//                   alignment: Alignment.centerLeft,
//                   child: Text_Widget(
//                     text: 'Awaiting required spare parts or materials.',
//                     fontSize: 12,
//                     fontweight: FontWeight.w400,
//                     color: yellowF395,
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 10,),
//               InkWell(
//                 onTap:(){
//                   dateTimeUpdateAlertDialog(context,'POSTPONED',request.serialNumber);
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 5),
//                   width: width/1.5,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(15),
//                     color: blueDBF3,
//                   ),
//                   child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                        SizedBox(child: Row(
//                         children: [
//                           Icon(Icons.calendar_month_outlined,color: black1111,size: 20,),
//                           Text_Widget(text: formattedDate, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                         ],
//                       )),
//                       SizedBox(child: Row(
//                         children: [
//                           Image.asset("assets/images/pendingTime.png",scale: 3.5,color: black1111,),
//                           const SizedBox(width: 3,),
//                            Text_Widget(text: formattedTime, fontSize: 10,fontweight: FontWeight.w400,color: black1111,)
//                         ],
//                       )),
//                       Container(
//                           padding: const EdgeInsets.symmetric(horizontal: 12,vertical: 5),
//                           decoration: BoxDecoration(
//                             color: blue2C3F,
//                             borderRadius: BorderRadius.circular(12),
//                           ),
//                           child:const Center(child: Text_Widget(text: "Edit", fontSize: 10,fontweight: FontWeight.w400,color: whiteFFFF,))
//                       )
//
//                     ],
//                   ),
//                 ),
//               ),
//               const SizedBox(height: 3,),
//             ],
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number: request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: request.buildingno,
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.floorno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: request.routeno,
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
//
// class ServiceTechTabBodyScreenInServiced extends StatefulWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//
//    ServiceTechTabBodyScreenInServiced({super.key,required this.userName,required this.userId,required this.userPhone,required this.userRouteNumber,
//    required this.userRegionId,required this.userDesignation,required this.userRegion,required this.userPhoto
//    });
//
//   @override
//   State<ServiceTechTabBodyScreenInServiced> createState() => _ServiceTechTabBodyScreenInServicedState();
// }
//
// class _ServiceTechTabBodyScreenInServicedState extends State<ServiceTechTabBodyScreenInServiced> {
//   @override
//   void initState() {
//     super.initState();
//     // Schedule fetch after the build phase
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchServicedRequests(widget.userRouteNumber!);
//     // });
//     // WidgetsBinding.instance.addPostFrameCallback((_) {
//     //   Provider.of<Servicerequestcontrollers>(context, listen: false)
//     //       .fetchServicedFacilityServiceRequests(widget.userRouteNumber!);
//     // });
//   }
//   @override
//   Widget build(BuildContext context) {
//     var height = MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return Scaffold(
//       backgroundColor: whiteF4F4,
//       body: SingleChildScrollView(
//         child: Consumer<ServiceTechProvider>(
//           builder: (context, value, _) {
//             String selectedCategory = value.selectedCategoryForServiceTech;
//             return Column(
//               children: [
//                 const SizedBox(height: 10),
//                 ServiceTechTabBar2(
//                   firstCategory: 'Facility',
//                   secondCategory: 'Sale',
//                   selectedCategory: selectedCategory,
//                   onCategorySelected: (category) {
//                     value.setCategoryForServiceTechCategory(category);
//                   },
//                 ),
//                 const SizedBox(height: 10),
//                 _getContentForServicedSelectedCategoryForServiceTech(
//                   selectedCategory,
//                   context,
//                   widget.userName,
//                   widget.userId,
//                   widget.userPhone,
//                   widget.userRouteNumber,
//                   widget.userRegionId,
//                   widget.userRegion,
//                   widget.userDesignation,
//                   widget.userPhoto,
//                 ),
//               ],
//             );
//           },
//         ),
//       ),
//       resizeToAvoidBottomInset: true, // Set to true to adjust for keyboard
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//             return ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                 elevation: 5,
//                 backgroundColor: blue008E,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onPressed: () {
//                 print(widget.userRegion + "Regionnnnn");
//                 mainPro.getRouteNumbers(widget.userRegion);
//                 mainPro.fetchServiceReports(
//                     widget.userRouteNumber, 'SERVICED', widget.userRegion);
//                 print("Service Report Button clicked");
//                 callNext(
//                   ServiceReportScreen(
//                     userRoute: widget.userRouteNumber,
//                     status: 'SERVICED',
//                     userRegion: widget.userRegion,
//                   ),
//                   context,
//                 );
//               },
//               child: Container(
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Image.asset("assets/images/report.png", scale: 4),
//                     const SizedBox(width: 5),
//                     Text(
//                       "Service Report",
//                       style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }
//
// Widget _getContentForServicedSelectedCategoryForServiceTech(String category,BuildContext context,String userName,
//     String userId,
//     String userPhone,
//     String userRouteNumber,
//     String userRegionId,
//     String userRegion,
//     String userDesignation,
//     String userPhoto) {
//   switch (category) {
//     case "Facility":
//       return IssueListScreenInServiced(userName: userName,userId: userId,userPhoto: userPhoto,userRegion: userRegion,userPhone: userPhone,
//           userDesignation: userDesignation,userRegionId: userRegionId,userRouteNumber: userRouteNumber,);
//     case "Sale":
//       return SalesIssueListScreenInServiced(userName: userName,userId: userId,userPhoto: userPhoto,userRegion: userRegion,userPhone: userPhone,
//         userDesignation: userDesignation,userRegionId: userRegionId,userRouteNumber: userRouteNumber,);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
//
//
// class IssueListScreenInServiced extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//   // final List<Map<String, dynamic>> issues = [
//   //   {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   //   {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   // ];
//   const IssueListScreenInServiced({
//     super.key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.allServiceRequests.isEmpty) {
//             return const Center(child: Text("No  Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.allServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.allServiceRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap:(){
//                   callNext(FacilityServicedServiceDetailsScreen(
//                       userId: userId,
//                       userName: userName,
//                       userPhone: userPhone,
//                       userRouteNumber: userRouteNumber,
//                       userRegionId: userRegionId,
//                       userRegion: userRegion,
//                       userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//
//                 },
//                 child: IssueCardInServiced(
//                  request:request  // Correct key
//                 ),
//               ),
//             );
//           },
//         );
//       }
//     );
//
//
//   }
// }
//
// class IssueCardInServiced extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//    IssueCardInServiced({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:greenFCE6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'Serviced', fontSize: 12,fontweight: FontWeight.w400,
//                               color: greenA140),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/power-service.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.serviceDateTime),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number:request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class SalesIssueListScreenInServiced extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//   // final List<Map<String, dynamic>> issues = [
//   //   {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   //   {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   // ];
//   const SalesIssueListScreenInServiced({
//     super.key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   });
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.allServiceRequests.isEmpty) {
//             return const Center(child: Text("No  Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.allServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.allServiceRequests[index];
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//                 child: InkWell(
//                   onTap:(){
//                     callNext(SalesServicedServiceDetailsScreen(
//                         userId: userId,
//                         userName: userName,
//                         userPhone: userPhone,
//                         userRouteNumber: userRouteNumber,
//                         userRegionId: userRegionId,
//                         userRegion: userRegion,
//                         userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//
//                   },
//                   child: SalesIssueCardInServiced(
//                       request:request  // Correct key
//                   ),
//                 ),
//               );
//             },
//           );
//         }
//     );
//
//
//   }
// }
//
// class SalesIssueCardInServiced extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//
//   const SalesIssueCardInServiced({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:greenFCE6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'Serviced', fontSize: 12,fontweight: FontWeight.w400,
//                               color: greenA140),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/power-service.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.serviceDateTime),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number:request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class ServiceTechTabBodyScreenInReturned extends StatefulWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//
//   ServiceTechTabBodyScreenInReturned({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   }) : super(key: key);
//
//   @override
//   State<ServiceTechTabBodyScreenInReturned> createState() => _ServiceTechTabBodyScreenInReturnedState();
// }
//
// class _ServiceTechTabBodyScreenInReturnedState extends State<ServiceTechTabBodyScreenInReturned> {
//   @override
//   void initState() {
//     super.initState();
//     // Schedule fetch after the build phase
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<Servicerequestcontrollers>(context, listen: false)
//           .fetchReturnRequests(widget.userRouteNumber!);
//     });
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<Servicerequestcontrollers>(context, listen: false)
//           .fetchReturnedFacilityServiceRequests(widget.userRouteNumber!);
//     });
//   }
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Consumer<ServiceTechProvider>(
//           builder: (context,value,_) {
//             String selectedCategory = value.selectedCategoryForServiceTech;
//             return Column(
//               children: [
//                 const SizedBox(height: 10,),
//                 ServiceTechTabBar2(
//                   firstCategory: 'Facility',
//                   secondCategory: 'Sale',
//                   selectedCategory: selectedCategory,
//                   onCategorySelected: (category) {
//                     value.setCategoryForServiceTechCategory(category);
//                   },
//
//                 ),
//
//                 const SizedBox(height: 10,),
//                 _getContentForReturnedSelectedCategoryForServiceTech(selectedCategory,context, widget.userName,
//                      widget.userId,
//                      widget.userPhone,
//                      widget.userRouteNumber,
//                      widget.userRegionId,
//                      widget.userRegion,
//                      widget.userDesignation,
//                      widget.userPhoto),
//
//               ],
//             );
//           }
//       ),
//       resizeToAvoidBottomInset: true,
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//               return ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                   elevation: 5,
//                   backgroundColor: blue008E,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {
//                   print(widget.userRegion+"Regionnnnn");
//                   mainPro.getRouteNumbers(widget.userRegion); // Fetch
//
//                   mainPro.fetchServiceReports( widget.userRouteNumber,'RETURNED_FROM_STORE',widget.userRegion);
//                   print("Service Report Button clicked");
//                   callNext(ServiceReportScreen(userRoute: widget.userRouteNumber,status: 'RETURNED_FROM_STORE',userRegion:widget.userRegion), context);
//
//                 },
//                 child: Container(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset("assets/images/report.png", scale: 4),
//                       const SizedBox(width: 5),
//                       Text(
//                         "Service Report",
//                         style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }
//
// Widget _getContentForReturnedSelectedCategoryForServiceTech(String category,BuildContext context,String userName,
// String userId,
// String userPhone,
// String userRouteNumber,
// String userRegionId,
// String userRegion,
// String userDesignation,
// String userPhoto,) {
//   switch (category) {
//     case "Facility":
//       return IssueListScreenInReturned(userName: userName,userId: userId,userPhoto: userPhoto,userRegion: userRegion,userPhone: userPhone,
//         userDesignation: userDesignation,userRegionId: userRegionId,userRouteNumber: userRouteNumber,);
//     case "Sale":
//       return SalesIssueListScreenInReturned(userName: userName,userId: userId,userPhoto: userPhoto,userRegion: userRegion,userPhone: userPhone,
//         userDesignation: userDesignation,userRegionId: userRegionId,userRouteNumber: userRouteNumber,);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
//
//
// class IssueListScreenInReturned extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   ];
//   IssueListScreenInReturned({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//
//   }) : super(key: key);
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredReturnedFacilityRequests.isEmpty) {
//             return const Center(child: Text("No Returned Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredReturnedFacilityRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredReturnedFacilityRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap:(){
//                   callNext(FacilityReturnServiceDetailsScreen( userName: userName,
//                     userPhone: userPhone,
//                     userRouteNumber: userRouteNumber,
//                     userRegionId: userRegionId,
//                     userRegion: userRegion,
//                     userDesignation: userDesignation,userPhoto: userPhoto,userId:userId,request: request,), context);
//                 },
//                 child: IssueCardInReturned(
//                 request:request  // Correct key
//                 ),
//               ),
//             );
//           },
//         );
//       }
//     );
//
//
//   }
// }
//
// class IssueCardInReturned extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//    IssueCardInReturned({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:greenFCE6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'Returned', fontSize: 12,fontweight: FontWeight.w400,
//                               color: greenA140),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/truck-return.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                      formatDate(request.returnDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image:  DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number:request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class SalesIssueListScreenInReturned extends StatelessWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Returned', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/truck-return.png"},
//     {'status': 'Returned', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/truck-return.png"},
//   ];
//   SalesIssueListScreenInReturned({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//
//   }) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredReturnedRequests.isEmpty) {
//             return const Center(child: Text("No Returned Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredReturnedRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredReturnedRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap:(){
//                   callNext(SalesReturnServiceDetailsScreen(  userId: userId,
//                       userName: userName,
//                       userPhone: userPhone,
//                       userRouteNumber: userRouteNumber,
//                       userRegionId: userRegionId,
//                       userRegion: userRegion,
//                       userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//                 },
//                 child: SalesIssueCardInReturned(
//                  request:request   // Correct key
//                 ),
//               ),
//             );
//           },
//         );
//       }
//     );
//
//
//   }
// }
//
// class SalesIssueCardInReturned extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//
//    SalesIssueCardInReturned({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
//                       decoration: BoxDecoration(
//                         color:greenFCE6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(text: 'Returned', fontSize: 12,fontweight: FontWeight.w400,
//                               color: greenA140),
//                           sizedBoxWT3,
//                           Image.asset('assets/images/truck-return.png',scale: 3.5,)
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.returnDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 )
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image:  DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number:request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//
//           sizedBoxHT10,
//         ],
//       ),
//     );
//   }
// }
//
// class ServiceTechTabBodyScreenInCompleted extends StatefulWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//
//    ServiceTechTabBodyScreenInCompleted({
//      Key? key,
//      required this.userName,
//      required this.userId,
//      required this.userPhone,
//      required this.userRouteNumber,
//      required this.userRegionId,
//      required this.userRegion,
//      required this.userDesignation,
//      required this.userPhoto,
//    }) : super(key: key);
//
//   @override
//   State<ServiceTechTabBodyScreenInCompleted> createState() => _ServiceTechTabBodyScreenInCompletedState();
// }
//
// class _ServiceTechTabBodyScreenInCompletedState extends State<ServiceTechTabBodyScreenInCompleted> {
//   @override
//   void initState() {
//     super.initState();
//     // Schedule fetch after the build phase
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<Servicerequestcontrollers>(context, listen: false)
//           .fetchApprovedServiceRequests(widget.userRouteNumber!);
//     });
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<Servicerequestcontrollers>(context, listen: false)
//           .fetchApprovedFacilityServiceRequests(widget.userRouteNumber!);
//     });
//   }
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Consumer<ServiceTechProvider>(
//           builder: (context,value,_) {
//             String selectedCategory = value.selectedCategoryForServiceTech;
//             return Column(
//               children: [
//                 const SizedBox(height: 10,),
//                 ServiceTechTabBar2(
//                   firstCategory: 'Facility',
//                   secondCategory: 'Sale',
//                   selectedCategory: selectedCategory,
//                   onCategorySelected: (category) {
//                     value.setCategoryForServiceTechCategory(category);
//                   },
//
//                 ),
//
//                 const SizedBox(height: 10,),
//                 _getContentForCompletedSelectedCategoryForServiceTech(selectedCategory,context, widget.userName,
//             widget.userId,
//             widget.userPhone,
//             widget.userRouteNumber,
//             widget.userRegionId,
//             widget.userRegion,
//             widget.userDesignation,
//             widget.userPhoto),
//
//               ],
//             );
//           }
//       ),
//       resizeToAvoidBottomInset: true,
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//               return ElevatedButton(
//                 style: ElevatedButton.styleFrom(
//                   padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                   elevation: 5,
//                   backgroundColor: blue008E,
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                 ),
//                 onPressed: () {
//                   print(widget.userRegion+"Regionnnnn");
//                   mainPro.getRouteNumbers(widget.userRegion); // Fetch
//
//                   mainPro.fetchServiceReports( widget.userRouteNumber,'COMPLETED',widget.userRegion);
//                   print("Service Report Button clicked");
//                   callNext(ServiceReportScreen(userRoute: widget.userRouteNumber,status: 'COMPLETED',userRegion:widget.userRegion), context);
//
//                 },
//                 child: Container(
//                   child: Row(
//                     mainAxisSize: MainAxisSize.min,
//                     crossAxisAlignment: CrossAxisAlignment.center,
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Image.asset("assets/images/report.png", scale: 4),
//                       const SizedBox(width: 5),
//                       Text(
//                         "Service Report",
//                         style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                       ),
//                     ],
//                   ),
//                 ),
//               );
//             }
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }
//
// Widget _getContentForCompletedSelectedCategoryForServiceTech(String category,BuildContext context,String userName,
//     String userId,
//     String userPhone,
//     String userRouteNumber,
//     String userRegionId,
//     String userRegion,
//     String userDesignation,
//     String userPhoto,) {
//   switch (category) {
//     case "Facility":
//       return IssueListScreenInCompleted(userId: userId,userName: userName,userPhoto: userPhoto,userRouteNumber: userRouteNumber,userRegionId: userRegionId,userDesignation: userDesignation,
//         userPhone: userPhone,userRegion: userRegion,);
//     case "Sale":
//       return SalesIssueListScreenInCompleted(userId: userId,userName: userName,userPhoto: userPhoto,userRouteNumber: userRouteNumber,userRegionId: userRegionId,userDesignation: userDesignation,
//           userPhone: userPhone,userRegion: userRegion,);
//     default:
//       return const Center(child: Text("No Data Available"));
//   }
// }
//
//
// class IssueListScreenInCompleted extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   ];
//   IssueListScreenInCompleted({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//
//   }) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredCompletedFacilityRequests.isEmpty) {
//             return const Center(child: Text("No completed Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredCompletedFacilityRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredCompletedFacilityRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap:(){
//                   callNext(FacilityCompletedServiceDetailsScreen( userName: userName,
//                     userPhone: userPhone,
//                     userRouteNumber: userRouteNumber,
//                     userRegionId: userRegionId,
//                     userRegion: userRegion,
//                     userDesignation: userDesignation,userPhoto: userPhoto,userId:userId,request: request,),context);
//                 },
//                 child: IssueCardInCompleted(
//                  request:request // Correct key
//                 ),
//               ),
//             );
//           },
//         );
//       }
//     );
//
//
//   }
// }
//
// class IssueCardInCompleted extends StatelessWidget {
//     final ServiceRequestSalesMan request;
//    IssueCardInCompleted({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text:request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,
//                 ),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: greenFCE6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(
//                             text: 'COMPLETED',
//                             fontSize: 12,
//                             fontweight: FontWeight.w400,
//                             color: greenA140,
//                           ),
//                           sizedBoxWT3,
//                           Image.asset(
//                             'assets/images/tick.png',
//                             scale: 3.5,
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.completedDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context,serValue,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       whatsappLaunch(number:request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//
//   }
// }
//
// class SalesIssueListScreenInCompleted extends StatelessWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Completed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/tick.png"},
//     {'status': 'Completed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/tick.png"},
//   ];
//   SalesIssueListScreenInCompleted({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//
//   }) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     return  Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredApprovedServiceRequests.isEmpty) {
//             return const Center(child: Text("No Completed Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredApprovedServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredApprovedServiceRequests[index];
//             return Padding(
//               padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//               child: InkWell(
//                 onTap:(){
//                   callNext(SalesCompletedServiceDetailsScreen(userId: userId,
//                       userName: userName,
//                       userPhone: userPhone,
//                       userRouteNumber: userRouteNumber,
//                       userRegionId: userRegionId,
//                       userRegion: userRegion,
//                       userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//                 },
//                 child: SalesIssueCardInCompleted(
//                  request:request  // Correct key
//                 ),
//               ),
//             );
//           },
//         );
//       }
//     );
//
//
//   }
// }
//
// class SalesIssueCardInCompleted extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//
//    SalesIssueCardInCompleted({
//    required this.request
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,
//                 ),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: greenFCE6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(
//                             text: 'Completed',
//                             fontSize: 12,
//                             fontweight: FontWeight.w400,
//                             color: greenA140,
//                           ),
//                           sizedBoxWT3,
//                           Image.asset(
//                            'assets/images/tick.png',
//                             scale: 4.5,
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.completedDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number:request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           sizedBoxHT10,
//         ],
//       ),
//     );
//
//   }
// }
//
// class ServiceTechTabBodyScreenAppraisal extends StatefulWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//
//   ServiceTechTabBodyScreenAppraisal({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//   }) : super(key: key);
//
//   @override
//   State<ServiceTechTabBodyScreenAppraisal> createState() => _ServiceTechTabBodyScreenAppraisalState();
// }
//
// class _ServiceTechTabBodyScreenAppraisalState extends State<ServiceTechTabBodyScreenAppraisal> {
//   @override
//   void initState() {
//     super.initState();
//     print("hdhdhsdhshuj");
//     // Schedule fetch after the build phase
//     WidgetsBinding.instance.addPostFrameCallback((_) {
//       Provider.of<Servicerequestcontrollers>(context, listen: false)
//           .fetchCustomerApprovalServiceRequests(widget.userRouteNumber!);
//     });
//
//   }
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   ];
//
//   @override
//   Widget build(BuildContext context) {
//     var height =MediaQuery.of(context).size.height;
//     var width = MediaQuery.of(context).size.width;
//     return  Scaffold(
//       backgroundColor: whiteF4F4,
//       body: Consumer<ServiceTechProvider>(
//           builder: (context,value,_) {
//             String selectedCategory = value.selectedCategoryForServiceTech;
//             return Column(
//               children: [
//                 const SizedBox(height: 10,),
//                 ServiceTechTabBar2(
//                   firstCategory: 'Facility',
//                   secondCategory: 'Sale',
//                   selectedCategory: selectedCategory,
//                   onCategorySelected: (category) {
//                     value.setCategoryForServiceTechCategory(category);
//                   },
//
//                 ),
//
//                 const SizedBox(height: 10,),
//                 _getContentForAwaitSelectedCategoryForServiceTech(selectedCategory,context, widget.userName,
//                     widget.userId,
//                     widget.userPhone,
//                     widget.userRouteNumber,
//                     widget.userRegionId,
//                     widget.userRegion,
//                     widget.userDesignation,
//                     widget.userPhoto,),
//
//               ],
//             );
//           }
//       ),
//       resizeToAvoidBottomInset: true,
//       floatingActionButton: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           SizedBox(),
//           Consumer<Servicerequestcontrollers>(builder: (context, mainPro, _) {
//             return ElevatedButton(
//               style: ElevatedButton.styleFrom(
//                 padding: EdgeInsets.symmetric(vertical: 13, horizontal: 8),
//                 elevation: 5,
//                 backgroundColor: blue008E,
//                 shape: RoundedRectangleBorder(
//                   borderRadius: BorderRadius.circular(12),
//                 ),
//               ),
//               onPressed: () {
//                 print(widget.userRegion+"Regionnnnn");
//                 mainPro.getRouteNumbers(widget.userRegion); // Fetch
//
//                 mainPro.fetchServiceReports( widget.userRouteNumber,'COMPLETED',widget.userRegion);
//                 print("Service Report Button clicked");
//                 callNext(ServiceReportScreen(userRoute: widget.userRouteNumber,status: 'COMPLETED',userRegion:widget.userRegion), context);
//
//               },
//               child: Container(
//                 child: Row(
//                   mainAxisSize: MainAxisSize.min,
//                   crossAxisAlignment: CrossAxisAlignment.center,
//                   mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                   children: [
//                     Image.asset("assets/images/report.png", scale: 4),
//                     const SizedBox(width: 5),
//                     Text(
//                       "Service Report",
//                       style: GoogleFonts.poppins(fontSize: 14, color: Colors.white),
//                     ),
//                   ],
//                 ),
//               ),
//             );
//           }
//           ),
//         ],
//       ),
//       floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
//     );
//   }
// }
//
// Widget _getContentForAwaitSelectedCategoryForServiceTech(
//     String category,
//     BuildContext context,
//     String userName,
//     String userId,
//     String userPhone,
//     String userRouteNumber,
//     String userRegionId,
//     String userRegion,
//     String userDesignation,
//     String userPhoto,
//     ) {
//   switch (category) {
//     case "Facility":
//       return SizedBox(); // or Container()
//
//     case "Sale":
//       return SalesIssueListScreenAwait(
//         userId: userId,
//         userName: userName,
//         userPhoto: userPhoto,
//         userRouteNumber: userRouteNumber,
//         userRegionId: userRegionId,
//         userDesignation: userDesignation,
//         userPhone: userPhone,
//         userRegion: userRegion,
//       );
//
//     default:
//       return Center(child: Text('No content available for category: $category'));
//   }
// }
//
//
//
// class IssueListScreenAwait extends StatelessWidget {
//   final String userName;
//   final String userId;
//   final String userPhone;
//   final String userRouteNumber;
//   final String userRegionId;
//   final String userRegion;
//   final String userDesignation;
//   final String userPhoto;
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//     {'status': 'Serviced', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/power-service.png"},
//   ];
//   IssueListScreenAwait({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//
//   }) : super(key: key);
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredCompletedFacilityRequests.isEmpty) {
//             return const Center(child: Text("No completed Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredCompletedFacilityRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredCompletedFacilityRequests[index];
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//                 child: InkWell(
//                   onTap:(){
//                     callNext(FacilityCompletedServiceDetailsScreen( userName: userName,
//                       userPhone: userPhone,
//                       userRouteNumber: userRouteNumber,
//                       userRegionId: userRegionId,
//                       userRegion: userRegion,
//                       userDesignation: userDesignation,userPhoto: userPhoto,userId:userId,request: request,),context);
//                   },
//                   child: IssueCardInCompleted(
//                       request:request // Correct key
//                   ),
//                 ),
//               );
//             },
//           );
//         }
//     );
//
//
//   }
// }
//
// class IssueListScreenCardAwait extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//   IssueListScreenCardAwait({
//     required this.request,
//
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text:request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,
//                 ),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 6),
//                       decoration: BoxDecoration(
//                         color: greenFCE6,
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(
//                             text: 'Awaiting Customer Approval',
//                             fontSize: 12,
//                             fontweight: FontWeight.w400,
//                             color: greenA140,
//                           ),
//                           sizedBoxWT3,
//                           Image.asset(
//                             'assets/images/pending.png',
//                             scale: 3.5,
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.completedDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image: DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context,serValue,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       whatsappLaunch(number:request.whatsappnum, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//         ],
//       ),
//     );
//
//   }
// }
//
//
// class SalesIssueListScreenAwait extends StatelessWidget {
//   String userName;
//   String userId;
//   String userPhone;
//   String userRouteNumber;
//   String userRegionId;
//   String userRegion;
//   String userDesignation;
//   String userPhoto;
//   final List<Map<String, dynamic>> issues = [
//     {'status': 'Completed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/tick.png"},
//     {'status': 'Completed', 'title': 'Overheating', 'subtitle': 'Mini Water Dispenser','image':"assets/images/tick.png"},
//   ];
//   SalesIssueListScreenAwait({
//     Key? key,
//     required this.userName,
//     required this.userId,
//     required this.userPhone,
//     required this.userRouteNumber,
//     required this.userRegionId,
//     required this.userRegion,
//     required this.userDesignation,
//     required this.userPhoto,
//
//   }) : super(key: key);
//   @override
//   Widget build(BuildContext context) {
//     return  Consumer<Servicerequestcontrollers>(
//         builder: (context, controller, child) {
//           if (controller.isLoading) {
//             return const Center(child: CircularProgressIndicator());
//           }
//
//           if (controller.error != null) {
//             return Center(child: Text("Error: ${controller.error}"));
//           }
//
//           if (controller.filteredapprovalwaitingServiceRequests.isEmpty) {
//             return const Center(child: Text("No Approval Waiting Service Requests"));
//           }
//
//           return ListView.builder(
//             physics: const NeverScrollableScrollPhysics(),
//             shrinkWrap: true,
//             itemCount: controller.filteredapprovalwaitingServiceRequests.length,
//             itemBuilder: (context, index) {
//               final request = controller.filteredapprovalwaitingServiceRequests[index];
//               return Padding(
//                 padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 8),
//                 child: InkWell(
//                   onTap:(){
//                     callNext(SalesAwaitApprovalServiceDetailsScreen(userId: userId,
//                         userName: userName,
//                         userPhone: userPhone,
//                         userRouteNumber: userRouteNumber,
//                         userRegionId: userRegionId,
//                         userRegion: userRegion,
//                         userDesignation: userDesignation,userPhoto: userPhoto,request:request), context);
//                   },
//                   child: SalesIssueCardAwait(
//                       request:request  // Correct key
//                   ),
//                 ),
//               );
//             },
//           );
//         }
//     );
//
//
//   }
// }
//
// class SalesIssueCardAwait extends StatelessWidget {
//   final ServiceRequestSalesMan request;
//
//   SalesIssueCardAwait({
//     required this.request
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     String formatDate(Timestamp timestamp) {
//       final date = timestamp.toDate();
//       return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
//     }
//     var height= MediaQuery.of(context).size.height;
//     var width= MediaQuery.of(context).size.width;
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(12),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.3),
//             spreadRadius: 2,
//             blurRadius: 5,
//           ),
//         ],
//       ),
//       child: Column(
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
//             child: Row(
//               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//               children: [
//                 Text_Widget(
//                   text: request.serialNumber,
//                   fontSize: font16,
//                   color: blue2C3F,
//                   fontweight: wt600,
//                 ),
//                 Column(
//                   children: [
//                     Container(
//                       padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
//                       decoration: BoxDecoration(
//                         color:orange9501.withOpacity(0.06),
//                         borderRadius: BorderRadius.circular(18),
//                       ),
//                       child: Row(
//                         mainAxisAlignment: MainAxisAlignment.center,
//                         children: [
//                           Text_Widget(
//                             text: 'Awaiting Customer Approval',
//                             fontSize: 10,
//                             fontweight: FontWeight.w400,
//                             color: orange9501,
//                           ),
//                           sizedBoxWT3,
//                           Image.asset(
//                             'assets/images/avg_pace.png',
//                             scale: 4.5,
//                           ),
//                         ],
//                       ),
//                     ),
//                     const SizedBox(height: 4,),
//                     Text(
//                       formatDate(request.completedDate),
//                       style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
//                     ),
//                   ],
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.all(8.0),
//             child: Row(
//               crossAxisAlignment: CrossAxisAlignment.start,
//               children: [
//                 Container(
//                   height: 100,
//                   width: 100,
//                   decoration: BoxDecoration(
//                     borderRadius: BorderRadius.circular(19),
//                     image:  DecorationImage(
//                       image: request.serviceProductImage!=null
//                           ? MemoryImage(request.serviceProductImage!)
//                           : const AssetImage('assets/images/cooler.jpg')
//                       as ImageProvider,
//                       fit: BoxFit.cover,
//                     ),
//                   ),
//                 ),
//                 const SizedBox(width: 8),
//                 Expanded(
//                   child: Column(
//                     crossAxisAlignment: CrossAxisAlignment.start,
//                     children: [
//                       Text_Widget(
//                         text: request.complaintTitle,
//                         color: blue8ED0,
//                         fontweight: FontWeight.w600,
//                         fontSize: 16,
//                       ),
//                       Text_Widget(
//                         text: request.customerType,
//                         color: Colors.black,
//                         fontweight: FontWeight.w500,
//                         fontSize: 10,
//                       ),
//                       const SizedBox(height: 4),
//                       Text_Widget(
//                         text: request.complaintDetails,
//                         fontSize: 12,
//                         fontweight: wt400,
//                       ),
//                       const SizedBox(height: 4),
//                       Text(
//                         formatDate(request.createdDate),
//                         style: const TextStyle(color: Colors.grey, fontSize: 12),
//                       ),
//                     ],
//                   ),
//                 ),
//               ],
//             ),
//           ),
//           Padding(
//             padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
//             child: Container(
//               decoration: BoxDecoration(
//                 borderRadius: BorderRadius.circular(42),
//                 color: const Color.fromARGB(125, 244, 244, 245),
//               ),
//               padding:
//               const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
//               child: Column(
//                 children: [
//                   Row(
//                     children: [
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.start,
//                         children: [
//                           Text_Widget(
//                               text: request.customerName,
//                               color: black0000,
//                               fontweight: wt400,
//                               fontSize: font10),
//                           sizedBoxHT3,
//
//                           Text_Widget(
//                             text: request.customerPhone,
//                             fontweight: wt400,
//                             fontSize: font10,
//                             color: grey5A5A,
//                           ),
//                         ],
//                       ),
//                       Consumer<ServiceTechProvider>(
//                           builder: (context1,value1,child) {
//                             return Expanded(
//                               child: Row(
//                                 mainAxisAlignment: MainAxisAlignment.end,
//                                 children: [
//                                   InkWell(
//                                     onTap: () {
//                                       print('whatapp Button clicked');
//                                       whatsappLaunch(number:request.customerPhone, message: '');
//                                     },
//                                     child: Image.asset(
//                                       'assets/whatsAppButton.png',
//                                       scale: 2.50,
//                                     ),
//                                   ),
//                                   sizedBoxWT10,
//                                   InkWell(
//                                     onTap: () {
//                                       launchUrl(Uri.parse("tel:${request.customerPhone}"));
//                                       print('call Button clicked');
//                                     },
//                                     child: Image.asset(
//                                       'assets/callButton.png',
//                                       scale: 2.30,
//                                     ),
//                                   ),
//                                 ],
//                               ),
//                             );
//                           }
//                       ),
//                     ],
//                   ),
//                   Row(mainAxisAlignment: MainAxisAlignment.start,
//                     children: [
//                       SizedBox(
//                         width:width/5,
//                         child: Text_Widget(
//                           text: 'J14602',
//                           fontweight: wt400,
//                           fontSize: font10,
//                           color: grey5A5A,
//                         ),
//                       ),
//                       SizedBox(
//                         width:width/2,
//                         child: Row(
//                           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: 'Ajman',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//
//                             Row(
//                               children: [
//                                 Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
//                                 const SizedBox(width: 2,),
//                                 Text_Widget(
//                                   text: '109',
//                                   fontweight: wt400,
//                                   fontSize: font10,
//                                   color: grey5454,
//                                 ),
//
//                               ],
//                             ),
//                             // Row(
//                             //   children: [
//                             //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
//                             //     const SizedBox(width: 2,),
//                             //     Text_Widget(
//                             //       text: 'Rahman Ali',
//                             //       fontweight: wt400,
//                             //       fontSize: font10,
//                             //       color: grey5454,
//                             //     ),
//                             //
//                             //   ],
//                             // ),
//
//                           ],
//                         ),
//                       ),
//
//                     ],
//                   ),
//                 ],
//               ),
//             ),
//           ),
//           sizedBoxHT10,
//         ],
//       ),
//     );
//
//   }
// }
//
