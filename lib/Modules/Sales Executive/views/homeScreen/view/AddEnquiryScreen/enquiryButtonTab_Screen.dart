import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import 'addEnqCorporate_Screen.dart';
import 'addEnquiryCamp_Screen.dart';
import 'addEnquiryResidence_Screen.dart';
import 'addEnquiryShop_Screen.dart';
import 'addEnquiryWatchman_Screen.dart';

class EnquiryButtonTabScreen extends StatefulWidget {
  final String callType;
  final String userId,
      userName,
      userPhone,
      customerPhone,
      region,
      regionId,
      fromWhere,
      enquiryId,
      userJobRole,
      taskId,
      customerId;
  final bool isFromTask;
  final bool isFromCustReq;
  final String logId;
  final String? acknowledgmentStatus;
  EnquiryButtonTabScreen({
    super.key,
    required this.callType,
    required this.userId,
    required this.userName,
    required this.userPhone,
    required this.customerPhone,
    required this.region,
    required this.regionId,
    required this.fromWhere,
    required this.enquiryId,
    required this.userJobRole,
    required this.taskId,
    required this.customerId,
    required this.isFromTask,
    required this.isFromCustReq,
    required this.logId,
    this.acknowledgmentStatus,
  });

  @override
  State<EnquiryButtonTabScreen> createState() => _EnquiryButtonTabScreenState();
}

class _EnquiryButtonTabScreenState extends State<EnquiryButtonTabScreen> {
  final formKey = GlobalKey<FormState>();
  final List<String> customerCategoryList = [
    "Residence Customer",
    "Watchman",
    "Corporate Customer",
    "Shop",
    "Camp Customer",
  ];
  final List<String> demoImage = [
    'assets/icons/person.png',
    'assets/icons/watchman.png',
    'assets/icons/corporate.png',
    'assets/icons/shop.png',
    'assets/icons/person.png',
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final provider = Provider.of<SalesExecutiveProvider>(context, listen: false);
      
      final String upperCallType = widget.callType.trim().toUpperCase();
      if (upperCallType == 'EXISTING CUSTOMER' || upperCallType == 'EXISTING_CUSTOMER') {
        provider.existingCustomer(true);
      }

      // Sales Executive pre-fetches routes before navigating here - skip.
      // Salesman hides the route section entirely - skip.
      // All other roles (Sales Manager etc.) need routes fetched on entry.
      final String cleanRole = widget.userJobRole.trim().toLowerCase();
      final bool needsFetch = cleanRole != 'sales executive' &&
          cleanRole != 'salesman';
      if (needsFetch) {
        // Clear stale lists so no false warnings appear before a route is picked.
        provider.locationList.clear();
        provider.filteredLocationList.clear();
        provider.buildingsList.clear();
        provider.filteredBuildingsList.clear();
        provider.hasFetchedLocations = false;
        provider.hasFetchedBuildings = false;
        provider.fetchSalesExecutiveRoutes(widget.regionId,
            regionName: widget.region,
            userJobRole: widget.userJobRole);
      } else if (cleanRole == 'sales executive' || cleanRole == 'salesman') {
        if (provider.selectedRoute.isNotEmpty) {
          provider.fetchLocation(provider.selectedRoute, "${widget.regionId}|${widget.region}");
          provider.fetchBuildings(widget.region, provider.selectedRoute, '', fromLoc: true);
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    SalesExecutiveProvider salesExecutiveProvider =
        Provider.of<SalesExecutiveProvider>(context, listen: false);
    print(widget.userJobRole);
    print("userJobRole");
    return PopScope(
      canPop: true,
      onPopInvoked: (bool didPop) async {
        salesExecutiveProvider.clearAddEnquiryControllers();
      },
      child: Scaffold(
        backgroundColor: whiteF7F7,
        appBar: Appbar_Widget(
          title: widget.fromWhere == 'EDIT' ? 'Edit Enquiry' : 'Add Enquiry',
          backgroundColor: whiteFFFF,
          onBackPressed: () {
            Navigator.pop(context);
          },
          height: height / 12.7,
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  widget.userJobRole == "Salesman"
                      ? const SizedBox.shrink()
                      : Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: 'Select Route',
                              fontSize: font13,
                              color: grey5454,
                            ),
                            const SizedBox(height: 7),
                            Container(
                              height: 32,
                              color: whiteF7F7,
                              child: Consumer<SalesExecutiveProvider>(
                                  builder: (context56, value, child) {
                                return value.newRoutesListForSE.isNotEmpty
                                    ? ListView.builder(
                                        padding: EdgeInsets.zero, itemCount: value.newRoutesListForSE.length,
                                        shrinkWrap: true,
                                        scrollDirection: Axis.horizontal,
                                        itemBuilder: (BuildContext context12,
                                            int index) {
                                          var item =
                                              value.newRoutesListForSE[index];
                                          return GestureDetector(
                                            onTap: () async {
                                              await value.changeRoute(index, "${widget.regionId}|${widget.region}");
                                            },
                                            child: Container(
                                              margin:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 6),
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      horizontal: 15,
                                                      vertical: 5),
                                              decoration: BoxDecoration(
                                                boxShadow: const [
                                                  BoxShadow(
                                                    offset: Offset(0, 0),
                                                    color: grey0D0D,
                                                    blurRadius: 1,
                                                    spreadRadius: 1,
                                                  ),
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                color: value.selectedRoute ==
                                                        item
                                                    ? blue8ED0
                                                    : Colors
                                                        .white, // Change color based on selection
                                              ),
                                              child: Center(
                                                child: Text(
                                                  value.newRoutesListForSE[
                                                      index],
                                                  style: TextStyle(
                                                      color:
                                                          value.selectedRoute ==
                                                                  item
                                                              ? whiteFFFF
                                                              : black0000,
                                                      fontSize: 14),
                                                ),
                                              ),
                                            ),
                                          );
                                        },
                                      )
                                    : const SizedBox.shrink();
                              }),
                            ),
                          ],
                        ),
                  const SizedBox(
                    height: 15,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: 'Select Customer Category',
                        fontSize: font13,
                        color: grey5454,
                      ),
                      Text(
                        ' *',
                        style: GoogleFonts.poppins(
                            textStyle: TextStyle(
                                color: red04700,
                                fontSize: font13,
                                fontWeight: wt400)),
                      )
                    ],
                  ),
                  Container(
                    padding: const EdgeInsets.only(),
                    child: Consumer<SalesExecutiveProvider>(
                      builder: (context52, value, child) {
                        return Column(
                          children: [
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (value.selectedCustomerCategory ==
                                          customerCategoryList[0]) {
                                        return;
                                      }
                                      value.clearAddEnquiryControllersForCategory();
                                      value.fetchWaterPriceByRegion(
                                          regionName: widget.region);
                                      value
                                          .updateIndex(customerCategoryList[0]);
                                      value.setSelectedCategory(
                                          customerCategoryList[0]);
                                    },
                                    child: ButtonContainer(
                                      IconColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[0]
                                              ? whiteFFFF
                                              : grey5454,
                                      TextColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[0]
                                              ? whiteFFFF
                                              : grey5454,
                                      IconImage: demoImage[0],
                                      buttonName: customerCategoryList[0],
                                      backgroundColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[0]
                                              ? blue8ED0
                                              : whiteFFFF,
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                                Expanded(
                                  flex: 2,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (value.selectedCustomerCategory ==
                                          customerCategoryList[1]) {
                                        return;
                                      }
                                      value.clearAddEnquiryControllersForCategory();
                                      value.fetchWaterPriceByRegion(
                                          regionName: widget.region);
                                      value
                                          .updateIndex(customerCategoryList[1]);
                                      value.setSelectedCategory(
                                          customerCategoryList[1]);
                                    },
                                    child: ButtonContainer(
                                      IconColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[1]
                                              ? whiteFFFF
                                              : grey5454,
                                      TextColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[1]
                                              ? whiteFFFF
                                              : grey5454,
                                      IconImage: demoImage[1],
                                      buttonName: customerCategoryList[1],
                                      backgroundColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[1]
                                              ? blue8ED0
                                              : whiteFFFF,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (value.selectedCustomerCategory ==
                                          customerCategoryList[2]) {
                                        return;
                                      }
                                      value.isCreditCustomer = false;
                                      print(
                                          "credit customer is ${value.isCreditCustomer}");
                                      value.clearAddEnquiryControllersForCategory();
                                      value.fetchWaterPriceByRegion(
                                          regionName: widget.region);
                                      value
                                          .updateIndex(customerCategoryList[2]);
                                      value.setSelectedCategory(
                                          customerCategoryList[2]);
                                    },
                                    child: ButtonContainer(
                                      IconColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[2]
                                              ? whiteFFFF
                                              : grey5454,
                                      TextColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[2]
                                              ? whiteFFFF
                                              : grey5454,
                                      IconImage: demoImage[2],
                                      buttonName: customerCategoryList[2],
                                      backgroundColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[2]
                                              ? blue8ED0
                                              : whiteFFFF,
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                                Flexible(
                                  flex: 2,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (value.selectedCustomerCategory ==
                                          customerCategoryList[3]) {
                                        return;
                                      }
                                      value.clearAddEnquiryControllersForCategory();
                                      value.fetchWaterPriceByRegion(
                                          regionName: widget.region);
                                      value
                                          .updateIndex(customerCategoryList[3]);
                                      value.setSelectedCategory(
                                          customerCategoryList[3]);
                                    },
                                    child: ButtonContainer(
                                      IconColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[3]
                                              ? whiteFFFF
                                              : grey5454,
                                      TextColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[3]
                                              ? whiteFFFF
                                              : grey5454,
                                      IconImage: demoImage[3],
                                      buttonName: customerCategoryList[3],
                                      backgroundColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[3]
                                              ? blue8ED0
                                              : whiteFFFF,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              children: [
                                Expanded(
                                  flex: 3,
                                  child: GestureDetector(
                                    onTap: () {
                                      if (value.selectedCustomerCategory ==
                                          customerCategoryList[4]) {
                                        return;
                                      }
                                      value.clearAddEnquiryControllersForCategory();
                                      value.fetchWaterPriceByRegion(
                                          regionName: widget.region);
                                      value
                                          .updateIndex(customerCategoryList[4]);
                                      value.setSelectedCategory(
                                          customerCategoryList[4]);
                                    },
                                    child: ButtonContainer(
                                      IconColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[4]
                                              ? whiteFFFF
                                              : grey5454,
                                      TextColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[4]
                                              ? whiteFFFF
                                              : grey5454,
                                      IconImage: demoImage[4],
                                      buttonName: customerCategoryList[4],
                                      backgroundColor:
                                          value.selectedCustomerCategory ==
                                                  customerCategoryList[4]
                                              ? blue8ED0
                                              : whiteFFFF,
                                    ),
                                  ),
                                ),
                                sizedBoxWT10,
                                const Expanded(
                                  flex: 2,
                                  child: SizedBox.shrink(),
                                ),
                              ],
                            ),
                          ],
                        );
                      },
                    ),
                  ),
                  // Add this inside your Column widget, perhaps after the customer details section
                  // const SizedBox(height: 15),
                  Consumer<SalesExecutiveProvider>(
                    builder: (context89, value, child) {
                      return value.currentIndexName == "Residence Customer"
                          ? AddEnquiryResidence_Screen(
                              logId: widget.logId.isEmpty ? widget.taskId : widget.logId,
                              formKey: formKey,
                              userId: widget.userId,
                              userName: widget.userName,
                              userPhone: widget.userPhone,
                              customerPhone: widget.customerPhone,
                              region: widget.region,
                              regionId: widget.regionId,
                              fromWhere: widget.fromWhere,
                              enquiryId: widget.enquiryId,
                              loginUserType: widget.userJobRole,
                              route: value.selectedRoute,
                              from: widget.fromWhere,
                              taskId: widget.taskId,
                              isFromTask: widget.isFromTask,
                              customerId: widget.customerId,
                              callType: widget.callType,
                              isFromCustReq: widget.isFromCustReq,
                              acknowledgmentStatus: widget.acknowledgmentStatus,
                            )
                          : value.currentIndexName == "Watchman"
                              ? AddEnquiryWatchman_Screen(
                                  logId: widget.logId.isEmpty ? widget.taskId : widget.logId,
                                  formKey: formKey,
                                  userId: widget.userId,
                                  userName: widget.userName,
                                  userPhone: widget.userPhone,
                                  customerPhone: widget.customerPhone,
                                  region: widget.region,
                                  regionId: widget.regionId,
                                  fromWhere: widget.fromWhere,
                                  enquiryId: widget.enquiryId,
                                  loginUserType: widget.userJobRole,
                                  route: value.selectedRoute,
                                  from: widget.fromWhere,
                                  taskId: widget.taskId,
                                  isFromTask: widget.isFromTask,
                                  customerId: widget.customerId,
                                  callType: widget.callType,
                                  isFromCustReq: widget.isFromCustReq,
                                  acknowledgmentStatus: widget.acknowledgmentStatus,
                                )
                              : value.currentIndexName == "Corporate Customer"
                                  ? AddEnquiryCorporate_Screen(
                                      logId: widget.logId.isEmpty ? widget.taskId : widget.logId,
                                      formKey: formKey,
                                      userId: widget.userId,
                                      userName: widget.userName,
                                      userPhone: widget.userPhone,
                                      customerPhone: widget.customerPhone,
                                      region: widget.region,
                                      regionId: widget.regionId,
                                      fromWhere: widget.fromWhere,
                                      enquiryId: widget.enquiryId,
                                      loginUserType: widget.userJobRole,
                                      route: value.selectedRoute,
                                      from: widget.fromWhere,
                                      taskId: widget.taskId,
                                      isFromTask: widget.isFromTask,
                                      customerId: widget.customerId,
                                      callType: widget.callType,
                                      isFromCustReq: widget.isFromCustReq,
                                      acknowledgmentStatus: widget.acknowledgmentStatus,
                                    )
                                  : value.currentIndexName == "Camp Customer"
                                      ? AddEnquiryCamp_Screen(
                                          logId: widget.logId.isEmpty ? widget.taskId : widget.logId,
                                          formKey: formKey,
                                          userId: widget.userId,
                                          userName: widget.userName,
                                          userPhone: widget.userPhone,
                                          customerPhone: widget.customerPhone,
                                          region: widget.region,
                                          regionId: widget.regionId,
                                          fromWhere: widget.fromWhere,
                                          enquiryId: widget.enquiryId,
                                          loginUserType: widget.userJobRole,
                                          route: value.selectedRoute,
                                          from: widget.fromWhere,
                                          taskId: widget.taskId,
                                          isFromTask: widget.isFromTask,
                                          customerId: widget.customerId,
                                          callType: widget.callType,
                                          isFromCustReq: widget.isFromCustReq,
                                          acknowledgmentStatus: widget.acknowledgmentStatus,
                                        )
                                      : AddEnquiryShop_Screen(
                                          logId: widget.logId.isEmpty ? widget.taskId : widget.logId,
                                          formKey: formKey,
                                          userId: widget.userId,
                                          userName: widget.userName,
                                          userPhone: widget.userPhone,
                                          customerPhone: widget.customerPhone,
                                          region: widget.region,
                                          regionId: widget.regionId,
                                          fromWhere: widget.fromWhere,
                                          enquiryId: widget.enquiryId,
                                          loginUserType: widget.userJobRole,
                                          route: value.selectedRoute,
                                          from: widget.fromWhere,
                                          taskId: widget.taskId,
                                          isFromTask: widget.isFromTask,
                                          customerId: widget.customerId,
                                          callType: widget.callType,
                                          isFromCustReq: widget.isFromCustReq,
                                          acknowledgmentStatus: widget.acknowledgmentStatus,
                                        );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class ButtonContainer extends StatelessWidget {
  const ButtonContainer({
    super.key,
    required this.IconImage,
    required this.buttonName,
    required this.backgroundColor,
    required this.IconColor,
    required this.TextColor, // Add background color parameter
  });

  final String IconImage;
  final String buttonName;
  final Color backgroundColor; // Background color variable
  final Color IconColor; // Background color variable
  final Color TextColor; // Background color variable

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 34,
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Center(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              IconImage,
              scale: 2,
              color: IconColor,
            ),
            sizedBoxWT5,
            Text_Widget(
              color: TextColor,
              text: buttonName,
              fontSize: 12,
              fontweight: FontWeight.w400,
            )
          ],
        ),
      ),
    );
  }
}
