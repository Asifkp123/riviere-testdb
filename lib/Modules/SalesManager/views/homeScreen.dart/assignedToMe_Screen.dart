import 'dart:convert';
import 'dart:typed_data';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../modalClass/modalClass.dart';
import '../Customers/widgets/CustomCustomersTabBar.dart';
import 'cutomerDetailsReplacement.dart';
import 'editShiftLocationScreen.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/AddEnquiryScreen/enquiryButtonTab_Screen.dart';

class AssignedToMeScreen extends StatefulWidget {
  final String addedById;
  final String addedByName;
  final String addedByPhone;
  final String addedRegion;
  final String regionId;
  const AssignedToMeScreen({
    super.key,
    required this.addedById,
    required this.addedByName,
    required this.addedByPhone,
    required this.addedRegion,
    required this.regionId,
  });

  @override
  State<AssignedToMeScreen> createState() => _AssignedToMeScreenState();
}

class _AssignedToMeScreenState extends State<AssignedToMeScreen> {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mainProvider = Provider.of<MainProvider>(context, listen: false);
      final salesManagerProvider =
          Provider.of<SalesManagerHomeScreenProvider>(context, listen: false);
      salesManagerProvider.setTodayFilter();
      String selectedCategory =
          mainProvider.selectedRouteCategoryForAssignedToMe;
      if (selectedCategory == "Pending" || selectedCategory == "Reassigned") {
        salesManagerProvider.fetchCustomerTask(widget.addedById,
            regionIdParam: widget.regionId);
      } else if (selectedCategory == "Assigned") {
        salesManagerProvider.fetchCustomerTaskAssigned(widget.addedById,
            regionIdParam: widget.regionId);
      } else if (selectedCategory == "Completed") {
        salesManagerProvider.fetchCustomerTaskCompleted(widget.addedById,
            regionIdParam: widget.regionId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: "Tasks",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            finish(context);
            // Navigator.pushAndRemoveUntil(
            //   context,
            //   MaterialPageRoute(
            //       builder: (context) => SalesManagerNavBarScreen(addedByName: addedByName,addedById: addedById,addedByPhone: addedByPhone,salesmanRegion:addedRegion, sMRegionId: regionId,)),
            //       (route) => false,
            // );
          },
        ),
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Consumer2<MainProvider, SalesManagerHomeScreenProvider>(
                builder: (context, value, salesManagerProvider, _) {
              String selectedCategoryForAssignedToMe =
                  value.selectedRouteCategoryForAssignedToMe;
              return Column(
                children: [
                  CustomCustomerTabBarSm(
                    categories: const ["Pending", "Reassigned", "Assigned", "Completed"],
                    selectedCategory: selectedCategoryForAssignedToMe,
                    onCategorySelected: (category) {
                      value.setRouteForAssignedToMeCategory(category);
                    },
                    onTabIndexChanged: (index) async {
                      value.setPageIndex(index);
                      if (index == 0 || index == 1) {
                        salesManagerProvider.fetchCustomerTask(widget.addedById,
                            regionIdParam: widget.regionId);
                      } else if (index == 2) {
                        salesManagerProvider.fetchCustomerTaskAssigned(
                            widget.addedById,
                            regionIdParam: widget.regionId);
                      } else if (index == 3) {
                        salesManagerProvider.fetchCustomerTaskCompleted(
                            widget.addedById,
                            regionIdParam: widget.regionId);
                      }
                    },
                  ),
                  const SizedBox(
                    height: 16,
                  ),
                  GestureDetector(
                    onTap: () {
                      salesManagerProvider.selectTaskFilterDate(
                        context: context,
                        staffId: widget.addedById,
                        status: selectedCategoryForAssignedToMe,
                        regionId: widget.regionId,
                      );
                    },
                    child: Align(
                      alignment: Alignment.centerLeft,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 10, horizontal: 16),
                        margin: const EdgeInsets.symmetric(horizontal: 15),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text_Widget(
                              text: salesManagerProvider
                                      .dateController.text.isEmpty
                                  ? "Select Date"
                                  : salesManagerProvider.dateController.text,
                              fontSize: 14,
                            ),
                            const SizedBox(width: 8),
                            if (salesManagerProvider
                                .dateController.text.isNotEmpty)
                              GestureDetector(
                                onTap: () {
                                  salesManagerProvider.clearTaskDateFilter(
                                    widget.addedById,
                                    selectedCategoryForAssignedToMe,
                                    regionId: widget.regionId,
                                  );
                                },
                                child: const Icon(Icons.close,
                                    color: Colors.red, size: 18),
                              )
                            else
                              const Icon(Icons.calendar_month,
                                  color: Colors.grey, size: 18),
                          ],
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 10),
                  _getContentForSelectedCategoryForSalesManagerRouter(
                      selectedCategoryForAssignedToMe,
                      context,
                      widget.addedById,
                      widget.addedByName,
                      widget.addedByPhone,
                      widget.addedRegion,
                      widget.regionId),
                ],
              );
            }),
          ),
        ));
  }
}

///for shift Customer

Widget pending(
    BuildContext context,
    String addedById,
    String addedByName,
    String addedByPhone,
    String addedRegion,
    String regionId,
    String from,
    int tabIndex) {
  final validTypes = [
    "Replacement",
    "Service Issue",
    "Quality",
    "Equipment Issue",
    "Support Agent",
    "Other",
    "LostAdjustment",
    "CancelAgreement",
    "LostAgreement"
  ];

  var height = MediaQuery.of(context).size.height;
  var width = MediaQuery.of(context).size.width;

  const String addedByType = "Customer Care";

  return Expanded(
    child: Consumer<SalesManagerHomeScreenProvider>(
        builder: (context, provider, child) {
      if (provider.pendingPhoneOrdersLoading) {
        return Center(
          child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5),
        );
      }

      final List<CustomerCareTaskClass> rawList;
      if (from == "Pending") {
        rawList = provider.filteredPendingCustomerCareList
            .where((t) =>
                t.acknowledgmentStatus != 'REJECTED' &&
                t.callTypeStatus != 'REASSIGN')
            .toList();
      } else if (from == "Reassigned") {
        rawList = provider.filteredPendingCustomerCareList
            .where((t) =>
                t.acknowledgmentStatus == 'REJECTED' ||
                t.callTypeStatus == 'REASSIGN')
            .toList();
      } else if (from == "Assigned") {
        rawList = provider.filteredAssignedCustomerCareList;
      } else {
        rawList = provider.filteredCompletedCustomerCareList;
      }

      final hasLostCases = rawList.any((t) =>
          t.callType == "LostAdjustment" || t.callType == "LostAgreement");

      final tasksToShow = hasLostCases
          ? rawList
              .fold<Map<String, CustomerCareTaskClass>>({}, (map, item) {
                if (item.callType == "LostAdjustment" ||
                    item.callType == "LostAgreement") {
                  String uniqueKey = "${item.customerId}_${item.callType}";
                  map[uniqueKey] = item;
                } else {
                  map[item.id] = item;
                }
                return map;
              })
              .values
              .toList()
          : rawList;

      return tasksToShow.isEmpty
          ? Text("No Tasks")
          : ListView.builder(
              shrinkWrap: true,
              itemCount: tasksToShow.length,
              physics: const BouncingScrollPhysics(),
              // padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 8),
              itemBuilder: (context, index) {
                print(index);
                print("index");
                final task = tasksToShow[index];
                bool isThisTaskUpdating =
                    provider.updatingTaskIds.contains(task.id);
                return Consumer<MainProvider>(builder: (context, mainPro, _) {
                  print(task.callType);
                  return InkWell(
                    onTap: () {
                      if (((task.callType == "Replacement" ||
                                  task.callType == "Quality") &&
                              task.callTypeStatus != "COMPLETED" &&
                              from != "Assigned") ||
                          from == "Completed") {
                        provider.weeklyAverageConsumption(task.customerId);
                        provider.setInitialCount(task.bottleCount!.toInt());
                        callNext(
                            CustomerDetailsScreenReplacement(
                                customerData: task),
                            context);
                      }
                      if (task.callType == "PHONEORDER") {
                        callNext(
                            CustomerDetailsScreen(customerData: task), context);
                      }
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.1),
                            spreadRadius: 1,
                            blurRadius: 4,
                            offset: const Offset(0, 2),
                          ),
                        ],
                      ),
                      child: Column(
                        // mainAxisAlignment: MainAxisAlignment.start,
                        // crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 9, vertical: 4),
                                decoration: BoxDecoration(
                                  color: blueFAFC,
                                  borderRadius: BorderRadius.circular(18),
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      _getIconForCallType(task.callType),
                                      color: blue2C3F,
                                      size: 18,
                                    ),
                                    const SizedBox(width: 6),
                                    Text(
                                      task.callType,
                                      style: GoogleFonts.inter(
                                        color: blue2C3F,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 11,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              if (from == "Completed" ||
                                  task.callTypeStatus == "COMPLETED" ||
                                  task.calledStatus?.toUpperCase() == "COMPLETED")
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 9, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.green.shade50,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(color: Colors.green.shade300),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.check_circle,
                                          color: Colors.green.shade700, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        "Completed",
                                        style: GoogleFonts.inter(
                                          color: Colors.green.shade700,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else if (task.acknowledgmentStatus == 'REJECTED' ||
                                  task.callTypeStatus == 'REASSIGN')
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 9, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.red.shade50,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(color: Colors.red.shade300),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.cancel,
                                          color: Colors.red.shade700, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        "Rejected",
                                        style: GoogleFonts.inter(
                                          color: Colors.red.shade700,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else if (from == "Assigned")
                                Container(
                                  padding: const EdgeInsets.symmetric(
                                      horizontal: 9, vertical: 4),
                                  decoration: BoxDecoration(
                                    color: Colors.blue.shade50,
                                    borderRadius: BorderRadius.circular(18),
                                    border: Border.all(color: Colors.blue.shade300),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Icon(Icons.check_circle_outline,
                                          color: Colors.blue.shade700, size: 14),
                                      const SizedBox(width: 4),
                                      Text(
                                        "Assigned",
                                        style: GoogleFonts.inter(
                                          color: Colors.blue.shade700,
                                          fontWeight: FontWeight.w600,
                                          fontSize: 11,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              if ((task.callType == "SHIFT_LOCATION" ||
                                      task.callType == "NEW_CONNECTION" ||
                                      task.callType == "ENQUIRY" ||
                                      task.callType == "NEW CUSTOMER" ||
                                      task.callType == "EXISTING CUSTOMER" ||
                                      task.callType == "EXISTING_CUSTOMER") &&
                                  (from == "Pending" || from == "Reassigned"))
                                InkWell(
                                  onTap: () async {
                                    if (task.callType == "SHIFT_LOCATION") {
                                      await Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) =>
                                              EditShiftLocationScreen(
                                                  taskData: task,
                                                  addedById: addedById,
                                                  addedByName: addedByName,
                                                  addedByPhone: addedByPhone,
                                                  region: addedRegion,
                                                  regionId: regionId),
                                        ),
                                      );
                                      if (context.mounted) {
                                        final smProvider =
                                            Provider.of<SalesManagerHomeScreenProvider>(
                                                context,
                                                listen: false);
                                        smProvider.fetchCustomerTask(
                                            addedById);
                                      }
                                    } else {
                                      SalesExecutiveProvider provider =
                                          Provider.of<SalesExecutiveProvider>(
                                              context,
                                              listen: false);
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
                                      provider.clearAddEnquiryControllers();
                                      provider.fetchSuppliers();
                                      provider.fetchPetBottlesAndAccessories(
                                          task.region);
                                      provider.fetchLocation(
                                          provider.homeSelectedRoute,
                                          task.region);
                                      provider.fetchBuildings(task.region,
                                          provider.homeSelectedRoute, '',
                                          fromLoc: true);

                                      provider
                                          .updateIndex('Residence Customer');
                                      provider.setSelectedCategory(
                                          'Residence Customer');
                                      provider.fetchWaterPriceByRegion();

                                      final prefs =
                                          await SharedPreferences.getInstance();
                                      String jobRole =
                                          prefs.getString('job_role') ?? '';

                                      final Future<dynamic> fetchFuture;
                                      if (task.callType ==
                                              "EXISTING CUSTOMER" ||
                                          task.callType ==
                                              "EXISTING_CUSTOMER") {
                                        String targetId =
                                            (task.customerId.isNotEmpty &&
                                                    task.customerId != "-")
                                                ? task.customerId
                                                : task.id;
                                        fetchFuture = provider
                                            .getCustomerDetailsFromCustomers(
                                                targetId);
                                      } else {
                                        fetchFuture = provider
                                            .getCustomerDetailsFromEnquiries(
                                                task.id);
                                      }

                                      fetchFuture.then((customerDetailsModel) async {
                                        Navigator.pop(
                                            context); // Dismiss loader
                                        if (customerDetailsModel != null) {
                                          provider.setCustomerWaterPrice(
                                              customerDetailsModel
                                                  .customerPrice);
                                          provider.initializeControllers(
                                              customerDetailsModel);

                                          await Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  EnquiryButtonTabScreen(
                                                callType: task.callType,
                                                userId: addedById,
                                                userName: addedByName,
                                                userPhone: addedByPhone,
                                                customerPhone:
                                                    customerDetailsModel
                                                        .customerPhone,
                                                region: task.region,
                                                regionId: task.regionId,
                                                fromWhere: task.callType ==
                                                        "NEW_CONNECTION"
                                                    ? 'NEW_CONNECTION'
                                                    : 'EDIT',
                                                enquiryId: customerDetailsModel
                                                                .enquiryId !=
                                                            null &&
                                                        customerDetailsModel
                                                            .enquiryId.isNotEmpty
                                                    ? customerDetailsModel
                                                        .enquiryId
                                                    : customerDetailsModel
                                                        .customerId,
                                                userJobRole: jobRole.isNotEmpty
                                                    ? jobRole
                                                    : 'Sales Manager',
                                                taskId: task.id,
                                                isFromTask: true,
                                                isFromCustReq: task.callType ==
                                                        "NEW_CONNECTION"
                                                    ? false
                                                    : true,
                                                customerId: customerDetailsModel
                                                    .customerId,
                                                logId: task.id,
                                              ),
                                            ),
                                          );
                                          if (context.mounted) {
                                            final smProvider =
                                                Provider.of<SalesManagerHomeScreenProvider>(
                                                    context,
                                                    listen: false);
                                            smProvider.fetchCustomerTask(
                                                addedById);
                                          }
                                        } else {
                                          ScaffoldMessenger.of(context)
                                              .showSnackBar(const SnackBar(
                                                  content: Text(
                                                      'Customer details not found')));
                                        }
                                      }).catchError((e) {
                                        Navigator.pop(context);
                                        print("Error: $e");
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(SnackBar(
                                                content: Text(
                                                    'Error loading details: $e')));
                                      });
                                    }
                                  },
                                  child: Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 12, vertical: 6),
                                    decoration: BoxDecoration(
                                      color: blue008E,
                                      borderRadius: BorderRadius.circular(18),
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Icon(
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
                              Text(
                                (task.addedBy != null &&
                                        task.addedBy!.isNotEmpty)
                                    ? task.addedBy!.first.toString()
                                    : task.addedByName,
                                style: GoogleFonts.inter(
                                  color: Colors.blue[600],
                                  fontWeight: FontWeight.w500,
                                  fontSize: 12,
                                ),
                              ),
                            ],
                          ),

                          const SizedBox(height: 15),
                          if (task.callType == 'SERVICE_REQUEST') ...[
                            Row(
                              children: [
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      task.mainIssue ?? '-',
                                      style: GoogleFonts.poppins(
                                        color: Color(0xff008ED0),
                                        fontWeight: FontWeight.w600,
                                        fontSize: 17,
                                      ),
                                    ),
                                    // Complaint Brief
                                    SizedBox(
                                      width: width * .82,
                                      child: Text(
                                        task.complaintBrief ?? '-',
                                        style: GoogleFonts.inter(
                                          color: Colors.black,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 12,
                                        ),
                                      ),
                                    ),
                                    // Customer Message
                                    Text(
                                      (task.customerMessage == null ||
                                              task.customerMessage
                                                  .trim()
                                                  .isEmpty)
                                          ? 'No data'
                                          : task.customerMessage,
                                      style: GoogleFonts.inter(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w500,
                                        fontSize: 12,
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                          ],

                          if (task.callType == 'TICKET') ...[
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/mask.png",
                                        width: 20,
                                        height: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          task.mainIssue ?? '-',
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/mask.png",
                                        width: 20,
                                        height: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          task.subIssue ?? '-',
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/mask.png",
                                        width: 20,
                                        height: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          task.subDetailsIssue ?? '-',
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 15),
                          ],

                          if (task.rejectionRemark != null &&
                              task.rejectionRemark!.trim().isNotEmpty &&
                              task.rejectionRemark != '-' &&
                              task.rejectionRemark != 'null') ...[
                            Container(
                              width: double.infinity,
                              margin: const EdgeInsets.only(bottom: 12),
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 12, vertical: 8),
                              decoration: BoxDecoration(
                                color: Colors.red.shade50,
                                borderRadius: BorderRadius.circular(8),
                                border: Border.all(color: Colors.red.shade200),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Icon(Icons.error_outline,
                                      color: Colors.red.shade700, size: 18),
                                  const SizedBox(width: 8),
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          "Rejection Reason",
                                          style: GoogleFonts.inter(
                                            color: Colors.red.shade900,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 12,
                                          ),
                                        ),
                                        const SizedBox(height: 2),
                                        Text(
                                          task.rejectionRemark!.trim(),
                                          style: GoogleFonts.inter(
                                            color: Colors.red.shade800,
                                            fontWeight: FontWeight.w500,
                                            fontSize: 13,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],

                          // Date and Time (shown for all task types)
                          if (task.callType == 'NEW_CONNECTION' ||
                              task.callType == 'NEW CUSTOMER' ||
                              task.callType == 'EXISTING CUSTOMER' ||
                              task.callType == 'EXISTING_CUSTOMER') ...[
                            Align(
                              alignment: Alignment.centerLeft,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    "Delivery Date : ${task.formattedDeliveryDate}",
                                    style: GoogleFonts.inter(
                                      color: Colors.grey[700],
                                      fontWeight: FontWeight.w500,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Request Date : ${task.formattedAddedByDate}",
                                    style: GoogleFonts.inter(
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                    ),
                                  ),
                                  const SizedBox(height: 2),
                                  Text(
                                    "Today Date : ${DateFormat('dd/MM/yy').format(DateTime.now())}",
                                    style: GoogleFonts.inter(
                                      color: Colors.grey[600],
                                      fontWeight: FontWeight.w400,
                                      fontSize: 12,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ] else ...[
                            Row(
                              children: [
                                Text(
                                  task.formattedDate,
                                  style: GoogleFonts.inter(
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  task.formattedTime,
                                  style: GoogleFonts.inter(
                                    color: Colors.grey[600],
                                    fontWeight: FontWeight.w400,
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                          ],
                          const SizedBox(height: 15),

                          // Customer and Location Details
                          Builder(builder: (context) {
                            final String displayRegion =
                                (task.region.trim().isNotEmpty && task.region.trim() != '-')
                                    ? task.region.trim()
                                    : '-';

                            final String displayRoute =
                                (task.routeNumber.trim().isNotEmpty && task.routeNumber.trim() != '-')
                                    ? task.routeNumber.trim()
                                    : '-';

                            final String displayCodeOrId = (task.customerCode != null &&
                                    task.customerCode!.trim().isNotEmpty &&
                                    task.customerCode!.trim() != '-')
                                ? task.customerCode!.trim()
                                : (task.customerId.trim().isNotEmpty && task.customerId.trim() != '-')
                                    ? task.customerId.trim()
                                    : '-';

                            final String displayName =
                                (task.customerName.trim().isNotEmpty && task.customerName.trim() != '-')
                                    ? task.customerName.trim()
                                    : '-';

                            final String displayPhone =
                                (task.customerPhone.trim().isNotEmpty && task.customerPhone.trim() != '-')
                                    ? task.customerPhone.trim()
                                    : (task.customerPhoneNumbers.isNotEmpty ? task.customerPhoneNumbers.first : '-');

                            final String displayLocation =
                                (task.location.trim().isNotEmpty && task.location.trim() != '-')
                                    ? task.location.trim()
                                    : '-';

                            final String bName = (task.buildingName.trim().isNotEmpty && task.buildingName.trim() != '-')
                                ? task.buildingName.trim()
                                : '-';
                            final String bNumber = (task.buildingNumber.trim().isNotEmpty && task.buildingNumber.trim() != '-')
                                ? task.buildingNumber.trim()
                                : '-';
                            final String displayBuilding = (bName == '-' && bNumber == '-')
                                ? '-'
                                : (bName == bNumber || bNumber == '-')
                                    ? bName
                                    : (bName == '-')
                                        ? bNumber
                                        : "$bName - $bNumber";

                            return Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                // 1. REGION
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/globeSearch.png",
                                        width: 20,
                                        height: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          displayRegion,
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // 2. ROUTE
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/icons/routeIcon.png",
                                        width: 20,
                                        height: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          displayRoute,
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // 3. CUSTOMER CODE OR ID (Code first priority, then ID)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.badge_outlined,
                                        size: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          displayCodeOrId,
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // 4. CUSTOMER NAME
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.person,
                                        size: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          displayName,
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // 5. PHONE NUMBER
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Icon(
                                        Icons.phone,
                                        size: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          displayPhone,
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // 6. LOCATION
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/location.png",
                                        width: 20,
                                        height: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          displayLocation,
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),

                                // 7. BUILDING NAME & NUMBER
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 8),
                                  child: Row(
                                    children: [
                                      Image.asset(
                                        "assets/images/buildings.png",
                                        width: 20,
                                        height: 20,
                                        color: Colors.black,
                                      ),
                                      const SizedBox(width: 12),
                                      Expanded(
                                        child: Text(
                                          displayBuilding,
                                          style: GoogleFonts.inter(
                                            color: Colors.black,
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            );
                          }),

                          if (from == "Assigned")
                            Padding(
                              padding: const EdgeInsets.only(bottom: 10),
                              child: Row(
                                children: [
                                  Icon(Icons.assignment_ind,
                                      size: 20, color: Colors.blue[700]),
                                  const SizedBox(width: 12),
                                  Expanded(
                                    child: Text(
                                      "Assigned To: ${(task.assignedRoute != '-' && task.assignedRoute.isNotEmpty) ? task.assignedRoute : ((task.routeNumber.isNotEmpty && task.routeNumber != '-') ? task.routeNumber : (task.assignedExecutiveStaffName ?? '-').replaceAll('[', '').replaceAll(']', ''))}",
                                      style: GoogleFonts.inter(
                                        color: Colors.blue[700],
                                        fontWeight: FontWeight.w600,
                                        fontSize: 13,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),

                          Align(
                            alignment: Alignment.bottomRight,
                            child: InkWell(
                              onTap: () {
                                launchUrl(
                                    Uri.parse("tel:${task.customerPhone}"));
                              },
                              child: Image.asset(
                                'assets/callButton.png',
                                scale: 3,
                              ),
                            ),
                          ),

                          if (((task.customerMessage.trim().isNotEmpty &&
                                      task.customerMessage.trim() != '-') ||
                                  (task.complaintBrief != null &&
                                      task.complaintBrief!.trim().isNotEmpty &&
                                      task.complaintBrief!.trim() != '-') ||
                                  task.callType == 'NEW_CONNECTION' ||
                                  task.callType == 'NEW CUSTOMER' ||
                                  task.callType == 'EXISTING CUSTOMER' ||
                                  task.callType == 'EXISTING_CUSTOMER') &&
                              !validTypes.contains(task.callType)) ...[
                            Padding(
                              padding: const EdgeInsets.only(bottom: 8),
                              child: Row(
                                children: [
                                  Text(
                                    "Customer Message -",
                                    style: GoogleFonts.poppins(
                                      color: Colors.grey,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(bottom: 5),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      (task.customerMessage.trim().isNotEmpty &&
                                              task.customerMessage.trim() != '-')
                                          ? task.customerMessage.trim()
                                          : (task.complaintBrief != null &&
                                                  task.complaintBrief!
                                                      .trim()
                                                      .isNotEmpty)
                                              ? task.complaintBrief!.trim()
                                              : '-',
                                      style: GoogleFonts.poppins(
                                        color: Colors.black,
                                        fontWeight: FontWeight.w400,
                                        fontSize: 14,
                                      ),
                                      maxLines: null,
                                      softWrap: true,
                                      overflow: TextOverflow.visible,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ] else ...[
                            const SizedBox(),
                          ],

                          // const SizedBox(height: 16),
                          // task.callTypeStatus == "REQUESTED"
                          //     ? SizedBox()
                          //     : isThisTaskUpdating
                          //     ? CircularProgressIndicator()
                          //     : Container(
                          //   width: double.infinity,
                          //   padding: const EdgeInsets.symmetric(vertical: 10),
                          //   decoration: BoxDecoration(
                          //     color: blue008E,
                          //     borderRadius: BorderRadius.circular(18),
                          //   ),
                          //   child: InkWell(
                          //     onTap: () {
                          //       showDialog(
                          //         context: context,
                          //         builder: (context) => AlertDialog(
                          //           title: Text("Confirm Assignment"),
                          //           content: Text("Do you want to assign this task to the route?"),
                          //           actions: [
                          //             TextButton(
                          //               onPressed: () {
                          //                 Navigator.of(context).pop();
                          //               },
                          //               child: Text("Cancel"),
                          //             ),
                          //             TextButton(
                          //               onPressed: () {
                          //                 Navigator.of(context).pop();
                          //                 provider.updateTaskOnAssign(
                          //                   regionId: regionId,
                          //                   addedById: addedById,
                          //                   addedByName: addedByName,
                          //                   docId: task.id,
                          //                   context: context,
                          //                 );
                          //               },
                          //               child: Text("OK"),
                          //             ),
                          //           ],
                          //         ),
                          //       );
                          //     },
                          //     borderRadius: BorderRadius.circular(8),
                          //     child: Row(
                          //       mainAxisAlignment: MainAxisAlignment.center,
                          //       children: [
                          //         Image.asset(
                          //           "assets/images/assignIcon.png",
                          //           scale: 3.5,
                          //           color: Colors.white,
                          //         ),
                          //         const SizedBox(width: 8),
                          //         Text(
                          //           "Assign to Route",
                          //           style: GoogleFonts.poppins(
                          //             color: Colors.white,
                          //             fontWeight: FontWeight.w500,
                          //             fontSize: 14,
                          //           ),
                          //         ),
                          //       ],
                          //     ),
                          //   ),
                          // ),

                          if (task.photo != null) ...[
                            const SizedBox(height: 12),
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
                                          Positioned.fill(
                                            child: BackdropFilter(
                                              filter: ImageFilter.blur(
                                                  sigmaX: 8, sigmaY: 8),
                                              child:
                                                  Container(color: transparent),
                                            ),
                                          ),

                                          ClipRRect(
                                            borderRadius:
                                                BorderRadius.circular(16),
                                            child: Container(
                                              decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                              ),
                                              padding: const EdgeInsets.all(8),
                                              child: Image.memory(
                                                task.photo! as Uint8List,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error,
                                                    stackTrace) {
                                                  return Center(
                                                    child: Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Icon(
                                                          Icons.broken_image,
                                                          size: 50,
                                                          color:
                                                              Colors.grey[400],
                                                        ),
                                                        const SizedBox(
                                                            height: 8),
                                                        Text(
                                                          'Image loading failed',
                                                          style: TextStyle(
                                                            color: Colors
                                                                .grey[600],
                                                            fontSize: 12,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  );
                                                },
                                              ),
                                            ),
                                          ),

                                          // 🔹 Close button (Top-right)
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

                              // 🔹 Show “Image” text before tap
                              child: Text(
                                'Image',
                                style: TextStyle(
                                  color: Colors.blueAccent,
                                  fontSize: 15,
                                  fontWeight: FontWeight.w500,
                                  decoration: TextDecoration.underline,
                                ),
                              ),
                            ),
                          ],

                          const SizedBox(height: 20),
                          (task.callTypeStatus == "REQUESTED" ||
                                  task.calledStatus?.toUpperCase() == "ATTENDING" ||
                                  task.callTypeStatus?.toUpperCase() == "ATTENDING" ||
                                  task.callType == "Replacement" ||
                                  task.callType == "Service Issue" ||
                                  task.callType == "Quality" ||
                                  task.callType == "Equipment Issue" ||
                                  task.callType == "Support Agent" ||
                                  task.callType == "Other" ||
                                  task.callType == "LostAdjustment" ||
                                  task.callType == "LostAgreement" ||
                                  task.callType == "CancelAgreement")
                              ? const SizedBox()
                              : isThisTaskUpdating
                                  ? const CircularProgressIndicator()
                                  :
                                  task.callTypeStatus == "COMPLETED" ||
                                          task.calledStatus?.toUpperCase() == "COMPLETED"
                                      ? SizedBox()
                                      : Container(
                                          width: double.infinity,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 10),
                                          decoration: BoxDecoration(
                                              color: blue008E,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: InkWell(
                                            onTap: () {
                                              print(
                                                  "🔔 [AssignedToMeScreen] Tapped 'Assign Task' card button for task.id: ${task.id}, route: ${task.routeNumber}");
                                              provider.updateTaskOnAssign(
                                                  regionId: regionId,
                                                  addedById: addedById,
                                                  addedByName: addedByName,
                                                  docId: task.id,
                                                  customerRoute:
                                                      task.routeNumber,
                                                  context: context);
                                            },
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                Image.asset(
                                                  "assets/images/assignIcon.png",
                                                  scale: 3.5,
                                                  color: Colors.white,
                                                ),
                                                const SizedBox(width: 8),
                                                Text(
                                                  "Assign Tasks ",
                                                  style: GoogleFonts.poppins(
                                                    color: Colors.white,
                                                    fontWeight: FontWeight.w500,
                                                    fontSize: 14,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                          (task.callType == "Service Issue" ||
                                      // task.callType =="Quality" ||
                                      task.callType == "Equipment Issue" ||
                                      task.callType == "Support Agent" ||
                                      task.callType == "Other") &&
                                  task.callTypeStatus != "COMPLETED"
                              ? InkWell(
                                  onTap: () {
                                    print("Complete Tap");
                                    provider.weeklyAverageConsumption(
                                        task.customerId);
                                    provider.setInitialCount(
                                        task.bottleCount!.toInt());
                                    callNext(
                                        CustomerDetailsScreenReplacement(
                                            customerData: task),
                                        context);
                                  },
                                  child: Container(
                                    width: double.infinity,
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 7),
                                    decoration: BoxDecoration(
                                        color: clFFFFFF,
                                        border: Border.all(
                                            color: blue008E, width: 2),
                                        borderRadius:
                                            BorderRadius.circular(18)),
                                    child: Center(
                                      child: Text(
                                        "Complete",
                                        style: GoogleFonts.poppins(
                                          color: blue008E,
                                          fontWeight: FontWeight.w500,
                                          fontSize: 14,
                                        ),
                                      ),
                                    ),
                                  ),
                                )
                              : SizedBox(),

                          if (task.callType == "LostAdjustment" &&
                              task.approvedStatus != "APPROVED")
                            InkWell(
                              onTap: () {
                                provider
                                    .weeklyAverageConsumption(task.customerId);
                                provider
                                    .setInitialCount(task.bottleCount!.toInt());
                                callNext(
                                    CustomerDetailsScreenReplacement(
                                      customerData: task,
                                      from: "lost",
                                    ),
                                    context);
                              },
                              child: Container(
                                width: double.infinity,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 7),
                                decoration: BoxDecoration(
                                    color: blue3F9D,
                                    // border: Border.all(color: blue008E,width: 2),
                                    borderRadius: BorderRadius.circular(18)),
                                child: Center(
                                  child: Text(
                                    "Adjustment",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          if (task.callType == "LostAgreement" &&
                              task.approvedStatus != "APPROVED")
                            InkWell(
                              onTap: () {
                                provider
                                    .weeklyAverageConsumption(task.customerId);
                                provider
                                    .setInitialCount(task.bottleCount!.toInt());
                                callNext(
                                    CustomerDetailsScreenReplacement(
                                      customerData: task,
                                      from: "lost",
                                    ),
                                    context);
                              },
                              child: Container(
                                width: double.infinity,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 7),
                                decoration: BoxDecoration(
                                    color: blue3F9D,
                                    // border: Border.all(color: blue008E,width: 2),
                                    borderRadius: BorderRadius.circular(18)),
                                child: Center(
                                  child: Text(
                                    "Approve Lost Agreement",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            ),

                          if (task.callType == "CancelAgreement" &&
                              task.approvedStatus != "APPROVED")
                            InkWell(
                              onTap: () {
                                provider
                                    .weeklyAverageConsumption(task.customerId);
                                provider
                                    .setInitialCount(task.bottleCount!.toInt());
                                callNext(
                                    CustomerDetailsScreenReplacement(
                                      customerData: task,
                                      from: "cancel",
                                    ),
                                    context);
                              },
                              child: Container(
                                width: double.infinity,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 7),
                                decoration: BoxDecoration(
                                    color: blue3F9D,
                                    // border: Border.all(color: blue008E,width: 2),
                                    borderRadius: BorderRadius.circular(18)),
                                child: Center(
                                  child: Text(
                                    "Approve Cancellation",
                                    style: GoogleFonts.poppins(
                                      color: Colors.white,
                                      fontWeight: FontWeight.w500,
                                      fontSize: 14,
                                    ),
                                  ),
                                ),
                              ),
                            )
                        ],
                      ),
                    ),
                  );
                });
              },
            );
    }),
  );
}

Widget _buildImageWidget(String imageByteString) {
  try {
    final imageBytes = base64Decode(imageByteString);

    return Image.memory(
      imageBytes,
      fit: BoxFit.cover,
      errorBuilder: (context, error, stackTrace) {
        return Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.broken_image,
                size: 50,
                color: Colors.grey[400],
              ),
              const SizedBox(height: 8),
              Text(
                'Image loading failed',
                style: TextStyle(
                  color: Colors.grey[600],
                  fontSize: 12,
                ),
              ),
            ],
          ),
        );
      },
    );
  } catch (e) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.error_outline,
            size: 50,
            color: Colors.grey[400],
          ),
          const SizedBox(height: 8),
          Text(
            'Invalid image format',
            style: TextStyle(
              color: Colors.grey[600],
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

Widget _getContentForSelectedCategoryForSalesManagerRouter(
  String category,
  BuildContext context,
  String addedById,
  String addedByName,
  String addedByPhone,
  String addedRegion,
  String regionId,
) {
  switch (category) {
    case "Pending":
      return pending(context, addedById, addedByName, addedByPhone, addedRegion,
          regionId, 'Pending', 0);
    case "Reassigned":
      return pending(context, addedById, addedByName, addedByPhone, addedRegion,
          regionId, 'Reassigned', 1);
    case "Assigned":
      return pending(context, addedById, addedByName, addedByPhone, addedRegion,
          regionId, 'Assigned', 2);
    case "Completed":
      return pending(context, addedById, addedByName, addedByPhone, addedRegion,
          regionId, 'Completed', 3);
    default:
      return const Center(child: Text("No Data Available"));
  }
}

IconData _getIconForCallType(String callType) {
  switch (callType) {
    case "SERVICE_REQUEST":
      return Icons.settings;

    case "TICKET":
      return Icons.confirmation_num;

    case "OTHERCALL":
      return Icons.phone;

    case "NEW_CONNECTION":
      return Icons.person_add_alt_outlined;

    case "SHIFT_LOCATION":
      return Icons.swap_horiz;

    case "CancelAgreement":
      return Icons.close;

    case "LostAgreement":
      return Icons.do_disturb_alt_rounded;

    case "CancelAgreement":
      return Icons.close;

    default:
      return Icons.help_outline;
  }
}

class RouteSelectionScreen extends StatefulWidget {
  final String taskId;
  final String callType;
  final String shiftedRegionId;
  final String addedById;
  final String addedByName;

  const RouteSelectionScreen({
    super.key,
    required this.taskId,
    required this.callType,
    required this.shiftedRegionId,
    required this.addedById,
    required this.addedByName,
  });

  @override
  State<RouteSelectionScreen> createState() => _RouteSelectionScreenState();
}

class _RouteSelectionScreenState extends State<RouteSelectionScreen> {
  final TextEditingController _searchController = TextEditingController();
  bool _lastIsAssignedToSalesEx = false;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: "Assign Task",
        fontSize: 16,
        fontWeight: wt500,
        onBackPressed: () {
          finish(context);
        },
      ),
      body: SafeArea(
        child: Consumer<SalesManagerHomeScreenProvider>(
          builder: (context5, provider, child) {
            // Check if isAssignedToSalesEx has changed, clear the search text if so.
            if (_lastIsAssignedToSalesEx != provider.isAssignedToSalesEx) {
              _lastIsAssignedToSalesEx = provider.isAssignedToSalesEx;
              WidgetsBinding.instance.addPostFrameCallback((_) {
                if (mounted) {
                  _searchController.clear();
                  setState(() {});
                }
              });
            }

            final query = _searchController.text.toLowerCase().trim();
            final filteredRoutes = provider.routesList.where((route) {
              return route.routeNo.toLowerCase().contains(query) ||
                  route.routeName.toLowerCase().contains(query);
            }).toList();

            final filteredExecutives =
                provider.salesExecutivesList.where((executive) {
              return executive.userName.toLowerCase().contains(query);
            }).toList();

            return Column(
              children: [
                sizedBoxHT12,
                if (provider.needTaskCheckBox &&
                    widget.callType != "PHONEORDER")
                  CheckBoxList(
                    items: provider.taskAssignList,
                    onChanged: provider.updateItem,
                  ),
                // Search Field
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: TextField(
                    controller: _searchController,
                    onChanged: (value) {
                      setState(() {});
                    },
                    decoration: InputDecoration(
                      hintText: provider.isAssignedToSalesEx
                          ? "Search Sales Executive..."
                          : "Search Route...",
                      prefixIcon: const Icon(Icons.search, color: Colors.grey),
                      suffixIcon: _searchController.text.isNotEmpty
                          ? IconButton(
                              icon: const Icon(Icons.clear, color: Colors.grey),
                              onPressed: () {
                                _searchController.clear();
                                setState(() {});
                              },
                            )
                          : null,
                      filled: true,
                      fillColor: Colors.white,
                      contentPadding: const EdgeInsets.symmetric(
                          vertical: 12, horizontal: 16),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.3),
                          width: 1.0,
                        ),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: const BorderSide(
                          color: Colors.blue,
                          width: 1.5,
                        ),
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: Colors.grey.withOpacity(0.3),
                          width: 1.0,
                        ),
                      ),
                    ),
                  ),
                ),
                // Routes List
                Align(
                    alignment: const Alignment(-.9, 0),
                    child: Text_Widget(
                      text: provider.isAssignedToSalesEx
                          ? "Sales Executives"
                          : "Routes",
                      fontSize: 14,
                      fontweight: FontWeight.w500,
                    )),
                if (!provider.isAssignedToSalesEx)
                  Expanded(
                    child: provider.routesLoading
                        ? Center(
                            child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5))
                        : filteredRoutes.isEmpty
                            ? Center(
                                child: Text(
                                  query.isEmpty
                                      ? 'No routes found for this region'
                                      : 'No routes match "$query"',
                                  style: GoogleFonts.inter(
                                      fontSize: 16, color: Colors.grey[600]),
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.all(16),
                                itemCount: filteredRoutes.length,
                                itemBuilder: (context, index) {
                                  final route = filteredRoutes[index];
                                  bool isSelected =
                                      provider.selectedRouteId == route.routeId;

                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Colors.blue.withOpacity(0.1)
                                          : Colors.white,
                                      border: Border.all(
                                        color: isSelected
                                            ? Colors.blue
                                            : Colors.grey.withOpacity(0.3),
                                        width: isSelected ? 2 : 1,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          spreadRadius: 1,
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () {
                                        provider.selectRoute(
                                            route.routeId, route.routeNo);
                                      },
                                      child: _buildRouteHeader(
                                          route.routeNo, isSelected),
                                    ),
                                  );
                                },
                              ),
                  ),
                if (provider.isAssignedToSalesEx)
                  Expanded(
                    child: provider.loadingExecutives
                        ? Center(
                            child: Image.asset('assets/loading-ezgif.com-gif-to-webp-converter.webp', scale: 5))
                        : filteredExecutives.isEmpty
                            ? Center(
                                child: Text(
                                  query.isEmpty
                                      ? 'No sales executives found for this region'
                                      : 'No sales executives match "$query"',
                                  style: GoogleFonts.inter(
                                      fontSize: 16, color: Colors.grey[600]),
                                ),
                              )
                            : ListView.builder(
                                padding: const EdgeInsets.all(16),
                                itemCount: filteredExecutives.length,
                                itemBuilder: (context, index) {
                                  final executive = filteredExecutives[index];
                                  bool isSelected =
                                      provider.selectedExecutiveId ==
                                          executive.userId;

                                  return Container(
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? Colors.blue.withOpacity(0.1)
                                          : Colors.white,
                                      border: Border.all(
                                        color: isSelected
                                            ? Colors.blue
                                            : Colors.grey.withOpacity(0.3),
                                        width: isSelected ? 2 : 1,
                                      ),
                                      borderRadius: BorderRadius.circular(12),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.grey.withOpacity(0.1),
                                          spreadRadius: 1,
                                          blurRadius: 4,
                                          offset: Offset(0, 2),
                                        ),
                                      ],
                                    ),
                                    child: InkWell(
                                      borderRadius: BorderRadius.circular(12),
                                      onTap: () {
                                        provider.selectExecutive(
                                            executive.userId,
                                            executive.userName);
                                      },
                                      child: _buildExecutiveHeader(
                                          executive.userName, isSelected),
                                    ),
                                  );
                                },
                              ),
                  ), //   ),
                // Bottom Buttons
                Container(
                  padding: const EdgeInsets.all(16),
                  decoration: const BoxDecoration(
                    color: whiteF7F7,
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: SecondaryButton_Widget(
                          text: 'Cancel',
                          fontSize: font12,
                          onPressed: () {
                            provider.clearRouteSelection();
                            Navigator.pop(context);
                          },
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: PrimaryButton_Widget(
                          text: "Assign",
                          onPressed: provider.isAssigningRoute
                              ? null
                              : () async {
                                  print(
                                      '🔔 === [AssignedToMeScreen] MODAL ASSIGN BUTTON CLICKED ===');
                                  print(
                                      '   selectedRouteId: "${provider.selectedRouteId}"');
                                  print(
                                      '   selectedExecutiveId: "${provider.selectedExecutiveId}"');
                                  print('   taskId: "${widget.taskId}"');
                                  print('   callType: "${widget.callType}"');
                                  print(
                                      '   bottleCount: "${provider.bottleCount}"');

                                  if ((provider.isAssignedToSalesEx &&
                                          provider.selectedExecutiveId ==
                                              null) ||
                                      (!provider.isAssignedToSalesEx &&
                                          provider.selectedRouteId == null)) {
                                    print('❌ No selection made');
                                    showSnackbar(
                                        context, "Please select at least one");
                                  } else {
                                    final savedBottleCount =
                                        provider.bottleCount;
                                    print(
                                        '✅ savedBottleCount: $savedBottleCount');

                                    print('✅ Calling assignRouteToTask...');
                                    await provider.assignRouteToTask(
                                        context: context,
                                        taskId: widget.taskId,
                                        callType: widget.callType,
                                        addedById: widget.addedById,
                                        addedByName: widget.addedByName);

                                    if (widget.callType == 'Replacement' ||
                                        widget.callType == 'Quality') {
                                      print(
                                          '✅ callType is Replacement/Quality');
                                      print(
                                          '✅ Calling updateBottleCount with count: $savedBottleCount');
                                      await provider.updateBottleCount(
                                        widget.taskId,
                                        savedBottleCount, // ✅ saved value
                                      );
                                    } else {
                                      print(
                                          'ℹ️ callType is "${widget.callType}" - NOT Replacement/Quality');
                                      print(
                                          'ℹ️ updateBottleCount will NOT be called');
                                    }

                                    print(
                                        '✅ Navigating back with result: true');
                                    if (context.mounted) {
                                      // ✅ widget active check
                                      Navigator.pop(context, true);
                                    }
                                  }
                                },
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

Widget _buildRouteHeader(String routeNumber, bool isSelected) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          width: 35,
          height: 30,
          decoration: BoxDecoration(
            color:
                isSelected ? Colors.blue.withOpacity(0.2) : Color(0x26008ED0),
            shape: BoxShape.circle,
          ),
          child: Image.asset(
            'assets/icons/route-03New.png',
            fit: BoxFit.contain,
            color: isSelected ? Colors.blue : Color(0xFF008ED0),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Route $routeNumber',
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.blue : Colors.black,
                ),
              ),
            ],
          ),
        ),
        // Spacer(),
        // Icon(
        //   isSelected ? Icons.check_circle : Icons.radio_button_unchecked,
        //   color: isSelected ? Colors.blue : Colors.grey,
        // ),
      ],
    ),
  );
}

Widget _buildExecutiveHeader(String executiveName, bool isSelected) {
  return Padding(
    padding: const EdgeInsets.all(16),
    child: Row(
      children: [
        Container(
          padding: const EdgeInsets.all(5),
          width: 35,
          height: 30,
          decoration: BoxDecoration(
            color:
                isSelected ? Colors.blue.withOpacity(0.2) : Color(0x26008ED0),
            shape: BoxShape.circle,
          ),
          child: Icon(
            Icons.person,
            color: isSelected ? Colors.blue : const Color(0xFF008ED0),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                executiveName,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.blue : Colors.black,
                ),
              ),
            ],
          ),
        ),
      ],
    ),
  );
}

class CheckBoxList extends StatelessWidget {
  final List<CheckBoxModel> items;
  final Function(CheckBoxModel) onChanged;

  const CheckBoxList({super.key, required this.items, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start, // or spaceEvenly / center
        children: items.map((item) {
          return Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Checkbox(
                value: item.value,
                onChanged: (val) {
                  onChanged(item.copyWith(value: val ?? false));
                },
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(4.0),
                ),
                activeColor: const Color(0xFF3F9DE0),
                checkColor: Colors.white,
                side: const BorderSide(color: Color(0xFF9F9F9F)),
              ),
              Text_Widget(
                text: item.title,
                fontSize: 14,
              ),
              const SizedBox(width: 20), // spacing between checkboxes
            ],
          );
        }).toList(),
      ),
    );
  }
}
