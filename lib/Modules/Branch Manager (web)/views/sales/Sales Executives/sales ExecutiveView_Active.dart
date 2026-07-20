
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/views/sales/Provider/branchManager_sales_provider.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Constants/my_functions.dart';
import '../../../../../Providers/MainProvider.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Sales Executive/controller/salesExecutiveHomeScreenProvider.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/salesReportScreen/reports_Screen.dart';
import '../../../../Sales Executive/customers_Screen.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../../Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import '../../../Providers/branch_manager_provider.dart';
import '../../Store/branchRouteScreen_BM.dart';
import 'Widgets/SalesExecutiveFollowUppListt.dart';
import 'Widgets/SalesExecutiveSalesListt_BM.dart';
import 'Widgets/calender_salesexcecutive_bm_view.dart';
import 'Widgets/cards.dart';
import 'Widgets/salesExecutiveEnquiriesList.dart';
import 'bm_sales_report_screen.dart';
import 'bm_view_customer_screen.dart';

class SalesExecutiveviewActive extends StatefulWidget {
  final String? from;
  final String? regionId;
  final String? staffId;
  final String? routeId;
  final String? jobrole;
  const SalesExecutiveviewActive({
    super.key,
     this.from,
     this.regionId,
     this.staffId,
     this.routeId,
     this.jobrole,
  });

  @override
  State<SalesExecutiveviewActive> createState() =>
      _SalesExecutiveviewActiveState();
}

class _SalesExecutiveviewActiveState extends State<SalesExecutiveviewActive> {
  List<String> listImages = [
    "assets/icons/buildingblackicon.png",
    "assets/icons/floor.png",
    "assets/web/icons/newgreenList.png",
    "assets/web/icons/dnd list.png",
  ];

  List<String> listNames = [
    "Building",
    "Floor",
    "New",
    "DND",
  ];

  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    final branchSalesPro = Provider.of<BranchManagerSalesProvider>(context);
    SalesManProvider salesmanPro = Provider.of<SalesManProvider>(context, listen: true);
    SalesmenHomescreenProvider salesHomePro = Provider.of<SalesmenHomescreenProvider>(context, listen: true);
    MainProvider mainProvider = Provider.of<MainProvider>(context, listen: false);
    String selectedCategory = "Inventory Out";
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<BranchProvider>(builder: (context8888, branchValue, child) {
      print("from value is ${widget.from}");
      return Scaffold(
          backgroundColor: Colors.white,
          body: SingleChildScrollView(
            child: Column(
              children: [
                sizedBoxHT16,
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 17),
                  child: Container(
                    height: 65,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: CupertinoColors.inactiveGray
                                .withOpacity(0.34))),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            print("from value is ${widget.from}");
                            widget.from == "GM"
                                ?back(context)
                                : provider.backToPreviousScreen();
                          },

                          child: Padding(
                            padding: const EdgeInsets.all(3.0),
                            child: Container(
                                decoration: BoxDecoration(
                                    color: Colors.white,
                                    border: Border.all(
                                        color: CupertinoColors.inactiveGray
                                            .withOpacity(0.34)),
                                    shape: BoxShape.circle),
                                child: IconButton(
                                  icon: Center(
                                    child: Icon(
                                      Icons.arrow_back_ios_new,
                                      color: grey4F4F,
                                      size: 16,
                                    ),
                                  ),
                                  onPressed: () {
                                    print("from value is ${widget.from}");
                                    widget.from == "GM"
                                        ?back(context)
                                        : provider.backToPreviousScreen();
                                  },
                                )),
                          ),
                        ),
                        sizedBoxWT15,
                        Text_Widget(
                          text: branchSalesPro.bmSalesExcecutiveData.name,
                          fontSize: 18,
                          fontweight: FontWeight.w600,
                          color: black1111,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT13,
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Consumer3<SalesExecutiveProvider,BranchManagerSalesProvider,BranchProvider>(
                    builder: (context99,salesPro,branchSalesPro,branchProo,child) {
                      return Container(
                        width: width,
                        // height: height,
                        decoration: BoxDecoration(
                            color: Colors.transparent,
                            borderRadius: BorderRadius.circular(10),
                            border: Border.all(
                                color: CupertinoColors.inactiveGray
                                    .withOpacity(0.34))),
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              // view container...............
                              sizedBoxHT16,
                              Consumer<BranchManagerSalesProvider>(
                                builder: (context88,data,child) {
                                  return SizedBox(
                                    height: 180,
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        // Left Profile Container
                                        Expanded(
                                          flex: 2,
                                          child: Container(
                                            width: 650,
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius: BorderRadius.circular(10),
                                              border: Border.all(
                                                color: CupertinoColors.inactiveGray
                                                    .withOpacity(0.34),
                                              ),
                                            ),
                                            child: Padding(
                                              padding: const EdgeInsets.all(15),
                                              child: Column(
                                                mainAxisSize: MainAxisSize.min,
                                                children: [
                                                  // Profile Info Row
                                                  Row(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
                                                      // Profile Image
                                                      Container(
                                                        height: 85,
                                                        width: 85,
                                                        decoration: BoxDecoration(
                                                          borderRadius: BorderRadius.circular(20),
                                                          image: DecorationImage(
                                                            image: data.bmSalesExcecutiveData.salesManPhoto != null
                                                                ? data.bmSalesExcecutiveData.salesManPhoto! // ✅ MemoryImage from base64
                                                                : const AssetImage("assets/images/personimg.png")
                                                            as ImageProvider, // ✅ fallback to asset image
                                                            fit: BoxFit.cover,
                                                          ),
                                                        ),
                                                      ),
                                                      const SizedBox(width: 15),
                                                      // Profile Details
                                                      Expanded(
                                                        child: Column(
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .spaceBetween,
                                                              children: [
                                                                Text(
                                                                  "${data.bmSalesExcecutiveData.name}",
                                                                  style: TextStyle(
                                                                    fontSize: 14,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                    color:
                                                                        Colors.black,
                                                                  ),
                                                                ),
                                                              ],
                                                            ),
                                                            const SizedBox(height: 8),
                                                            RichText(
                                                              text: TextSpan(
                                                                children: [
                                                                  TextSpan(
                                                                    text: "EMP ID ",
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      fontSize: 10,
                                                                      color:
                                                                          Colors.grey,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w400,
                                                                    ),
                                                                  ),
                                                                  TextSpan(
                                                                    text: "${data.bmSalesExcecutiveData.empID}",
                                                                    style: GoogleFonts
                                                                        .poppins(
                                                                      fontSize: 12,
                                                                      color:
                                                                          Colors.blue,
                                                                      fontWeight:
                                                                          FontWeight
                                                                              .w600,
                                                                    ),
                                                                  ),
                                                                ],
                                                              ),
                                                            ),
                                                            const SizedBox(height: 4),
                                                            Text(
                                                              "${data.bmSalesExcecutiveData.phoneNumber}",
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                fontWeight:
                                                                    FontWeight.w400,
                                                                color: Colors.grey,
                                                              ),
                                                            ),
                                                            const SizedBox(height: 4),
                                                            Text(
                                                              "EID ${data.bmSalesExcecutiveData.empID}",
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                fontWeight:
                                                                    FontWeight.w400,
                                                                color: Colors.grey,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                  const SizedBox(height: 15),
                                                  // Route Info Row
                                                  Row(
                                                    children: [
                                                      // In charge Route Container
                                                      Container(
                                                        padding: EdgeInsets.symmetric(
                                                            horizontal: 15,
                                                            vertical: 6),
                                                        decoration: BoxDecoration(
                                                          color: Color(0xFFDBF3FF),
                                                          borderRadius:
                                                              BorderRadius.only(
                                                            topRight:
                                                                Radius.circular(26),
                                                            bottomRight:
                                                                Radius.circular(26),
                                                          ),
                                                        ),
                                                        child: Row(
                                                          children: [
                                                            Text(
                                                              "In charge Route",
                                                              style: TextStyle(
                                                                fontSize: 10,
                                                                color:
                                                                    Color(0xFF2C3F7E),
                                                                fontWeight:
                                                                    FontWeight.w400,
                                                              ),
                                                            ),
                                                            const SizedBox(width: 5),
                                                            Container(
                                                              padding: EdgeInsets
                                                                  .symmetric(
                                                                      horizontal: 10,
                                                                      vertical: 4),
                                                              decoration:
                                                                  BoxDecoration(
                                                                color: Colors.white,
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(18),
                                                              ),
                                                              child: Text(
                                                                "${data.bmSalesExcecutiveData.routeNo}",
                                                                style: TextStyle(
                                                                  fontSize: 12,
                                                                  fontWeight:
                                                                      FontWeight.w400,
                                                                  color: Colors.black,
                                                                ),
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      const Spacer(),
                                                      // Communication Buttons
                                                    ],
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                        const SizedBox(width: 40),
                                        // Right Side Containers
                                        Expanded(
                                            flex: 1,
                                            child: Consumer3<BranchManagerSalesProvider,BranchManagerProvider,DashboardScreenProviderForBM>(
                                              builder: (context222,salesPro,branchManagerPro,dashBoardPro,child) {
                                                return GridView(
                                                  physics: NeverScrollableScrollPhysics(),  // ✅ Add this
                                                  shrinkWrap: true,
                                                  gridDelegate:
                                                      SliverGridDelegateWithFixedCrossAxisCount(
                                                          crossAxisCount: 2,
                                                          mainAxisExtent: 80,
                                                          crossAxisSpacing: 10,
                                                          mainAxisSpacing: 10),
                                                  children: [
                                                    buildColumn(
                                                        "Sales Report",
                                                        "assets/icons/report.png",
                                                        double.infinity,
                                                        context ,
                                                            () {
                                                          SalesExecutiveHomeScreenProvider saleExHomePro =
                                                          Provider.of<SalesExecutiveHomeScreenProvider>(context, listen: false);
                                                          SalesExecutiveProvider saleExPro =
                                                          Provider.of<SalesExecutiveProvider>(context, listen: false);

                                                          saleExHomePro.fetchCreditAmount('BM_EXECUTIVE', salesPro.bmSalesExcecutiveData.id);
                                                          saleExHomePro.fetchTotalPaidCreditAmount('BM_EXECUTIVE', salesPro.bmSalesExcecutiveData.id);
                                                          saleExHomePro.notifyDateCt();
                                                          saleExHomePro.toggleDashBoardContainerVisibility(false);

                                                          DateTime day = DateTime.now();
                                                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                          DateTime endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

                                                          saleExPro.checkAccountStatus(salesPro.bmSalesExcecutiveData.id, firstDate, endDate);
                                                          saleExPro.fetchDailyClosingStatus(
                                                            regionID: salesPro.bmSalesExcecutiveData.regionID,
                                                            id: salesPro.bmSalesExcecutiveData.id,
                                                            startOfDay: firstDate,
                                                            endOfDay: endDate,
                                                          );
                                                          saleExHomePro.datePickerDashBoardController.text =
                                                              DateFormat('dd-MM-yyyy').format(day);
                                                          saleExPro.fetchSalesReportForSalesExecutive(
                                                              salesPro.bmSalesExcecutiveData.id, firstDate, endDate);
                                                          saleExPro.getExcessShortageDataForSalesReport();
                                                          mainProvider.updateString('Dashboard');
                                                          callNext(
                                                            BMExcectiveSalesReportScreen(
                                                              userId: salesPro.bmSalesExcecutiveData.id,
                                                              fromWhere: 'BRANCH_MANAGER',
                                                              regionId: salesPro.bmSalesExcecutiveData.regionID,
                                                            ),
                                                            context,
                                                          );
                                                        }),
                                                    buildColumn(
                                                        "Customers",
                                                        "assets/icons/report.png",
                                                        double.infinity,
                                                        context,
                                                        () {
                                                          SalesExecutiveProvider saleExPro= Provider.of<SalesExecutiveProvider>(context,listen: false);
                                                          saleExPro.clearCustomerSearch();
                                                          // saleExPro.selectRouteHome(0);
                                                          mainProvider.currentCustomersScreenTabItem = 'Customers';
                                                          saleExPro.searchAllCustomersList.clear();
                                                          saleExPro.setSalesManEnquiryRoute(salesPro.bmSalesExcecutiveData.routeNo);
                                                          callNext(
                                                              BmViewCustomerScreen(userId:salesPro.bmSalesExcecutiveData.id,userName: salesPro.bmSalesExcecutiveData.name,
                                                                  userPhone: salesPro.bmSalesExcecutiveData.phoneNumber,
                                                                  region: salesPro.bmSalesExcecutiveData.regionName,regionId: salesPro.bmSalesExcecutiveData.regionID), context);

                                                        }),
                                                    buildColumn(
                                                        "Phone Orders",
                                                        "assets/web/icons/phoneorder.png",
                                                        double.infinity,
                                                        context,
                                                        () async {
                                                          salesmanPro.buildingSearchClear();
                                                          DateTime now = DateTime.now();
                                                          DateTime firstDate = DateTime(now.year, now.month, now.day);
                                                          DateTime endDate =
                                                          firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                                                          salesmanPro.updatePhoneOrderDate(now);
                                                          await salesmanPro.fetchBranchWisePhoneOrdersForSalesMan(salesPro.bmSalesExcecutiveData.regionID,'Sales Executive',
                                                              salesPro.bmSalesExcecutiveData.routeNo, "PENDING",firstDate,endDate,salesPro.bmSalesExcecutiveData.id);
                                                          if(widget.from =="GM"){
                                                            // print("➡ staffId       : ${widget.staffId ?? ''}");
                                                            // print("➡ regionId      : ${widget.regionId ?? ''}");
                                                            // print("➡ routeNumber   : ${widget.routeId ?? ''}");
                                                            // print("➡ jobRole       : ${widget.jobrole ?? ''}");
                                                            callNext(PhoneOrderScreenGM(
                                                              addedByName: salesPro.bmSalesExcecutiveData.name,
                                                              addedById: salesPro.bmSalesExcecutiveData.id,
                                                              addedByPhone: salesPro.bmSalesExcecutiveData.phoneNumber,
                                                              userRouteNumber: salesPro.bmSalesExcecutiveData.routeNo,
                                                              fromWhere: 'GM', userDesignation: 'Sales Executive',
                                                              staffId: widget.staffId??'',
                                                              regionId: widget.regionId??'',
                                                              routeNumber: widget.routeId??'',
                                                              jobRole: widget.jobrole??'',
                                                            ), context);
                                                          }else{
                                                            callNext(PhoneOrderScreen(
                                                              addedByName: salesPro.bmSalesExcecutiveData.name,
                                                              addedById: salesPro.bmSalesExcecutiveData.id,
                                                              addedByPhone: salesPro.bmSalesExcecutiveData.phoneNumber,
                                                              userRouteNumber: salesPro.bmSalesExcecutiveData.routeNo,
                                                              fromWhere: 'BRANCH_MANAGER', userDesignation: 'Sales Executive',
                                                            ), context);
                                                          }

                                                        }),

                                                    buildColumn(
                                                        "Current Status",
                                                        "assets/web/icons/phoneorder.png",
                                                        double.infinity,
                                                        context,
                                                            () async {
                                                          if (widget.from == "GM") {
                                                            print("➡ staffId stock     : ${widget.staffId ?? ''}");
                                                            print("➡ regionId stock     : ${widget.regionId ?? ''}");
                                                             branchManagerPro.fetchStockStatusForSalesExecutiveGM(
                                                              widget.staffId ?? '',
                                                              widget.regionId ?? '',
                                                            );
                                                            callNext(
                                                              CurrentStatusScreenBm(from: "route"),
                                                              context,
                                                            );
                                                          } else {
                                                            await branchManagerPro.fetchStockStatusForSalesExecutive(salesPro.bmSalesExcecutiveData.id);

                                                            callNext(
                                                              CurrentStatusScreenBm(from: "route"),
                                                              context,
                                                            );
                                                          }
                                                        }

                                                    ),
                                                  ],
                                                );
                                              }
                                            )),
                                      ],
                                    ),
                                  );
                                }
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                        height: 110,
                                        child: CalenderSalesExcBmView()),
                                  ),
                                  SizedBox(
                                    width: 23,
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      children: [
                                        InkWell(
                                          onTap: () {
                                            salesPro.fromDatePickerSalesExecutiveBM(
                                            context,branchSalesPro.bmSalesExcecutiveData,getType(branchProo.selectedToggleIndex));
                                  },

                                          child: Container(
                                            // width: 170,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 13, horizontal: 16),
                                            decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.34),
                                                    width: 1)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                salesPro.selectedFromDateSalesExecutiveBM !=
                                                        null
                                                    ? Text(DateFormat(
                                                            'dd/MM/yyyy')
                                                        .format(salesPro
                                                            .selectedFromDateSalesExecutiveBM!))
                                                    : Text("From Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                const Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        sizedBoxHT15,
                                        InkWell(
                                          onTap: () {
                                            salesPro
                                                .toDatePickerSalesExecutiveBM(
                                                context,branchSalesPro.bmSalesExcecutiveData,getType(branchProo.selectedToggleIndex));
                                          },
                                          child: Container(
                                            // width: 170,
                                            padding: const EdgeInsets.symmetric(
                                                vertical: 13, horizontal: 16),
                                            decoration: BoxDecoration(
                                                color: Colors.transparent,
                                                borderRadius:
                                                    BorderRadius.circular(14),
                                                border: Border.all(
                                                    color: CupertinoColors
                                                        .inactiveGray
                                                        .withOpacity(0.34),
                                                    width: 1)),
                                            child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                salesPro.selectedToDateSalesExecutiveBM !=
                                                        null
                                                    ? Text(DateFormat(
                                                            'dd/MM/yyyy')
                                                        .format(salesPro
                                                            .selectedToDateSalesExecutiveBM!))
                                                    : Text("To Date",
                                                        style:
                                                            GoogleFonts.poppins(
                                                          color: grey5454,
                                                          fontWeight:
                                                              FontWeight.w400,
                                                          fontSize: 14,
                                                        )),
                                                const Icon(
                                                  Icons.calendar_month,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Row(
                                children: [
                                  Consumer<SalesExecutiveProvider>(
                                      builder: (context11,salesPro,child) {
                                      return Container(
                                        width: 420,
                                        height: 60,
                                        decoration: BoxDecoration(
                                            color: Colors.transparent,
                                            borderRadius: BorderRadius.circular(10),
                                            border: Border.all(
                                                color: CupertinoColors.inactiveGray
                                                    .withOpacity(0.34))),
                                        child: Center(
                                          child: Row(
                                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              const SizedBox(width: 13),
                                              _buildToggleButton(
                                                  context, 0, 'Enquiries',
                                                  count: salesPro.filterEnquiriesList.length),
                                              const SizedBox(width: 25),
                                              _buildToggleButton(context, 1, 'Sales',
                                                  count: salesPro.filterEnquiriesList.length),
                                              const SizedBox(width: 25),
                                              _buildToggleButton(
                                                  context, 2, 'Follow-Up',
                                                  count: salesPro.filterEnquiriesList.length),
                                            ],
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  Consumer<BranchManagerSalesProvider>(
                                    builder: (context,value,child) {
                                      return InkWell(
                                        onTap: (){
                                          salesPro.clearBranchWiseSalesDateFilters();
                                          DateTime day = DateTime.now();
                                          DateTime firstDate = DateTime(day.year, day.month, day.day);
                                          DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                          salesPro.fetchEnquiries(value.bmSalesExcecutiveData.id
                                              ,"SAVED",value.bmSalesExcecutiveData.regionID,
                                              value.bmSalesExcecutiveData.routeNo,firstDate,endDate);
                                          provider.showSalesExecutiveActiveDetailScreen();
                                        },
                                        child: Container(
                                          // margin: EdgeInsets.only(top: 10),
                                          width: 35,
                                          height: 35,
                                          // padding: EdgeInsets.all(5),
                                          decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: blue3F9D,
                                          ),
                                          alignment: Alignment.center,
                                          child: const Icon(
                                            Icons.refresh,
                                            color: Colors.white,
                                          ),
                                        ),
                                      );
                                    }
                                  ),
                          SizedBox(
                                    width: 20,
                                  ),
                                  Expanded(
                                    child: Container(
                                      height: 37,
                                      child: ListView.builder(
                                        shrinkWrap: true,
                                        scrollDirection: Axis.horizontal,
                                        // Set scroll direction to horizontal
                                        itemCount: listImages.length,
                                        itemBuilder: (context, index) {
                                          return Padding(
                                            padding: const EdgeInsets.symmetric(
                                                horizontal:
                                                    8.0), // Adds space between items
                                            child: Row(
                                              children: [
                                                Image.asset(
                                                  listImages[index],
                                                  width: 15,
                                                  height: 15,
                                                ),
                                                SizedBox(width: 10),
                                                Text(
                                                  listNames[index],
                                                  style: TextStyle(fontSize: 12),
                                                ),
                                              ],
                                            ),
                                          );
                                        },
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 10,
                              ),

                              sizedBoxHT18,
                              // Conditional Rendering of Widgets
                              if (branchValue.selectedToggleIndex == 0)
                                SalesExecutiveEnquiriesList_BM(), // Enquiry Page Widget
                              if (branchValue.selectedToggleIndex == 1)
                                SalesExecutiveEnquiriesList_BM(), // Sales Page Widget
                                // SalesExecutiveSalesListt_BM(), // Sales Page Widget
                              if (branchValue.selectedToggleIndex == 2)
                                SalesExecutiveFollowUppListt_BM(), // Follow-Up Page Widget

                              const SizedBox(height: 20),
                            ],
                          ),
                        ),
                      );
                    }
                  ),
                )
              ],
            ),
          ));
    });
  }

  Widget _buildToggleButton(BuildContext context, int index, String text,
      {int? count}) {
    SalesExecutiveProvider salesExecutiveProvider=Provider.of<SalesExecutiveProvider>(context,listen: false);

    final generalController = Provider.of<BranchProvider>(context);
    final isSelected = generalController.selectedToggleIndex == index;

    return Consumer<BranchManagerSalesProvider>(
      builder: (context,value,chilld) {
        return GestureDetector(
          onTap: () {
            print(' FJRIFJRF ');
            salesExecutiveProvider.clearBranchWiseSalesDateFilters();
            generalController.updateToggleIndex(index);
            DateTime day = DateTime.now();
            DateTime firstDate = DateTime(day.year, day.month, day.day);
            DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
              salesExecutiveProvider.fetchEnquiries(value.bmSalesExcecutiveData.id,getType(index),
                  value.bmSalesExcecutiveData.regionID,value.bmSalesExcecutiveData.routeNo,
                  firstDate,endDate);
          },
          child: Container(
            height: 45,
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              color: isSelected ? const Color(0xFF3F51B5) : Colors.grey[100],
              borderRadius: BorderRadius.circular(9),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  text,
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    color: isSelected ? Colors.white : Colors.black,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                // Display count only if it's selected
                if (isSelected && count != null) ...[
                  const SizedBox(width: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      count.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 10,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      }
    );
  }
}


String getType(int index){
  if(index==0){
    return 'SAVED';
  }else if(index==1){
    return 'SALES';
  }else{
    return 'FOLLOW_UP';
  }

}
