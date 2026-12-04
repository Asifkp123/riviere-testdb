import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Salesman/controllers/ServiceRequestControllers.dart';
import 'package:riviere/Modules/Salesman/controllers/salesManProvider.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/ApprovedServiceRequestList.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/PendingServiceRequestList.dart';
import 'package:riviere/Modules/Salesman/views/serviceRequestScreen/serviceRequestTabbar.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import 'package:riviere/GoogleMapLocation/map_utils.dart';
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Sales Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';
import '../../../Sales Executive/views/homeScreen/view/TaskScreenForSe/cancelledDeliveries_screen.dart';
import '../../../Sales Executive/views/homeScreen/view/TaskScreenForSe/locationShiftCustomers.dart';
import '../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import '../../../Sales Executive/views/homeScreen/view/phoneOrderScreen/view/subserviceagreement_return.dart';
import '../../../Sales Executive/views/homeScreen/widgets/enquiryCustomerDetailScreen.dart';
import '../../../SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';
import '../../../SalesManager/modalClass/modalClass.dart';
import '../../../SalesManager/views/homeScreen.dart/editShiftLocationScreen.dart';
import '../../models/serviceRequestSalesman.dart';
import '../../models/ticketPendingModel.dart';
import '../customerDetailsForReplacement/cutomerdetiailsForReplcement.dart';
import '../lostAdjustment/lostAdjustment.dart';

class PendingTaskScreenForSalesMan extends StatelessWidget {
  final String addedById;
  final String addedbyName;
  final String addedbyPhone;
  final String addedRoute;
  final String region;
  final String regionId;
  final String taskId;
  final String fromWhere;
  final String routeId;

  const PendingTaskScreenForSalesMan({
    super.key,
    required this.addedById,
    required this.addedbyName,
    required this.addedbyPhone,
    required this.addedRoute,
    required this.region,
    required this.regionId,
    required this.taskId,
    required this.fromWhere,
    required this.routeId,
  });

  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb = width > 600;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: const Appbar_Widget(
        title: "Assigned Tasks",
        height: 66,
      ),
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.all(15.0),
                child: Column(
                  children: [
                    Consumer<Servicerequestcontrollers>(
                      builder: (context, controller, _) {
                        return ReusableTabBar(
                          categories: const [
                            "Pending",
                            "Rescheduled",
                            "Completed"
                          ],
                          selectedCategory: controller.selectedCategory,
                          onCategorySelected: (selectedCategory) async {
                            try {
                              final serviceController =
                                  Provider.of<Servicerequestcontrollers>(
                                      context,
                                      listen: false);
                              final salesManProvider =
                                  Provider.of<SalesManProvider>(context,
                                      listen: false);
                              final salesExecutiveProvider =
                                  Provider.of<SalesExecutiveProvider>(context,
                                      listen: false);

                              controller.setCategory(selectedCategory);

                              if (selectedCategory == "Pending") {
                                final DateTime targetDate =
                                    salesManProvider.selectedTaskDate ??
                                        DateTime.now();
                                final String targetDateStr =
                                    DateFormat('yyyy-MM-dd').format(targetDate);
                                final String currentSystemDateStr =
                                    DateFormat('yyyy-MM-dd')
                                        .format(DateTime.now());
                                final bool isTargetToday =
                                    targetDateStr == currentSystemDateStr;
                                if (!isTargetToday) {
                                  serviceController
                                      .clearPendingServiceRequests();
                                }
                                final List<Future<dynamic>> futures = [];
                                if (isTargetToday) {
                                  futures.add(serviceController
                                      .fetchPendingServiceRequests(
                                        addedRoute,
                                        regionId,
                                        filterDate: targetDate,
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")));
                                }
                                futures.add(salesManProvider
                                    .fetchAssignedPendingTasks(
                                      regionId,
                                      addedRoute,
                                      fromWhere,
                                      addedById,
                                      status: "Pending",
                                    )
                                    .catchError(
                                        (e) => debugPrint("Error: $e")));
                                if (fromWhere == "SE") {
                                  futures.add(salesExecutiveProvider
                                      .fetchDeliveriesCount(
                                        regionId,
                                        'PENDING',
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")));
                                }
                                await Future.wait(futures);
                              } else if (selectedCategory == "Rescheduled") {
                                final DateTime targetDate =
                                    salesManProvider.selectedTaskDate ??
                                        DateTime.now();
                                final List<Future<dynamic>> futures = [
                                  serviceController
                                      .fetchRescheduledServiceRequests(
                                        addedRoute,
                                        regionId,
                                        filterDate: targetDate,
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")),
                                  salesManProvider
                                      .fetchAssignedPendingTasks(
                                        regionId,
                                        addedRoute,
                                        fromWhere,
                                        addedById,
                                        status: "Rescheduled",
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")),
                                ];
                                if (fromWhere == "SE") {
                                  futures.add(salesExecutiveProvider
                                      .fetchDeliveriesCount(
                                        regionId,
                                        'RESCHEDULED',
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")));
                                }
                                await Future.wait(futures);
                              } else if (selectedCategory == "Completed") {
                                print("sdfffffffffffffffffffffffff");
                                print(selectedCategory);

                                final List<Future<dynamic>> futures = [
                                  serviceController
                                      .fetchApprovedServiceRequests(
                                        addedRoute,
                                        regionId,
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")),
                                  salesManProvider
                                      .fetchCompletedAssignedTasks(
                                        regionId,
                                        addedRoute,
                                        fromWhere,
                                        addedById,
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")),
                                ];
                                if (fromWhere == "SE") {
                                  futures.add(salesExecutiveProvider
                                      .fetchDeliveriesCount(
                                        regionId,
                                        'COMPLETED',
                                      )
                                      .catchError(
                                          (e) => debugPrint("Error: $e")));
                                }
                                await Future.wait(futures);
                              }
                            } catch (e) {}
                          },
                        );
                      },
                    ),
                    sizedBoxHT10,
                  ],
                ),
              ),
            ),
            SliverToBoxAdapter(
              child: Consumer<Servicerequestcontrollers>(
                builder: (context48, controller, child) {
                  return getContentForSelectedCategory(
                      controller.selectedCategory,
                      addedById,
                      addedbyName,
                      addedbyPhone,
                      context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(
      String category, userId, userName, userPhone, BuildContext context) {
    final height = MediaQuery.of(context).size.height;
    final width = MediaQuery.of(context).size.width;
    final isWeb = width > 600;
    SalesExecutiveProvider salesExe =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    SalesManProvider salesmanPro =
        Provider.of<SalesManProvider>(context, listen: false);
    SalesManagerHomeScreenProvider provider =
        Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
    switch (category) {
      case "Pending":
      case "Rescheduled":
        return Consumer<Servicerequestcontrollers>(
            builder: (context34, servicePro, child) {
          // if (servicePro.pendingserviceRequests.isEmpty&&salesmanPro.ticketPendingTasks.isEmpty) {
          //   return const Center(child: Padding(
          //     padding: EdgeInsets.only(top: 20),
          //     child: Text("No Pending Requests"),
          //   ));
          // }
          return Column(
            children: [
              Consumer<SalesManProvider>(builder: (context2, salesManPro, _) {
                return GestureDetector(
                  onTap: () {
                    salesManPro.selectTaskFilterDate(
                      context: context,
                      regionId: regionId,
                      routeNumber: addedRoute,
                      fromWhere: fromWhere,
                      userId: addedById,
                      status: category,
                    );
                  },
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Container(
                      width: width / 2.6,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      margin: const EdgeInsets.symmetric(horizontal: 15),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text_Widget(
                            text: salesManPro.dateController.text.isEmpty
                                ? DateFormat('E,dd MMM').format(DateTime.now())
                                : salesManPro.dateController.text,
                            fontSize: 14,
                          ),
                          const SizedBox(width: 8),
                          const Icon(
                            Icons.calendar_month,
                            color: grey5454,
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              }),
              sizedBoxHT10,
              if (fromWhere == "SE")
                InkWell(
                  onTap: () async {
                    final prefs = await SharedPreferences.getInstance();
                    List<String> routeList =
                        prefs.getStringList('routeString') ?? [];
                    await salesExe.initializeCancelledDeliveriesScreen(
                      regionId: regionId,
                      routeList: routeList,
                      status: category == "Pending" ? "PENDING" : "RESCHEDULED",
                    );
                    callNext(const CancelledDeliveriesScreen(), context);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 9),
                    width: width,
                    decoration: BoxDecoration(
                      color: clFFFFFF,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        const Icon(
                          Icons.cancel_outlined,
                          color: red3B30,
                          size: 30,
                        ),
                        sizedBoxWT8,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Consumer<SalesExecutiveProvider>(
                                builder: (context, salesExPro, _) {
                                  return Text(
                                    "${salesExPro.cancelledDeliveriesCount}",
                                    style: GoogleFonts.inter(
                                      fontSize: 18,
                                      color: red3B30,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  );
                                },
                              ),
                              Text(
                                "Cancelled deliveries ",
                                style: GoogleFonts.inter(
                                  fontSize: 14,
                                  color: black5454,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        const Icon(
                          Icons.chevron_right,
                          color: Colors.black,
                          size: 25,
                        ),
                      ],
                    ),
                  ),
                ),
              sizedBoxHT10,
              Consumer<SalesManProvider>(builder: (context, salesPro, _) {
                return InkWell(
                  onTap: () {
                    callNext(const LocationShiftCustomers(), context);
                  },
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    padding:
                        const EdgeInsets.symmetric(vertical: 8, horizontal: 9),
                    width: width,
                    decoration: BoxDecoration(
                      color: clFFFFFF,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Row(
                      children: [
                        Image.asset('assets/icons/shiftLocation.png',
                            scale: isWeb ? 2 : 3),
                        sizedBoxWT8,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                "Location Shifted Customers",
                                style: GoogleFonts.inter(
                                  fontSize: isWeb ? 16 : 14,
                                  color: black5454,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                        Icon(
                          Icons.chevron_right,
                          color: Colors.black,
                          size: isWeb ? 28 : 25,
                        ),
                      ],
                    ),
                  ),
                );
              }),
              sizedBoxHT10,
              if (category == "Pending" || category == "Rescheduled")
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 8.0),
                  child: Pendingservicerequestlist(
                    addedByName: addedbyName,
                    addedByPhone: addedbyPhone,
                    addedById: addedById,
                    addedRoute: addedRoute,
                    region: region,
                    regionId: regionId,
                    routeId: routeId,
                  ),
                ),
              sizedBoxHT10,
              Consumer<SalesManProvider>(builder: (
                context3,
                sPro,
                child,
              ) {
                final hasLostCases = sPro.ticketPendingTasks.any((t) =>
                    t.callType == "LostAdjustment" ||
                    t.callType == "LostAgreement");

                final ticketsToShow = (hasLostCases
                        ? sPro.ticketPendingTasks
                            .fold<Map<String, TicketModelSm>>({}, (map, item) {
                              if (item.callType == "LostAdjustment" ||
                                  item.callType == "LostAgreement") {
                                String uniqueKey =
                                    "${item.customerId}_${item.callType}";
                                map[uniqueKey] = item;
                              } else {
                                map[item.docId] = item;
                              }
                              return map;
                            })
                            .values
                            .toList()
                        : sPro.ticketPendingTasks)
                    .where((t) => t.callType != "PHONEORDER")
                    .toList();

                return ticketsToShow.isNotEmpty
                    ? Padding(
                        padding: const EdgeInsets.only(top: 10),
                        child: ListView.builder(
                            shrinkWrap: true,
                            padding: const EdgeInsets.only(
                                left: 10, right: 10, bottom: 15),
                            itemCount: ticketsToShow.length,
                            physics: const NeverScrollableScrollPhysics(),
                            itemBuilder: (BuildContext context52, int index) {
                              var myTicketModelSm = ticketsToShow[index];
                              print(myTicketModelSm.docId);
                              print("myTicketModelSm.docId");
                              return InkWell(
                                onTap: () async {
                                  final directNavTypes = [
                                    "SHIFT_LOCATION",
                                    "NEW_CONNECTION",
                                    "NEW CUSTOMER",
                                    "ENQUIRY",
                                    "EXISTING CUSTOMER",
                                    "EXISTING_CUSTOMER",
                                  ];
                                  final allowsDirectNav = directNavTypes
                                      .contains(myTicketModelSm.callType);

                                  if (myTicketModelSm.acknowledgmentStatus !=
                                          'ACCEPTED' &&
                                      !allowsDirectNav) {
                                    ScaffoldMessenger.of(context)
                                        .showSnackBar(const SnackBar(
                                      content:
                                          Text("Please Accept the task first"),
                                    ));
                                    return;
                                  }

                                  final isQualityTicket = myTicketModelSm
                                              .callType
                                              .trim()
                                              .toLowerCase() ==
                                          "quality" ||
                                      myTicketModelSm.mainIssue
                                              .trim()
                                              .toLowerCase() ==
                                          "quality" ||
                                      myTicketModelSm.subIssue
                                              .trim()
                                              .toLowerCase() ==
                                          "water quality" ||
                                      myTicketModelSm.subIssue
                                              .trim()
                                              .toLowerCase() ==
                                          "bottle quality";

                                  if (isQualityTicket) {
                                    if (myTicketModelSm.callTypeStatus !=
                                        "APPROVED") {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                          content: Text(
                                            "Quality task will be available only after Sales Manager approval.",
                                          ),
                                        ),
                                      );
                                      return;
                                    }

                                    final freshTicket =
                                        await sPro.fetchSingleTicket(
                                            myTicketModelSm.docId);
                                    if (freshTicket == null) {
                                      ScaffoldMessenger.of(context)
                                          .showSnackBar(
                                        const SnackBar(
                                            content: Text(
                                                "Failed to load ticket data")),
                                      );
                                      return;
                                    }
                                    provider.weeklyAverageConsumption(
                                        myTicketModelSm.customerId);
                                    final count =
                                        (myTicketModelSm.bottleCount != null &&
                                                myTicketModelSm.bottleCount! >
                                                    0)
                                            ? myTicketModelSm.bottleCount!
                                            : (myTicketModelSm.dsrBottles > 0
                                                ? myTicketModelSm.dsrBottles
                                                : 1);
                                    provider.setInitialCount(count.toInt());
                                    callNext(
                                      SalesDetailsContainer_Widget_forReplacement(
                                        customerData: freshTicket,
                                      ),
                                      context,
                                    );
                                    return;
                                  }

                                  switch (myTicketModelSm.callType) {
                                    // case "NEW_CONNECTION"||"NEW CUSTOMER":
                                    case "EXISTING CUSTOMER":
                                    case "EXISTING_CUSTOMER":
                                      SalesExecutiveProvider provider =
                                          Provider.of<SalesExecutiveProvider>(
                                              context,
                                              listen: false);
                                      MainProvider mainPro =
                                          Provider.of<MainProvider>(context,
                                              listen: false);
                                      provider.clearPickUpControllers();
                                      mainPro.toggleDismiss();
                                      provider.setTaskAcknowledgmentStatus(
                                          myTicketModelSm.acknowledgmentStatus);
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (BuildContext context) {
                                          return Center(
                                              child: Image.asset(
                                                  'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                  scale: 5));
                                        },
                                      );
                                      salesmanPro
                                          .getCustomerDetails(
                                              myTicketModelSm.customerId)
                                          .then((customerDetailsModel) async {
                                        print("this two calledddddd");

                                        if (customerDetailsModel == null) {
                                          customerDetailsModel = await provider
                                              .getCustomerDetailsFromEnquiries(
                                                  myTicketModelSm.docId);
                                          if (customerDetailsModel == null &&
                                              myTicketModelSm
                                                  .customerId.isNotEmpty) {
                                            customerDetailsModel = await provider
                                                .getCustomerDetailsFromEnquiries(
                                                    myTicketModelSm.customerId);
                                          }
                                        }

                                        Navigator.pop(context);
                                        if (customerDetailsModel != null) {
                                          final updatedCustomerData =
                                              _updateCustomerDetailsWithTicket(
                                                  customerDetailsModel,
                                                  myTicketModelSm);

                                          provider
                                              .setFollowupNotRequired(false);
                                          provider.fetchFocRequestStatus(
                                              updatedCustomerData.customerId);
                                          provider
                                              .fetchCouponRegionWise(region);
                                          provider
                                              .fetchPetBottlesAndAccessories(
                                                  region);
                                          callNext(
                                              EnquiryCustomerDetailsScreen(
                                                callType:
                                                    myTicketModelSm.callType,
                                                customerData:
                                                    updatedCustomerData,
                                                userId: addedById,
                                                userName: addedbyName,
                                                userPhone: addedbyPhone,
                                                region: region,
                                                regionId: regionId,
                                                fromWhere: 'UPDATE',
                                                fromTasks: 'YES',
                                                taskId: myTicketModelSm.docId,
                                                acknowledgmentStatus:
                                                    myTicketModelSm
                                                        .acknowledgmentStatus,
                                              ),
                                              context);
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      'Customer details not found')));
                                        }
                                      });
                                      break;
                                    case "NEW CUSTOMER":
                                      SalesExecutiveProvider provider =
                                          Provider.of<SalesExecutiveProvider>(
                                              context,
                                              listen: false);
                                      MainProvider mainPro =
                                          Provider.of<MainProvider>(context,
                                              listen: false);
                                      provider.clearPickUpControllers();
                                      mainPro.toggleDismiss();
                                      provider.setTaskAcknowledgmentStatus(
                                          myTicketModelSm.acknowledgmentStatus);
                                      showLoaderDialog(context);
                                      provider
                                          .getCustomerDetailsFromEnquiries(
                                              myTicketModelSm.docId)
                                          .then((customerDetailsModel) {
                                        Navigator.pop(context);
                                        if (customerDetailsModel != null) {
                                          print("this one calledddddd");
                                          final updatedCustomerData =
                                              _updateCustomerDetailsWithTicket(
                                                  customerDetailsModel,
                                                  myTicketModelSm);
                                          provider
                                              .setFollowupNotRequired(false);
                                          // if(myTicketModelSm.customerCategory=="Watchman"){
                                          provider.fetchFocRequestStatus(
                                              updatedCustomerData.customerId);
                                          // }
                                          provider
                                              .fetchCouponRegionWise(region);
                                          provider
                                              .fetchPetBottlesAndAccessories(
                                                  region);
                                          // callNext(FollowUpCustomerDetailsScreen(customerData: customerDetailsModel,), context);
                                          callNext(
                                              EnquiryCustomerDetailsScreen(
                                                callType:
                                                    myTicketModelSm.callType,
                                                customerData:
                                                    updatedCustomerData,
                                                userId: addedById,
                                                userName: addedbyName,
                                                userPhone: addedbyPhone,
                                                region: region,
                                                regionId: regionId,
                                                fromWhere: 'UPDATE',
                                                fromTasks: 'YES',
                                                taskId: myTicketModelSm.docId,
                                                acknowledgmentStatus:
                                                    myTicketModelSm
                                                        .acknowledgmentStatus,
                                              ),
                                              context);
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      'Customer details not found')));
                                        }
                                      });
                                      break;
                                    case "ENQUIRY":
                                      SalesExecutiveProvider provider =
                                          Provider.of<SalesExecutiveProvider>(
                                              context,
                                              listen: false);
                                      MainProvider mainPro =
                                          Provider.of<MainProvider>(context,
                                              listen: false);
                                      showLoaderDialog(context);
                                      provider.setTaskAcknowledgmentStatus(
                                          myTicketModelSm.acknowledgmentStatus);
                                      provider.clearAddEnquiryControllers();
                                      provider.fetchSuppliers();
                                      provider.fetchPetBottlesAndAccessories(
                                          region);
                                      provider.fetchLocation(
                                          provider.homeSelectedRoute, region);
                                      provider.fetchBuildings(region,
                                          provider.homeSelectedRoute, '',
                                          fromLoc: true);

                                      provider
                                          .updateIndex('Residence Customer');
                                      provider.setSelectedCategory(
                                          'Residence Customer');
                                      provider.fetchWaterPriceByRegion();
                                      // await provider.fetchLocation(provider.selectedRoute,region);
                                      // await provider.fetchSuppliers();
                                      final prefs =
                                          await SharedPreferences.getInstance();
                                      String jobRole =
                                          prefs.getString('job_role') ?? '';
                                      provider
                                          .getCustomerDetailsFromEnquiries(
                                              myTicketModelSm.docId)
                                          .then((customerDetailsModel) {
                                        Navigator.pop(context);
                                        if (customerDetailsModel != null) {
                                          final updatedCustomerData =
                                              _updateCustomerDetailsWithTicket(
                                                  customerDetailsModel,
                                                  myTicketModelSm);
                                          provider.setCustomerWaterPrice(
                                              updatedCustomerData
                                                  .customerPrice);
                                          provider.initializeControllers(
                                              updatedCustomerData);

                                          callNext(
                                            EnquiryButtonTabScreen(
                                              callType:
                                                  myTicketModelSm.callType,
                                              userId: addedById,
                                              userName: addedbyName,
                                              userPhone: addedbyPhone,
                                              customerPhone: updatedCustomerData
                                                  .customerPhone,
                                              region: region,
                                              regionId: regionId,
                                              fromWhere: 'EDIT',
                                              enquiryId:
                                                  updatedCustomerData.enquiryId,
                                              userJobRole: jobRole,
                                              taskId: myTicketModelSm.docId,
                                              isFromTask: true,
                                              customerId: updatedCustomerData
                                                  .customerId,
                                              logId: 'ENQUIRY',
                                              isFromCustReq: true,
                                              acknowledgmentStatus:
                                                  myTicketModelSm
                                                      .acknowledgmentStatus,
                                            ),
                                            context,
                                          );
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      'Customer details not found')));
                                        }
                                      }).catchError((e) {
                                        Navigator.pop(context);
                                        print("Error: $e");
                                      });
                                      break;
                                    case "NEW_CONNECTION":
                                      SalesExecutiveProvider provider =
                                          Provider.of<SalesExecutiveProvider>(
                                              context,
                                              listen: false);

                                      showLoaderDialog(context);
                                      provider.setTaskAcknowledgmentStatus(
                                          myTicketModelSm.acknowledgmentStatus);
                                      provider.clearCalenderController();
                                      provider.setHomeRouteForEnquiryRoute();
                                      provider.clearAddEnquiryControllers();
                                      provider.fetchCouponRegionWise(region);
                                      provider.fetchSuppliers();

                                      // provider.fetchPetBottlesAndAccessories(region);
                                      provider.fetchPetBottlesAndAccessories(
                                          region);
                                      provider.fetchLocation(
                                          provider.homeSelectedRoute, region);
                                      provider.fetchBuildings(region,
                                          provider.homeSelectedRoute, '',
                                          fromLoc: true);

                                      // provider.updateIndex('Residence Customer');
                                      // provider.setSelectedCategory('Residence Customer');
                                      provider.fetchEditEnquiryData(
                                          myTicketModelSm.docId);
                                      provider.fetchWaterPriceByRegion();

                                      final prefs =
                                          await SharedPreferences.getInstance();
                                      String jobRole =
                                          prefs.getString('job_role') ?? '';
                                      provider
                                          .getCustomerDetailsFromCustomers(
                                              myTicketModelSm.docId)
                                          .then((customerDetailsModel) {
                                        Navigator.pop(context);
                                        if (customerDetailsModel != null) {
                                          final updatedCustomerData =
                                              _updateCustomerDetailsWithTicket(
                                                  customerDetailsModel,
                                                  myTicketModelSm);
                                          provider.initializeControllers(
                                              updatedCustomerData);

                                          callNext(
                                            EnquiryButtonTabScreen(
                                              callType:
                                                  myTicketModelSm.callType,
                                              userId: userId,
                                              userName: userName,
                                              userPhone: userPhone,
                                              customerPhone: updatedCustomerData
                                                  .customerPhone,
                                              region: region,
                                              regionId: regionId,
                                              fromWhere: 'NEW_CONNECTION',
                                              enquiryId: updatedCustomerData
                                                  .customerId,
                                              userJobRole: 'Sales Executive',
                                              taskId: myTicketModelSm.docId,
                                              isFromTask: true,
                                              isFromCustReq: false,
                                              customerId: updatedCustomerData
                                                  .customerId,
                                              logId: myTicketModelSm.docId,
                                              acknowledgmentStatus:
                                                  myTicketModelSm
                                                      .acknowledgmentStatus,
                                            ),
                                            context,
                                          );
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      'Customer details not found')));
                                        }
                                      }).catchError((e) {
                                        Navigator.pop(context);
                                        print("Error: $e");
                                      });
                                      break;
                                    case "SHIFT_LOCATION":
                                      var taskData =
                                          CustomerCareTaskClass.fromJson(
                                              myTicketModelSm.toMap());
                                      callNext(
                                          EditShiftLocationScreen(
                                              taskData: taskData,
                                              ticketModel: myTicketModelSm,
                                              addedById: addedById,
                                              addedByName: addedbyName,
                                              addedByPhone: addedbyPhone,
                                              region: region,
                                              regionId: regionId),
                                          context);
                                      break;
                                    case "PRODUCT RETURN":
                                      showDialog(
                                        context: context,
                                        barrierDismissible: false,
                                        builder: (BuildContext context) {
                                          return Center(
                                              child: Image.asset(
                                                  'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                  scale: 5));
                                        },
                                      );
                                      var customerDetailsModel =
                                          await salesmanPro.getCustomerDetails(
                                              myTicketModelSm.customerId);
                                      Navigator.pop(context);
                                      if (customerDetailsModel != null) {
                                        salesmanPro.clearProducts();
                                        salesmanPro.clearSaleDetailsControllers(
                                            customerDetailsModel);
                                        salesmanPro
                                            .clearExtraAgreementControllers();
                                        salesmanPro.clearLostControllers();
                                        salesmanPro.clearCancelAgreement();
                                        salesmanPro.notifyAgreementPdf(false);
                                        salesmanPro.setReturnAccessoriesList(
                                            customerDetailsModel);
                                        salesmanPro.clearReturnControllers();
                                        salesmanPro.fetchReturnProducts(
                                            myTicketModelSm.docId);
                                        salesmanPro.clearAgreements(
                                            customerDetailsModel);
                                        // salesmanPro.clearInHandControllers();
                                        // salesmanPro.clearCouponSelection();
                                        salesmanPro.salesDetailsGrandTotalSum(
                                            customerDetailsModel);
                                        callNext(
                                            SubServiceAgreementReturnForTak(
                                              customerData:
                                                  customerDetailsModel,
                                              fromShiftLocation: "",
                                              taskId: myTicketModelSm.docId,
                                              task: myTicketModelSm,
                                            ),
                                            context);
                                      }

                                      break;

                                    case "Replacement":
                                      if (myTicketModelSm.callTypeStatus ==
                                          "APPROVED") {
                                        final freshTicket =
                                            await sPro.fetchSingleTicket(
                                                myTicketModelSm.docId);
                                        if (freshTicket == null) {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(
                                            const SnackBar(
                                                content: Text(
                                                    "Failed to load ticket data")),
                                          );
                                          return;
                                        }
                                        provider.weeklyAverageConsumption(
                                            myTicketModelSm.customerId);
                                        provider.setInitialCount(myTicketModelSm
                                            .bottleCount!
                                            .toInt());
                                        callNext(
                                          SalesDetailsContainer_Widget_forReplacement(
                                            customerData: freshTicket,
                                          ),
                                          context,
                                        );
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(const SnackBar(
                                          content: Text(
                                            "Replacement will be available only after Sales Manager approval.",
                                          ),
                                        ));
                                      }
                                      break;

                                    case "Quality":
                                      final freshTicket =
                                          await sPro.fetchSingleTicket(
                                              myTicketModelSm.docId);
                                      if (freshTicket == null) {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                              content: Text(
                                                  "Failed to load ticket data")),
                                        );
                                        return;
                                      }
                                      provider.weeklyAverageConsumption(
                                          myTicketModelSm.customerId);
                                      final count = (myTicketModelSm
                                                      .bottleCount !=
                                                  null &&
                                              myTicketModelSm.bottleCount! > 0)
                                          ? myTicketModelSm.bottleCount!
                                          : (myTicketModelSm.dsrBottles > 0
                                              ? myTicketModelSm.dsrBottles
                                              : 1);
                                      provider.setInitialCount(count.toInt());
                                      callNext(
                                        SalesDetailsContainer_Widget_forReplacement(
                                          customerData: freshTicket,
                                        ),
                                        context,
                                      );
                                      break;

                                    case "LostAdjustment":
                                      if (myTicketModelSm.callTypeStatus ==
                                          "APPROVED") {
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (_) => Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                scale: 5),
                                          ),
                                        );

                                        print("passeddoc............." +
                                            myTicketModelSm.docId);
                                        final focValue = int.tryParse(
                                                myTicketModelSm.focCancelled
                                                    .toString()) ??
                                            0;
                                        if (focValue > 0) {
                                          salesmanPro.cancelledFocBottles =
                                              focValue;
                                        }
                                        final updatedCustomerData =
                                            await salesmanPro
                                                .getCustomerDetails(
                                                    myTicketModelSm.customerId);
                                        final dataToUse = updatedCustomerData;
                                        salesmanPro.clearLostControllers();
                                        salesmanPro.clearExtraAgreementControllers();
                                        salesmanPro.resetSalesSummaryValues();
                                        salesmanPro.clearReturnControllers();
                                        salesmanPro.clearCancelAgreement();
                                        salesmanPro.isCancelAgreement = "";
                                        salesmanPro.clearAgreements(dataToUse!);
                                        salesmanPro.clearInHandControllers();
                                        salesmanPro.clearCouponSelection();
                                        salesmanPro.resetSaleAndReturnCounts(dataToUse);
                                        salesmanPro.lostFocQuantity = 0;
                                        salesmanPro.clearProducts();
                                        // salesmanPro.fetchLostQuantities(myTicketModelSm.docId,dataToUse!,"APPROVED");
                                        salesmanPro
                                            .setLostAccessoriesList(dataToUse!);
                                        salesmanPro
                                            .setCancelledFiveGallon(dataToUse);
                                        salesmanPro
                                            .setCancelAgreementItems(dataToUse);
                                        await salesmanPro.fetchCancelLostData(
                                            myTicketModelSm.agreementId,
                                            dataToUse);
                                        Navigator.of(context).pop();

                                        callNext(
                                            LostAdjustment(
                                              customerData: dataToUse,
                                              task: myTicketModelSm,
                                            ),
                                            context);
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Lost Adjustment will be available only after Sales Manager approval.",
                                            ),
                                          ),
                                        );
                                      }
                                      break;

                                    case "LostAgreement":
                                      if (myTicketModelSm.callTypeStatus ==
                                          "APPROVED") {
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (_) => Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                scale: 5),
                                          ),
                                        );

                                        print("passeddoc............." +
                                            myTicketModelSm.docId);
                                        final focValue = int.tryParse(
                                                myTicketModelSm.focCancelled
                                                    .toString()) ??
                                            0;
                                        if (focValue > 0) {
                                          salesmanPro.cancelledFocBottles =
                                              focValue;
                                        }
                                        final updatedCustomerData =
                                            await salesmanPro
                                                .getCustomerDetails(
                                                    myTicketModelSm.customerId);
                                        final dataToUse = updatedCustomerData;
                                        salesmanPro.clearLostControllers();
                                        salesmanPro.clearLostControllers();
                                        salesmanPro.clearExtraAgreementControllers();
                                        salesmanPro.resetSalesSummaryValues();
                                        salesmanPro.clearReturnControllers();
                                        salesmanPro.clearCancelAgreement();
                                        salesmanPro.isCancelAgreement = "";
                                        salesmanPro.clearAgreements(dataToUse!);
                                        salesmanPro.clearInHandControllers();
                                        salesmanPro.clearCouponSelection();
                                        salesmanPro.resetSaleAndReturnCounts(dataToUse);
                                        salesmanPro.lostFocQuantity = 0;
                                        salesmanPro.clearProducts();
                                        // salesmanPro.fetchLostQuantities(myTicketModelSm.docId,dataToUse!,"APPROVED");
                                        salesmanPro
                                            .setLostAccessoriesList(dataToUse!);
                                        salesmanPro
                                            .setCancelledFiveGallon(dataToUse);
                                        salesmanPro
                                            .setCancelAgreementItems(dataToUse);
                                        await salesmanPro.fetchCancelLostData(
                                            myTicketModelSm.agreementId,
                                            dataToUse);
                                        Navigator.of(context).pop();

                                        callNext(
                                            LostAdjustment(
                                              customerData: dataToUse,
                                              task: myTicketModelSm,
                                            ),
                                            context);
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Lost Adjustment will be available only after Sales Manager approval.",
                                            ),
                                          ),
                                        );
                                      }
                                      break;

                                    case "CancelAgreement":
                                      if (myTicketModelSm.callTypeStatus ==
                                          "APPROVED") {
                                        showDialog(
                                          context: context,
                                          barrierDismissible: false,
                                          builder: (_) => Center(
                                            child: Image.asset(
                                                'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                scale: 5),
                                          ),
                                        );
                                        print("passeddoc............." +
                                            myTicketModelSm.docId);
                                        final updatedCustomerData =
                                            await salesmanPro
                                                .getCustomerDetails(
                                                    myTicketModelSm.customerId);
                                        final focValue = int.tryParse(
                                                myTicketModelSm.focCancelled
                                                    .toString()) ??
                                            0;
                                        if (focValue > 0) {
                                          salesmanPro.cancelledFocBottles =
                                              focValue;
                                        }
                                        print(
                                            "foc value in pending task...........${salesmanPro.cancelledFocBottles}");
                                        final dataToUse = updatedCustomerData;
                                        salesmanPro.clearLostControllers();

                                        salesmanPro.clearExtraAgreementControllers();
                                        salesmanPro.resetSalesSummaryValues();
                                        salesmanPro.clearReturnControllers();
                                        salesmanPro.clearCancelAgreement();
                                        salesmanPro.isCancelAgreement = "";
                                        salesmanPro.clearAgreements(dataToUse!);
                                        salesmanPro.clearInHandControllers();
                                        salesmanPro.clearCouponSelection();
                                        salesmanPro.resetSaleAndReturnCounts(dataToUse);
                                        salesmanPro.lostFocQuantity = 0;
                                        salesmanPro.clearProducts();
                                        salesmanPro.clearInHandControllers();
                                        salesmanPro
                                            .setLostAccessoriesList(dataToUse!);
                                        salesmanPro
                                            .setCancelledFiveGallon(dataToUse);
                                        salesmanPro
                                            .setCancelAgreementItems(dataToUse);
                                        salesmanPro.cancelGrandTotal(dataToUse);
                                        Navigator.of(context).pop();
                                        callNext(
                                            LostAdjustment(
                                              customerData: dataToUse,
                                              task: myTicketModelSm,
                                            ),
                                            context);
                                      } else {
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          const SnackBar(
                                            content: Text(
                                              "Cancel will be available only after Sales Manager approval.",
                                            ),
                                          ),
                                        );
                                      }
                                      break;

                                    default:
                                      salesmanPro.otherCallRemarkCt.clear();
                                      showOtherCallCompletedDialog(
                                          context, myTicketModelSm.docId);
                                      break;
                                  }
                                },
                                child: Column(
                                  children: [
                                    TicketCard(
                                      ticket: myTicketModelSm,
                                      width: MediaQuery.of(context).size.width,
                                      isPending: true,
                                      addedById: addedById,
                                      addedByName: addedbyName,
                                      addedByPhone: addedbyPhone,
                                      region: region,
                                      regionId: regionId,
                                    ),
                                    if (myTicketModelSm.acknowledgmentStatus ==
                                        'PENDING')
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 8),
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  showDialog(
                                                    context: context,
                                                    builder: (context) {
                                                      final TextEditingController
                                                          remarkController =
                                                          TextEditingController();
                                                      bool showError = false;
                                                      return StatefulBuilder(
                                                        builder: (context,
                                                                setState) =>
                                                            AlertDialog(
                                                          shape: RoundedRectangleBorder(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          16)),
                                                          title: Row(
                                                            children: [
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(8),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Colors
                                                                      .red
                                                                      .shade50,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                ),
                                                                child: Icon(
                                                                    Icons
                                                                        .cancel_outlined,
                                                                    color: Colors
                                                                        .red
                                                                        .shade600,
                                                                    size: 22),
                                                              ),
                                                              const SizedBox(
                                                                  width: 10),
                                                              const Text(
                                                                  "Reject Task",
                                                                  style: TextStyle(
                                                                      fontSize:
                                                                          18,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .bold)),
                                                            ],
                                                          ),
                                                          content: Column(
                                                            mainAxisSize:
                                                                MainAxisSize
                                                                    .min,
                                                            crossAxisAlignment:
                                                                CrossAxisAlignment
                                                                    .start,
                                                            children: [
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets
                                                                        .all(
                                                                        12),
                                                                decoration:
                                                                    BoxDecoration(
                                                                  color: Colors
                                                                      .red
                                                                      .shade50,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              8),
                                                                  border: Border.all(
                                                                      color: Colors
                                                                          .red
                                                                          .shade100),
                                                                ),
                                                                child: Row(
                                                                  children: [
                                                                    Icon(
                                                                        Icons
                                                                            .info_outline,
                                                                        color: Colors
                                                                            .red
                                                                            .shade400,
                                                                        size:
                                                                            18),
                                                                    const SizedBox(
                                                                        width:
                                                                            8),
                                                                    const Expanded(
                                                                      child:
                                                                          Text(
                                                                        "Are you sure you want to reject this task?",
                                                                        style: TextStyle(
                                                                            fontSize:
                                                                                13),
                                                                      ),
                                                                    ),
                                                                  ],
                                                                ),
                                                              ),
                                                              const SizedBox(
                                                                  height: 16),
                                                              const Text(
                                                                "Rejection Remark",
                                                                style: TextStyle(
                                                                    fontSize:
                                                                        13,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w600),
                                                              ),
                                                              const SizedBox(
                                                                  height: 6),
                                                              TextField(
                                                                controller:
                                                                    remarkController,
                                                                maxLines: 3,
                                                                decoration:
                                                                    InputDecoration(
                                                                  hintText:
                                                                      "Enter reason for rejection...",
                                                                  hintStyle: TextStyle(
                                                                      color: Colors
                                                                          .grey
                                                                          .shade400,
                                                                      fontSize:
                                                                          13),
                                                                  errorText:
                                                                      showError
                                                                          ? "Remark is required"
                                                                          : null,
                                                                  filled: true,
                                                                  fillColor: Colors
                                                                      .grey
                                                                      .shade50,
                                                                  border:
                                                                      OutlineInputBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    borderSide: BorderSide(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade300),
                                                                  ),
                                                                  enabledBorder:
                                                                      OutlineInputBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    borderSide: BorderSide(
                                                                        color: Colors
                                                                            .grey
                                                                            .shade300),
                                                                  ),
                                                                  focusedBorder:
                                                                      OutlineInputBorder(
                                                                    borderRadius:
                                                                        BorderRadius.circular(
                                                                            10),
                                                                    borderSide: BorderSide(
                                                                        color: Colors
                                                                            .red
                                                                            .shade300),
                                                                  ),
                                                                ),
                                                                onChanged: (_) {
                                                                  if (showError)
                                                                    setState(() =>
                                                                        showError =
                                                                            false);
                                                                },
                                                              ),
                                                            ],
                                                          ),
                                                          actionsPadding:
                                                              const EdgeInsets
                                                                  .fromLTRB(16,
                                                                  0, 16, 16),
                                                          actions: [
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child:
                                                                      OutlinedButton(
                                                                    onPressed: () =>
                                                                        Navigator.pop(
                                                                            context),
                                                                    style: OutlinedButton
                                                                        .styleFrom(
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                          vertical:
                                                                              12),
                                                                      shape: RoundedRectangleBorder(
                                                                          borderRadius:
                                                                              BorderRadius.circular(10)),
                                                                      side: BorderSide(
                                                                          color: Colors
                                                                              .grey
                                                                              .shade300),
                                                                    ),
                                                                    child: const Text(
                                                                        "Cancel",
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colors.black54)),
                                                                  ),
                                                                ),
                                                                const SizedBox(
                                                                    width: 10),
                                                                Expanded(
                                                                  child:
                                                                      ElevatedButton(
                                                                    onPressed:
                                                                        () {
                                                                      if (remarkController
                                                                          .text
                                                                          .trim()
                                                                          .isEmpty) {
                                                                        setState(() =>
                                                                            showError =
                                                                                true);
                                                                        return;
                                                                      }
                                                                      Navigator.pop(
                                                                          context);
                                                                      sPro.updateTicketAcknowledgmentStatus(
                                                                        myTicketModelSm
                                                                            .docId,
                                                                        'REJECTED',
                                                                        context,
                                                                        remarks: remarkController
                                                                            .text
                                                                            .trim(),
                                                                      );
                                                                    },
                                                                    style: ElevatedButton
                                                                        .styleFrom(
                                                                      backgroundColor:
                                                                          Colors
                                                                              .red
                                                                              .shade600,
                                                                      padding: const EdgeInsets
                                                                          .symmetric(
                                                                          vertical:
                                                                              12),
                                                                      shape: RoundedRectangleBorder(
                                                                          borderRadius:
                                                                              BorderRadius.circular(10)),
                                                                      elevation:
                                                                          0,
                                                                    ),
                                                                    child: const Text(
                                                                        "Reject",
                                                                        style: TextStyle(
                                                                            color:
                                                                                Colors.white,
                                                                            fontWeight: FontWeight.w600)),
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                      );
                                                    },
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.red,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                ),
                                                child: const Text("Reject",
                                                    style: TextStyle(
                                                        color: Colors.white)),
                                              ),
                                            ),
                                            const SizedBox(width: 10),
                                            const SizedBox(width: 10),
                                            const SizedBox(width: 10),
                                            Expanded(
                                              child: ElevatedButton(
                                                onPressed: () {
                                                  final pageContext =
                                                      context; // ✅ page context store
                                                  showDialog(
                                                    context: pageContext,
                                                    builder: (dialogContext) =>
                                                        AlertDialog(
                                                      title: const Text(
                                                          "Accept Task"),
                                                      content: const Text(
                                                          "Are you sure you want to accept this task?"),
                                                      actions: [
                                                        TextButton(
                                                          onPressed: () =>
                                                              Navigator.pop(
                                                                  dialogContext),
                                                          child: const Text(
                                                              "Cancel"),
                                                        ),
                                                        TextButton(
                                                          onPressed: () async {
                                                            Navigator.pop(
                                                                dialogContext); // alert close
                                                            showDialog(
                                                              context:
                                                                  pageContext, // ✅ page context
                                                              barrierDismissible:
                                                                  false,
                                                              builder: (_) =>
                                                                  Center(
                                                                child: Image.asset(
                                                                    'assets/loading-ezgif.com-gif-to-webp-converter.webp',
                                                                    scale: 4.5),
                                                              ),
                                                            );
                                                            try {
                                                              await sPro.updateTicketAcknowledgmentStatus(
                                                                  myTicketModelSm
                                                                      .docId,
                                                                  'ACCEPTED',
                                                                  pageContext);
                                                            } finally {
                                                              if (pageContext
                                                                  .mounted)
                                                                Navigator.pop(
                                                                    pageContext); // ✅ loader close
                                                            }
                                                          },
                                                          child: const Text(
                                                              "Accept",
                                                              style: TextStyle(
                                                                  color: Colors
                                                                      .green)),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                                style: ElevatedButton.styleFrom(
                                                  backgroundColor: Colors.green,
                                                  shape: RoundedRectangleBorder(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                ),
                                                child: const Text("Accept",
                                                    style: TextStyle(
                                                        color: Colors.white)),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    if (servicePro.selectedCategory ==
                                        "Pending")
                                      Padding(
                                        padding: const EdgeInsets.symmetric(
                                            horizontal: 10, vertical: 8),
                                        child: SizedBox(
                                          width: double.infinity,
                                          child: ElevatedButton(
                                            onPressed: () {
                                              showRescheduleDialog(
                                                  context,
                                                  myTicketModelSm.docId,
                                                  sPro,
                                                  regionId,
                                                  addedRoute,
                                                  fromWhere,
                                                  addedById,
                                                  servicePro.selectedCategory);
                                            },
                                            style: ElevatedButton.styleFrom(
                                              backgroundColor: Colors.blue,
                                              shape: RoundedRectangleBorder(
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                              ),
                                            ),
                                            child: const Text("Reschedule Task",
                                                style: TextStyle(
                                                    color: Colors.white)),
                                          ),
                                        ),
                                      ),
                                    if (myTicketModelSm.acknowledgmentStatus ==
                                        'REJECTED')
                                      const Padding(
                                        padding: EdgeInsets.all(8.0),
                                        child: Center(
                                          child: Text(
                                            "Task Rejected",
                                            style: TextStyle(
                                                color: Colors.red,
                                                fontWeight: FontWeight.bold),
                                          ),
                                        ),
                                      ),
                                  ],
                                ),
                              );
                            }),
                      )
                    : const SizedBox.shrink();
              }),
            ],
          );
        });
      case "Completed":
        return Column(
          children: [
            Consumer<SalesManProvider>(builder: (context2, salesManPro, _) {
              return GestureDetector(
                onTap: () {
                  salesManPro.selectTaskFilterDate(
                    context: context,
                    regionId: regionId,
                    routeNumber: addedRoute,
                    fromWhere: fromWhere,
                    userId: addedById,
                    status: 'Completed',
                  );
                },
                child: Align(
                  alignment: Alignment.centerLeft,
                  child: Container(
                    width: width / 2.6,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    margin: const EdgeInsets.symmetric(horizontal: 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text_Widget(
                          text: salesManPro.dateController.text.isEmpty
                              ? DateFormat('E,dd MMM').format(DateTime.now())
                              : salesManPro.dateController.text,
                          fontSize: 14,
                        ),
                        const SizedBox(width: 8),
                        const Icon(
                          Icons.calendar_month,
                          color: grey5454,
                          size: 24,
                        ),
                      ],
                    ),
                  ),
                ),
              );
            }),
            sizedBoxHT10,
            if (fromWhere == "SE")
              InkWell(
                onTap: () async {
                  final prefs = await SharedPreferences.getInstance();
                  List<String> routeList =
                      prefs.getStringList('routeString') ?? [];
                  await salesExe.initializeCancelledDeliveriesScreen(
                    regionId: regionId,
                    routeList: routeList,
                    status: "COMPLETED",
                  );
                  callNext(const CancelledDeliveriesScreen(), context);
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 10),
                  padding:
                      const EdgeInsets.symmetric(vertical: 8, horizontal: 9),
                  width: width,
                  decoration: BoxDecoration(
                    color: clFFFFFF,
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.cancel_outlined,
                        color: red3B30,
                        size: 30,
                      ),
                      sizedBoxWT8,
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Consumer<SalesExecutiveProvider>(
                              builder: (context, salesExPro, _) {
                                return Text(
                                  "${salesExPro.cancelledDeliveriesCount}",
                                  style: GoogleFonts.inter(
                                    fontSize: 18,
                                    color: red3B30,
                                    fontWeight: FontWeight.w600,
                                  ),
                                );
                              },
                            ),
                            Text(
                              "Cancelled deliveries ",
                              style: GoogleFonts.inter(
                                fontSize: 14,
                                color: black5454,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const Icon(
                        Icons.chevron_right,
                        color: Colors.black,
                        size: 25,
                      ),
                    ],
                  ),
                ),
              ),
            Consumer2<Servicerequestcontrollers, SalesManProvider>(
              builder: (context, serviceCtrl, sPro, child) {
                if (serviceCtrl.isLoading || sPro.isLoadingCompletedTasks) {
                  return const Center(
                    child: Padding(
                      padding: EdgeInsets.symmetric(vertical: 40),
                      child: CircularProgressIndicator(),
                    ),
                  );
                }
                final hasLostCases = sPro.completedAssignedTasksList.any((t) =>
                    t.callType == "LostAdjustment" ||
                    t.callType == "LostAgreement");

                final tasksToShow = hasLostCases
                    ? sPro.completedAssignedTasksList
                        .fold<Map<String, TicketModelSm>>({}, (map, item) {
                          if (item.callType == "LostAdjustment" ||
                              item.callType == "LostAgreement") {
                            String uniqueKey =
                                "${item.customerId}_${item.callType}";
                            map[uniqueKey] = item;
                          } else {
                            map[item.docId] = item;
                          }
                          return map;
                        })
                        .values
                        .toList()
                    : sPro.completedAssignedTasksList;

                return Column(
                  children: [
                    Approvedservicerequestlist(
                      addedByName: addedbyName,
                      addedByPhone: addedbyPhone,
                      addedById: addedById,
                      addedRoute: addedRoute,
                      regionId: regionId,
                    ),
                    tasksToShow.isNotEmpty
                        ? Padding(
                            padding: const EdgeInsets.only(top: 10),
                            child: ListView.builder(
                                shrinkWrap: true,
                                padding: const EdgeInsets.only(
                                    left: 10, right: 10, bottom: 15),
                                itemCount: tasksToShow.length,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder:
                                    (BuildContext context52, int index) {
                                  var myTicketModelSm = tasksToShow[index];
                                  return InkWell(
                                    onTap: () async {
                                      switch (myTicketModelSm.callType) {
                                        case "NEW_CONNECTION" ||
                                              "NEW CUSTOMER" ||
                                              "EXISTING CUSTOMER" ||
                                              "EXISTING_CUSTOMER":
                                          break;
                                        case "SHIFT_LOCATION":
                                          break;
                                        case "PRODUCT RETURN":
                                          DateTime day = DateTime.now();
                                          String formattedDate =
                                              DateFormat('dd-MM-yyyy')
                                                  .format(day);
                                          salesmanPro.updateHomeDate(
                                              formattedDate, day);
                                          await salesmanPro
                                              .fetchCompletedReturnProductDetails(
                                                  context,
                                                  myTicketModelSm.docId,
                                                  myTicketModelSm.customerId,
                                                  addedbyPhone,
                                                  addedById,
                                                  addedbyName,
                                                  'PENDING_TASK');
                                          break;
                                        default:
                                          break;
                                      }
                                    },
                                    child: TicketCard(
                                      ticket: myTicketModelSm,
                                      width: MediaQuery.of(context).size.width,
                                    ),
                                  );
                                }),
                          )
                        : const SizedBox.shrink(),
                  ],
                );
              },
            ),
          ],
        );
      default:
        return const Center(child: Text("No Orders Available"));
    }
  }
}

class ReturnProductTaskCard extends StatelessWidget {
  ReturnProductTaskModel? returnTask;

  ReturnProductTaskCard({super.key, this.returnTask});

  @override
  Widget build(BuildContext context) {
    final customerData = returnTask ?? ReturnProductTaskModel.dummy();

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Container(
      // height: height / 3.6,
      width: width / 1.08,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerData.customerCategory ==
                                "Residence Customer"
                            ? const Icon(
                                CupertinoIcons.person,
                                color: Colors
                                    .blue, // Replace with your blue3F9D color
                                size: 13,
                              )
                            : customerData.customerCategory ==
                                    "Corporate Customer"
                                ? Image.asset(
                                    "assets/icons/corporate.png",
                                    scale: 2.5,
                                    color: blue3F9D,
                                  )
                                : customerData.customerCategory == "Shop"
                                    ? Image.asset(
                                        "assets/icons/shop.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )
                                    : Image.asset(
                                        "assets/icons/watchman.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: customerData.customerCategory,
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              const Spacer(),

              // const SizedBox(width: 8),
              // Visibility(
              //   visible:
              //   child: const Stack(
              //     children: [
              //       SizedBox(
              //         width: 30,
              //         child: Icon(
              //           Icons.circle,
              //           size: 14,
              //           color: greenCF08,
              //         ),
              //       ),
              //       Positioned(
              //         right: 0,
              //         child: Icon(
              //           Icons.remove_circle,
              //           size: 14,
              //           color: red30000,
              //         ),
              //       ),
              //     ],
              //   ),
              // ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: SizedBox(
                      width: width / 1.5,
                      child: Text_Widget(
                        text: customerData.buildingName,
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 60,
                          width: width / 5.5,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            color: blue8ED0,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: customerData.roomNo.isNotEmpty
                                    ? 'Room'
                                    : 'Floor',
                                fontSize: font14,
                                color: whiteFFFF,
                                fontweight: wt500,
                              ),
                              Builder(builder: (_) {
                                final displayText =
                                    customerData.roomNo.isNotEmpty
                                        ? customerData.roomNo.toString()
                                        : customerData.floor.toString();
                                final shortText = displayText.substring(
                                    0, displayText.length.clamp(0, 6));
                                return Text_Widget(
                                  text: shortText,
                                  fontSize: 20,
                                  fontweight: wt700,
                                  color: whiteFFFF,
                                );
                              }),
                            ],
                          ),
                        ),
                        Positioned(
                          top: -2,
                          left: 20,
                          right: 20,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(2),
                                bottomRight: Radius.circular(2)),
                            child: Container(
                              height: 4,
                              width: 15,
                              decoration: const BoxDecoration(
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Stack(
                      children: [
                        Container(
                          height: 28,
                          width: width / 5.5,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                            color: blue8ED0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/water_bottle.png",
                                scale: 3.5,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                // text:  customerData.dsrBottles.toString(),
                                text: '5',
                                fontSize: font16,
                                color: whiteFFFF,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: -2,
                          left: 15,
                          right: 15,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(2),
                                topRight: Radius.circular(2)),
                            child: Container(
                              height: 4,
                              width: 20,
                              decoration: const BoxDecoration(
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  width: 14,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        // width: width / 1.44,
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
                                text: customerData.customerName,
                                color: black0000,
                                fontweight: wt500,
                                fontSize: font13),
                            sizedBoxHT5,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: customerData.customerPhone,
                                        fontSize: font13,
                                        color: grey5A5A,
                                        textOverflow: TextOverflow
                                            .ellipsis, // Truncate with ellipsis if too long
                                      ),
                                      Text_Widget(
                                        text: customerData.customerId,
                                        fontSize: font13,
                                        color: grey5A5A,
                                        textOverflow: TextOverflow
                                            .ellipsis, // Truncate with ellipsis
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(
                        height: 13,
                      ),
                      FittedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.corporate_fare_outlined,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: customerData.buildingNo,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            customerData.floor.isNotEmpty
                                ? Container(
                                    margin: const EdgeInsets.only(left: 10),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5, horizontal: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: const Color.fromARGB(
                                          125, 244, 244, 245),
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/icons/stacks.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 2,
                                        ),
                                        Text_Widget(
                                          text: customerData.floor.toString(),
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            const SizedBox(
                              width: 10,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: 'Route',
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: customerData.route,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}

class TicketCard extends StatelessWidget {
  final TicketModelSm ticket;
  final double width;
  final bool showContactButtons;
  final bool isPending;
  final String? addedById;
  final String? addedByName;
  final String? addedByPhone;
  final String? region;
  final String? regionId;

  const TicketCard({
    super.key,
    required this.ticket,
    required this.width,
    this.showContactButtons = false,
    this.isPending = false,
    this.addedById,
    this.addedByName,
    this.addedByPhone,
    this.region,
    this.regionId,
  });

  @override
  Widget build(BuildContext context) {
    print(ticket.customerId);
    print(ticket.docId);
    print("ticket.customerId");
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      margin: const EdgeInsets.symmetric(vertical: 7),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          buildCallTypeWidget(ticket, width),
          const SizedBox(
            height: 8,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // Left Section: Customer Category
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    const Icon(
                      CupertinoIcons.person,
                      color: blue3F9D,
                      size: 13,
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: ticket.customerCategory == "Residence"
                            ? "Residence Customer"
                            : ticket.customerCategory == "shop"
                                ? "Shop"
                                : ticket.customerCategory,
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              if (ticket.callType == "SHIFT_LOCATION" && isPending)
                InkWell(
                  onTap: () {
                    var taskData =
                        CustomerCareTaskClass.fromJson(ticket.toMap());
                    callNext(
                        EditShiftLocationScreen(
                            taskData: taskData,
                            ticketModel: ticket,
                            addedById: addedById,
                            addedByName: addedByName,
                            addedByPhone: addedByPhone,
                            region: region,
                            regionId: regionId),
                        context);
                  },
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                    decoration: BoxDecoration(
                      color: blue008E,
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(
                          Icons.edit,
                          color: Colors.white,
                          size: 16,
                        ),
                        const SizedBox(width: 6),
                        Text(
                          "Edit",
                          style: GoogleFonts.inter(
                            color: Colors.white,
                            fontWeight: FontWeight.w500,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
            ],
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: SizedBox(
                      width: width * .74,
                      child: Text_Widget(
                        text: ticket.callType == "SHIFT_LOCATION"
                            ? (ticket.shiftedBuildingName ?? '')
                            : ticket.buildingName,
                        fontSize: font14,
                        fontweight: wt500,
                      ),
                    ),
                  )
                ],
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 10.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Column(
                  children: [
                    Stack(
                      children: [
                        Container(
                          height: 60,
                          width: width / 5.5,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(10),
                              topRight: Radius.circular(10),
                            ),
                            color: blue8ED0,
                          ),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Text_Widget(
                              //   text: ticket.roomNumber.isNotEmpty
                              //       ? 'Room'
                              //       : 'Floor',
                              //   fontSize: font14,
                              //   color: whiteFFFF,
                              //   fontweight: wt500,
                              // ),
                              Text_Widget(
                                text: 'Room',
                                fontSize: font14,
                                color: whiteFFFF,
                                fontweight: wt500,
                              ),
                              Builder(builder: (_) {
                                // final displayText = ticket.roomNumber.isNotEmpty
                                final displayText =
                                    ticket.callType == "SHIFT_LOCATION"
                                        ? (ticket.shiftedRoomNumber ?? '')
                                        : ticket.roomNumber.toString();
                                //     ?
                                // ticket.roomNumber.toString()
                                // : ticket.floor.toString();
                                final shortText = displayText.substring(
                                    0, displayText.length.clamp(0, 6));
                                return Text_Widget(
                                  text: shortText,
                                  fontSize: 20,
                                  fontweight: wt700,
                                  color: whiteFFFF,
                                );
                              }),
                            ],
                          ),
                        ),
                        Positioned(
                          top: -2,
                          left: 20,
                          right: 20,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                                bottomLeft: Radius.circular(2),
                                bottomRight: Radius.circular(2)),
                            child: Container(
                              height: 4,
                              width: 15,
                              decoration: const BoxDecoration(
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Stack(
                      children: [
                        Container(
                          height: 28,
                          width: width / 5.5,
                          decoration: const BoxDecoration(
                            borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(10),
                              bottomRight: Radius.circular(10),
                            ),
                            color: blue8ED0,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/water_bottle.png",
                                scale: 3.5,
                              ),
                              sizedBoxWT5,
                              Text_Widget(
                                text: ticket.dsrBottles.toString(),
                                fontSize: font16,
                                color: whiteFFFF,
                                fontweight: wt600,
                              ),
                            ],
                          ),
                        ),
                        Positioned(
                          bottom: -2,
                          left: 15,
                          right: 15,
                          child: ClipRRect(
                            borderRadius: const BorderRadius.only(
                                topLeft: Radius.circular(2),
                                topRight: Radius.circular(2)),
                            child: Container(
                              height: 4,
                              width: 20,
                              decoration: const BoxDecoration(
                                color: whiteFFFF,
                              ),
                            ),
                          ),
                        )
                      ],
                    ),
                  ],
                ),
                const SizedBox(
                  width: 14,
                ),
                Expanded(
                  child: Column(
                    children: [
                      Container(
                        // width: width / 1.44,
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
                                text: ticket.customerName,
                                color: black0000,
                                fontweight: wt500,
                                fontSize: font13),
                            sizedBoxHT5,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Flexible(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                        text: ticket.customerPhone,
                                        fontSize: font13,
                                        color: grey5A5A,
                                        textOverflow: TextOverflow
                                            .ellipsis, // Truncate with ellipsis if too long
                                      ),
                                      Text_Widget(
                                        text: ticket.customerCode.isNotEmpty
                                            ? ticket.customerCode
                                            : ticket.customerId,
                                        fontSize: font13,
                                        color: grey5A5A,
                                        textOverflow: TextOverflow
                                            .ellipsis, // Truncate with ellipsis
                                      )
                                    ],
                                  ),
                                ),
                                Text_Widget(
                                  text:
                                      "${ticket.customerPrice.toStringAsFixed(2)} AED",
                                  fontSize: 13.5,
                                  fontweight: wt600,
                                  color: blue3F9D,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      if (ticket.calledStatus == "Rescheduled" &&
                          ticket.rescheduledDate != null)
                        Padding(
                          padding: const EdgeInsets.symmetric(
                              vertical: 4, horizontal: 4),
                          child: Container(
                            padding: const EdgeInsets.all(8),
                            decoration: BoxDecoration(
                              color: Colors.orange.shade50,
                              borderRadius: BorderRadius.circular(8),
                              border: Border.all(color: Colors.orange.shade200),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    const Icon(Icons.event_repeat,
                                        color: Colors.orange, size: 16),
                                    const SizedBox(width: 6),
                                    Text(
                                      "Rescheduled: ${DateFormat('dd-MM-yyyy').format(ticket.rescheduledDate!)}",
                                      style: TextStyle(
                                        color: Colors.orange.shade900,
                                        fontSize: 12,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ],
                                ),
                                if (ticket.rescheduledRemark != null &&
                                    ticket.rescheduledRemark!.isNotEmpty)
                                  Padding(
                                    padding:
                                        const EdgeInsets.only(top: 4, left: 22),
                                    child: Text(
                                      "Remark: ${ticket.rescheduledRemark}",
                                      style: TextStyle(
                                        color: Colors.orange.shade800,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ),
                              ],
                            ),
                          ),
                        ),
                      const SizedBox(
                        height: 13,
                      ),
                      FittedBox(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 5, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  const Icon(
                                    Icons.corporate_fare_outlined,
                                    color: black0000,
                                    size: 14,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: ticket.callType == "SHIFT_LOCATION"
                                        ? ('' ?? ticket.buildingNumber)
                                        : ticket.buildingNumber,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                            ticket.floor.isNotEmpty
                                ? Container(
                                    margin: const EdgeInsets.only(left: 10),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 5, horizontal: 8),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: const Color.fromARGB(
                                          125, 244, 244, 245),
                                    ),
                                    child: Row(
                                      children: [
                                        Image.asset(
                                          "assets/icons/stacks.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 2,
                                        ),
                                        Text_Widget(
                                          text: ticket.callType ==
                                                  "SHIFT_LOCATION"
                                              ? (ticket.shiftedFloor ?? '')
                                              : ticket.floor.toString(),
                                          fontSize: font14,
                                          fontweight: wt500,
                                        ),
                                      ],
                                    ),
                                  )
                                : const SizedBox.shrink(),
                            const SizedBox(
                              width: 10,
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  vertical: 4, horizontal: 8),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: const Color.fromARGB(125, 244, 244, 245),
                              ),
                              child: Row(
                                children: [
                                  Text_Widget(
                                    text: 'Route',
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  const SizedBox(
                                    width: 2,
                                  ),
                                  Text_Widget(
                                    text: ticket.callType == "SHIFT_LOCATION"
                                        ? (ticket.shiftedRoute! ?? '')
                                        : ticket.routeNumber,

                                    // ticket.floor.toString(),
                                    // ticket.callType == "SHIFT_LOCATION" ?
                                    // ticket.shiftedRoute:
                                    //
                                    // ticket.routeNumber,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          if (ticket.customerMessage.isNotEmpty)
            Align(
              alignment: Alignment.centerLeft,
              child: Padding(
                padding: const EdgeInsets.only(top: 8.0),
                child: Text(
                  "Customer Message : ${ticket.customerMessage}",
                  style: GoogleFonts.inter(
                    fontSize: 14,
                    color: blue008E,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          if ((ticket.callType == "LostAgreement" ||
              ticket.callType == "LostAdjustment" ||
              ticket.callType == "CancelAgreement")) ...[
            if (ticket.salesManagerRemark != null &&
                ticket.salesManagerRemark!.trim().isNotEmpty &&
                ticket.salesManagerRemark != '-')
              Align(
                alignment: Alignment.centerLeft,
                child: Container(
                  width: double.infinity,
                  margin: const EdgeInsets.only(top: 8.0),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                  decoration: BoxDecoration(
                    color: blueF3FF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: "Remark: ",
                        fontSize: font12,
                        fontweight: wt600,
                        color: blue3F9D,
                      ),
                      Expanded(
                        child: Text_Widget(
                          text: ticket.salesManagerRemark!,
                          fontSize: font12,
                          fontweight: wt400,
                          color: black0000,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
          sizedBoxHT10,
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              Text_Widget(
                text: ticket.calledStatus == "Completed" &&
                        ticket.completedDate != null
                    ? outputDateTimeFormat.format(ticket.completedDate!)
                    : outputDateTimeFormat.format(ticket.createdAt.toDate()),
                fontSize: 13,
                color: grey8585,
                fontweight: wt500,
              ),
            ],
          ),
          if ((ticket.orderedProducts != null &&
                  ticket.orderedProducts!.isNotEmpty) &&
              ticket.fromCustomer == 'YES') ...[
            const SizedBox(height: 6),
            Align(
              alignment: Alignment.centerLeft,
              child: Wrap(
                spacing: 6,
                runSpacing: 6,
                children: ticket.orderedProducts!.map((product) {
                  return Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: blueF3FF,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text_Widget(
                          text: product['name'] ?? '',
                          fontSize: font12,
                          color: blue3F9D,
                          fontweight: wt500,
                        ),
                        const SizedBox(width: 5),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 6, vertical: 2),
                          decoration: BoxDecoration(
                            color: blue3F9D,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text_Widget(
                            text: 'x${product['quantity'] ?? 0}',
                            fontSize: font11,
                            color: whiteFFFF,
                            fontweight: wt600,
                          ),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),
            ),
          ],
        ],
      ),
    );
  }

  // small helper for chips
  Widget _buildChip({Widget? icon, required String text, EdgeInsets? margin}) {
    return Container(
      margin: margin,
      padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: const Color.fromARGB(125, 244, 244, 245),
      ),
      child: Row(
        children: [
          if (icon != null) ...[
            icon,
            const SizedBox(width: 2),
          ],
          Text_Widget(
            text: text,
            fontSize: font14,
            fontweight: wt500,
          ),
        ],
      ),
    );
  }

  Widget buildCallTypeWidget(TicketModelSm ticket, double width) {
    final mainIssueLower = ticket.mainIssue.trim().toLowerCase();
    final isQuality = ticket.callType.trim().toLowerCase() == 'quality' ||
        mainIssueLower == 'quality' ||
        (mainIssueLower != 'other' &&
            (ticket.subIssue.trim().toLowerCase() == 'water quality' ||
                ticket.subIssue.trim().toLowerCase() == 'bottle quality'));

    if (isQuality) {
      return Column(
        children: [
          Row(
            children: [
              const Icon(
                Icons.find_replace,
                size: 30,
                color: Colors.red,
              ),
              const SizedBox(width: 6),
              Expanded(
                child: Text_Widget(
                  text: "Quality",
                  fontSize: font15,
                  color: Colors.black87,
                  fontweight: wt500,
                ),
              ),
            ],
          ),
          Row(
            children: [
              SizedBox(width: width * .085),
              Expanded(
                child: Text_Widget(
                  text: ticket.subIssue.isNotEmpty
                      ? ticket.subIssue
                      : (ticket.bottleType != null &&
                              ticket.bottleType!.isNotEmpty &&
                              ticket.bottleType != '-'
                          ? ticket.bottleType!
                          : 'Water Quality'),
                  fontSize: font12,
                  color: Colors.black87,
                  fontweight: wt400,
                ),
              ),
            ],
          ),
        ],
      );
    }

    switch (ticket.callType) {
      case "SHIFT_LOCATION":
        return _buildRowWithIcon(
          icon: Image.asset('assets/icons/shiftLocation.png', scale: 3),
          text: "Shift customer",
          fontSize: font15,
          color: Colors.black87,
          fontWeight: wt500,
        );
      case "NEW CUSTOMER":
        return _buildRowWithIcon(
          icon: Image.asset('assets/icons/newCustomerBlkColor.png', scale: 3),
          text: "New Enquiry",
          fontSize: font15,
          color: Colors.black87,
          fontWeight: wt500,
        );
      case "EXISTING CUSTOMER":
      case "EXISTING_CUSTOMER":
        return _buildRowWithIcon(
          icon: Image.asset('assets/icons/newCustomerBlkColor.png', scale: 3),
          text: "Existing Customer",
          fontSize: font15,
          color: Colors.black87,
          fontWeight: wt500,
        );
      case "NEW_CONNECTION":
        return _buildRowWithIcon(
          icon: Image.asset('assets/icons/newCustomerBlkColor.png', scale: 3),
          text: "New connection",
          fontSize: font15,
          color: Colors.black87,
          fontWeight: wt500,
        );

      case "OTHERCALL":
        return Column(
          children: [
            Row(
              children: [
                const CircleAvatar(
                  radius: 15,
                  backgroundColor: greyE8E8,
                  child: Icon(Icons.call, size: 18),
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "Other call",
                    fontSize: font14,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                SizedBox(width: width * .085),
                Expanded(
                  child: Text_Widget(
                    text: ticket.complaintBrief,
                    fontSize: font12,
                    color: Colors.black87,
                    fontweight: wt400,
                  ),
                ),
              ],
            ),
          ],
        );

      case "PRODUCT RETURN":
        return Column(
          children: [
            Row(
              children: [
                Image.asset('assets/icons/return_product_img.png', scale: 5),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "Return Product",
                    fontSize: font15,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                SizedBox(width: width * .085),
                Expanded(
                  child: Text_Widget(
                    text: ticket.complaintBrief,
                    fontSize: font12,
                    color: Colors.black87,
                    fontweight: wt400,
                  ),
                ),
              ],
            ),
          ],
        );

      case "Replacement":
        return Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.find_replace,
                  size: 30,
                  color: Colors.red,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "Replacement",
                    fontSize: font15,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: width * .085),
                Expanded(
                  child: Text_Widget(
                    text: ticket.bottleType ?? '',
                    fontSize: font12,
                    color: Colors.black87,
                    fontweight: wt400,
                  ),
                ),
              ],
            ),
          ],
        );

      case "LostAdjustment":
        return Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.question_mark,
                  size: 30,
                  color: Colors.red,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "Lost Adjustment",
                    fontSize: font15,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: width * .085),
                // Expanded(
                //   child: Text_Widget(
                //     text: ticket.bottleType??'',
                //     fontSize: font12,
                //     color: Colors.black87,
                //     fontweight: wt400,
                //   ),
                // ),
              ],
            ),
          ],
        );

      case "LostAgreement":
        return Column(
          children: [
            Row(
              children: [
                const Icon(
                  Icons.do_disturb_alt_rounded,
                  size: 30,
                  color: Colors.red,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "Lost Agreement",
                    fontSize: font15,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
          ],
        );

      case "CancelAgreement":
        return Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.cancel,
                  size: 30,
                  color: Colors.red,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "Cancel Agreement",
                    fontSize: font15,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: width * .085),
                // Expanded(
                //   child: Text_Widget(
                //     text: ticket.bottleType??'',
                //     fontSize: font12,
                //     color: Colors.black87,
                //     fontweight: wt400,
                //   ),
                // ),
              ],
            ),
          ],
        );

      case 'Quality':
        return Column(
          children: [
            Row(
              children: [
                Icon(
                  Icons.find_replace,
                  size: 30,
                  color: Colors.red,
                ),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "Quality",
                    fontSize: font15,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
            Row(
              children: [
                SizedBox(width: width * .085),
                Expanded(
                  child: Text_Widget(
                    text: ticket.subIssue.isNotEmpty
                        ? ticket.subIssue
                        : (ticket.bottleType != null && ticket.bottleType != '-'
                            ? ticket.bottleType!
                            : 'Water Quality'),
                    fontSize: font12,
                    color: Colors.black87,
                    fontweight: wt400,
                  ),
                ),
              ],
            ),
          ],
        );

      case 'ENQUIRY':
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Image.asset('assets/icons/newCustomerBlkColor.png', scale: 3),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: "New Customer",
                    fontSize: font15,
                    color: Colors.black87,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
          ],
        );

      default:
        return Column(
          children: [
            Row(
              children: [
                Image.asset('assets/leakage.png', scale: 3),
                const SizedBox(width: 6),
                Expanded(
                  child: Text_Widget(
                    text: ticket.mainIssue.isNotEmpty
                        ? ticket.mainIssue
                        : "Ticket Raise",
                    fontSize: font14,
                    color: Colors.red,
                    fontweight: wt500,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 5),
            Row(
              children: [
                SizedBox(width: width * .085),
                Expanded(
                  child: Text_Widget(
                    text: (ticket.subIssue.isNotEmpty && ticket.subIssue != '-')
                        ? ticket.subIssue
                        : (ticket.complaintDetails != null &&
                                ticket.complaintDetails != '-' &&
                                ticket.complaintDetails!.isNotEmpty
                            ? ticket.complaintDetails!
                            : (ticket.complaintBrief.isNotEmpty
                                ? ticket.complaintBrief
                                : ticket.customerMessage)),
                    fontSize: font12,
                    color: Colors.black87,
                    fontweight: wt400,
                  ),
                ),
              ],
            ),
          ],
        );
    }
  }

  /// helper method for reusable rows
  Widget _buildRowWithIcon({
    required Widget icon,
    required String text,
    required double fontSize,
    required Color color,
    required FontWeight fontWeight,
  }) {
    return Column(
      children: [
        Row(
          children: [
            icon,
            const SizedBox(width: 6),
            Expanded(
              child: Text_Widget(
                text: text,
                fontSize: fontSize,
                color: color,
                fontweight: fontWeight,
              ),
            ),
          ],
        ),
        const SizedBox(height: 5),
      ],
    );
  }
}

void showOtherCallCompletedDialog(BuildContext context, String taskId) {
  showDialog(
    context: context,
    builder: (BuildContext dialogContext) {
      return AlertDialog(
        backgroundColor: Colors.white,
        title: Text(
          'Success!',
          style: GoogleFonts.poppins(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        content: SizedBox(
          width: double.maxFinite,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // Date Picker Section
              const Text_Widget(
                  text: 'Task has been completed and submitted successfully.',
                  fontSize: 14),

              const SizedBox(height: 17),

              // Remark Text Field Section
              Consumer<SalesManProvider>(
                  builder: (context45, salesmanPro, child) {
                return TextFormField(
                  controller: salesmanPro.otherCallRemarkCt,
                  keyboardType: TextInputType.multiline,
                  minLines: 2,
                  decoration: InputDecoration(
                    contentPadding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    fillColor: whiteFFFF,
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderSide: BorderSide(color: Colors.grey.shade300),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderSide: const BorderSide(color: blue3F9D),
                      borderRadius: BorderRadius.circular(14),
                    ),
                    hintText: 'Enter remarks...',
                    hintStyle: const TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 4,
                );
              }),
            ],
          ),
        ),
        actions: [
          // Cancel Button
          Container(
            margin: const EdgeInsets.only(right: 8),
            height: 40,
            width: 95,
            decoration: BoxDecoration(
              border: Border.all(color: blue3F9D),
              borderRadius: BorderRadius.circular(
                10,
              ),
            ),
            child: TextButton(
              onPressed: () => Navigator.of(dialogContext).pop(),
              child: Text(
                'Cancel',
                style: GoogleFonts.poppins(
                  color: blue3F9D,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ),
          // Save Button
          Consumer<SalesManProvider>(builder: (context, salesmanPro, child) {
            return Container(
              height: 40,
              width: 100,
              decoration: BoxDecoration(
                color: blue3F9D,
                border: Border.all(color: blue3F9D),
                borderRadius: BorderRadius.circular(
                  10,
                ),
              ),
              child: TextButton(
                onPressed: () {
                  salesmanPro.addOtherCallCompletedStatus(taskId);
                  finish(context);
                },
                child: Text(
                  'Submit',
                  style: GoogleFonts.poppins(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            );
          }),
        ],
      );
    },
  );
}

void showRescheduleDialog(
    BuildContext context,
    String taskId,
    SalesManProvider sPro,
    String regionId,
    String addedRoute,
    String fromWhere,
    String addedById,
    String category) {
  final serviceController =
      Provider.of<Servicerequestcontrollers>(context, listen: false);
  final DateTime tomorrow = DateTime(
      DateTime.now().year, DateTime.now().month, DateTime.now().day + 1);
  DateTime selectedDate = tomorrow;
  final TextEditingController remarkController = TextEditingController();
  String? selectedReason;
  bool isSubmitting = false;

  sPro.fetchRescheduleRemarks();

  showDialog(
    context: context,
    builder: (context) {
      return StatefulBuilder(
        builder: (context, setState) {
          final DateTime tomorrowDate = DateTime(DateTime.now().year,
              DateTime.now().month, DateTime.now().day + 1);
          return Dialog(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            child: SingleChildScrollView(
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Reschedule Task",
                      style: GoogleFonts.poppins(
                        fontSize: 24,
                        fontWeight: FontWeight.w600,
                        color: const Color(0xFF101828),
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      "Select a new date and provide any additional context for the rescheduling.",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        color: const Color(0xFF667085),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Text(
                      "New Date",
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w500,
                        color: const Color(0xFF344054),
                      ),
                    ),
                    const SizedBox(height: 8),
                    InkWell(
                      onTap: () async {
                        final DateTime? picked = await showDatePicker(
                          context: context,
                          initialDate: selectedDate.isBefore(tomorrowDate)
                              ? tomorrowDate
                              : selectedDate,
                          firstDate: tomorrowDate,
                          lastDate:
                              DateTime.now().add(const Duration(days: 365)),
                        );
                        if (picked != null) {
                          setState(() {
                            selectedDate = picked;
                          });
                        }
                      },
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 12),
                        decoration: BoxDecoration(
                          color: const Color(0xFFEFF4FF),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: const Color(0xFFD0D5DD)),
                        ),
                        child: Row(
                          children: [
                            const Icon(Icons.calendar_today_outlined,
                                color: Color(0xFF0061A4), size: 20),
                            const SizedBox(width: 12),
                            Text(
                              "Select Date: ${DateFormat('dd-MM-yyyy').format(selectedDate)}",
                              style: GoogleFonts.poppins(
                                fontSize: 14,
                                color: const Color(0xFF101828),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Row(
                      children: [
                        Text(
                          "Remark",
                          style: GoogleFonts.poppins(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF344054),
                          ),
                        ),
                        const Text(
                          " *",
                          style: TextStyle(
                            color: Colors.red,
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Consumer<SalesManProvider>(
                      builder: (context, salesmanPro, child) {
                        if (salesmanPro.isRescheduleRemarksLoading &&
                            salesmanPro.rescheduleRemarkOptions.isEmpty) {
                          return const Center(
                            child: Padding(
                              padding: EdgeInsets.symmetric(vertical: 10),
                              child: SizedBox(
                                height: 20,
                                width: 20,
                                child:
                                    CircularProgressIndicator(strokeWidth: 2),
                              ),
                            ),
                          );
                        }
                        final reasons = salesmanPro.rescheduleRemarkOptions;
                        return Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 12, vertical: 4),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: const Color(0xFFD0D5DD)),
                          ),
                          child: DropdownButtonHideUnderline(
                            child: DropdownButton<String>(
                              isExpanded: true,
                              itemHeight: null,
                              value: (selectedReason != null &&
                                      reasons.contains(selectedReason))
                                  ? selectedReason
                                  : null,
                              hint: Text(
                                "Select a reason...",
                                style: GoogleFonts.poppins(
                                  fontSize: 14,
                                  color: const Color(0xFF98A2B3),
                                ),
                              ),
                              icon: const Icon(
                                Icons.keyboard_arrow_down,
                                color: Color(0xFF667085),
                              ),
                              selectedItemBuilder: (BuildContext context) {
                                return reasons.map((String reason) {
                                  return Container(
                                    alignment: Alignment.centerLeft,
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    child: Text(
                                      reason,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: const Color(0xFF101828),
                                      ),
                                      softWrap: true,
                                    ),
                                  );
                                }).toList();
                              },
                              items: reasons.map((String reason) {
                                return DropdownMenuItem<String>(
                                  value: reason,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 8.0),
                                    child: Text(
                                      reason,
                                      style: GoogleFonts.poppins(
                                        fontSize: 14,
                                        color: const Color(0xFF101828),
                                      ),
                                      softWrap: true,
                                    ),
                                  ),
                                );
                              }).toList(),
                              onChanged: (String? newValue) {
                                setState(() {
                                  selectedReason = newValue;
                                  if (selectedReason?.toLowerCase() !=
                                      "other") {
                                    remarkController.clear();
                                  }
                                });
                              },
                            ),
                          ),
                        );
                      },
                    ),
                    if (selectedReason?.toLowerCase() == "other") ...[
                      const SizedBox(height: 12),
                      TextField(
                        controller: remarkController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          hintText: "Type your reason...",
                          hintStyle: GoogleFonts.poppins(
                            fontSize: 14,
                            color: const Color(0xFF98A2B3),
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xFFD0D5DD)),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xFFD0D5DD)),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                            borderSide:
                                const BorderSide(color: Color(0xFF0061A4)),
                          ),
                        ),
                      ),
                    ],
                    const SizedBox(height: 32),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        TextButton(
                          onPressed: isSubmitting
                              ? null
                              : () => Navigator.pop(context),
                          child: Text(
                            "Cancel",
                            style: GoogleFonts.poppins(
                              fontSize: 16,
                              fontWeight: FontWeight.w500,
                              color: isSubmitting
                                  ? const Color(0xFF98A2B3)
                                  : const Color(0xFF475467),
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        SizedBox(
                          width: 160,
                          child: ElevatedButton(
                            onPressed: isSubmitting
                                ? null
                                : () async {
                              if (isSubmitting) return;
                              String finalRemark = "";
                              if (selectedReason == null ||
                                  selectedReason!.isEmpty) {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(
                                    content: Text("Please select a remark"),
                                  ),
                                );
                                return;
                              }
                              if (selectedReason!.toLowerCase() == "other") {
                                if (remarkController.text.trim().isEmpty) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text("Please enter the reason"),
                                    ),
                                  );
                                  return;
                                }
                                finalRemark = remarkController.text.trim();
                              } else {
                                finalRemark = selectedReason!;
                              }

                              final messenger = ScaffoldMessenger.of(context);
                              final navigator = Navigator.of(context);

                              final today = DateTime(DateTime.now().year,
                                  DateTime.now().month, DateTime.now().day);
                              final targetDateOnly = DateTime(selectedDate.year,
                                  selectedDate.month, selectedDate.day);
                              if (!targetDateOnly.isAfter(today)) {
                                messenger.showSnackBar(
                                  const SnackBar(
                                    content: Text(
                                        "Same day reschedule is not allowed. Please select a future date."),
                                  ),
                                );
                                return;
                              }

                              setState(() {
                                isSubmitting = true;
                              });

                              try {
                                await sPro.rescheduleTicketTask(
                                    taskId, selectedDate, finalRemark);

                                // Refresh both lists using the passed parameters
                                await sPro.fetchAssignedPendingTasks(
                                    regionId, addedRoute, fromWhere, addedById,
                                    status: category);
                                await serviceController
                                    .fetchPendingServiceRequests(
                                        addedRoute, regionId);
                                if (category == "Rescheduled") {
                                  await serviceController
                                      .fetchRescheduledServiceRequests(
                                          addedRoute, regionId);
                                }

                                navigator.pop();
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text(
                                        "Task rescheduled to ${DateFormat('dd-MM-yyyy').format(selectedDate)} successfully"),
                                    backgroundColor: Colors.green,
                                  ),
                                );
                              } catch (e) {
                                if (context.mounted) {
                                  setState(() {
                                    isSubmitting = false;
                                  });
                                }
                                messenger.showSnackBar(
                                  SnackBar(
                                    content: Text("Failed to reschedule: $e"),
                                    backgroundColor: Colors.red,
                                  ),
                                );
                              }
                            },
                            style: ElevatedButton.styleFrom(
                              backgroundColor: const Color(0xFF0061A4),
                              shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8)),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              elevation: 0,
                            ),
                            child: isSubmitting
                                ? const SizedBox(
                                    height: 20,
                                    width: 20,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      valueColor: AlwaysStoppedAnimation<Color>(
                                          Colors.white),
                                    ),
                                  )
                                : Text(
                                    "Reschedule",
                                    style: GoogleFonts.poppins(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w500,
                                      color: Colors.white,
                                    ),
                                  ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      );
    },
  );
}

void showLoaderDialog(BuildContext context) {
  showDialog(
    context: context,
    barrierDismissible: false,
    builder: (BuildContext context) {
      return Center(
        child: Image.asset(
          'assets/loading-ezgif.com-gif-to-webp-converter.webp',
          height: 300,
          width: 300,
        ),
      );
    },
  );
}

CustomerDetailsModel _updateCustomerDetailsWithTicket(
    CustomerDetailsModel customerDetailsModel, TicketModelSm myTicketModelSm) {
  return customerDetailsModel.copyWith(
    name: myTicketModelSm.customerName.isNotEmpty
        ? myTicketModelSm.customerName
        : null,
    phone: myTicketModelSm.customerPhone.isNotEmpty
        ? myTicketModelSm.customerPhone
        : null,
    route: myTicketModelSm.routeNumber.isNotEmpty
        ? myTicketModelSm.routeNumber
        : null,
    buildingName: myTicketModelSm.buildingName.isNotEmpty
        ? myTicketModelSm.buildingName
        : null,
    buildingNumber: myTicketModelSm.buildingNumber.isNotEmpty
        ? myTicketModelSm.buildingNumber
        : null,
    floor: myTicketModelSm.floor.isNotEmpty ? myTicketModelSm.floor : null,
    roomNumber: myTicketModelSm.roomNumber.isNotEmpty
        ? myTicketModelSm.roomNumber
        : null,
    customerPrice: myTicketModelSm.customerPrice > 0
        ? myTicketModelSm.customerPrice
        : null,
    buildingLocation: myTicketModelSm.buildingLocation?.isNotEmpty == true
        ? myTicketModelSm.buildingLocation
        : null,
    location:
        myTicketModelSm.location.isNotEmpty ? myTicketModelSm.location : null,
    mainRoad:
        myTicketModelSm.mainRoad.isNotEmpty ? myTicketModelSm.mainRoad : null,
    streetName: myTicketModelSm.streetName.isNotEmpty
        ? myTicketModelSm.streetName
        : null,
    whatsappNumber: myTicketModelSm.customerWhatsapp?.isNotEmpty == true
        ? myTicketModelSm.customerWhatsapp
        : null,
    email: myTicketModelSm.emailId?.isNotEmpty == true
        ? myTicketModelSm.emailId
        : null,
    remarks: myTicketModelSm.remarks?.isNotEmpty == true
        ? myTicketModelSm.remarks
        : null,
    latitude: (myTicketModelSm.latitude != null &&
            myTicketModelSm.latitude! > 0)
        ? myTicketModelSm.latitude
        : parseLatLngFromUrlOrText(myTicketModelSm.buildingLocation)?.latitude,
    longitude: (myTicketModelSm.longitude != null &&
            myTicketModelSm.longitude! > 0)
        ? myTicketModelSm.longitude
        : parseLatLngFromUrlOrText(myTicketModelSm.buildingLocation)?.longitude,
  );
}
