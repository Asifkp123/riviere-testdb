import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/authProviderForBM.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/branchProvider.dart';
import 'package:riviere/Modules/Branch%20Manager%20(web)/Branch%20Controller/dashboardScreenProviderforBM.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/customersScreen.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Cashier(Web)/Controllers/casher_controller.dart';
import '../../../../Cashier(Web)/Views/cashier_homescreen.dart';
import '../../../../Cashier(Web)/models/searchRoute_Model.dart';
import '../../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../../SalesManager/views/Routes/buidingWidget.dart';
import '../../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Salesman/views/customerScreen/widgets/salesmanCustomersList.dart';
import '../../../../Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import '../Provider/branchManager_sales_provider.dart';
import '../Sales Executives/Widgets/cards.dart';
import 'Widgets/BMhorizontalCalender.dart';
import 'Widgets/BuildingContainerSalesMenBM.dart';
import 'branch_buildings_with_floorCard.dart';

class SalesMenviewActive extends StatelessWidget {
   String? from;
   SalesMenviewActive({super.key,this.from});

  List<String> listImages = [
    "assets/web/icons/personBlack.png",
    "assets/web/icons/callList.png",
    "assets/icons/buildingblackicon.png",
    "assets/icons/floor.png",
    "assets/web/icons/bedList.png",
    "assets/icons/bottleOutlined.png",
    "assets/icons/location.png",
    "assets/icons/routeIcon.png",
    "assets/web/icons/customer id.png",
    "assets/web/icons/price.png",
    "assets/web/icons/newgreenList.png",
    "assets/web/icons/dnd list.png",
    "assets/web/icons/vacation list.png",
  ];

  List<String> listNames = [
    "Customer Name",
    "Phone Number",
    "Building",
    "Floor",
    "Floor",
    "Bottle",
    "Region",
    "Route",
    "Customer ID",
    "Prize",
    "New",
    "DND",
    "Vacation",
  ];

  int selectedIndex = 1;

  @override
  Widget build(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForBM>(context);
    String selectedCategory = "Inventory Out";
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<BranchProvider>(builder: (context, branchValue, child) {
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
                            from == "GM"?
                                back(context):
                            provider.backToPreviousScreen();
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
                                    from == "GM"?
                                    back(context):
                                    provider.backToPreviousScreen();
                                  },
                                )),
                          ),
                        ),
                        sizedBoxWT15,
                        Consumer<BranchManagerSalesProvider>(
                          builder: (context, salesValue, child) {
                            return Text_Widget(
                              text: salesValue.salesmanDetails.staffName,
                              fontSize: 18,
                              fontweight: FontWeight.w600,
                              color: black1111,
                            );
                          },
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
                  child: Consumer2<BranchManagerSalesProvider,SalesManProvider>(
                    builder: (context,value,salesPro,child) {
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
                              SizedBox(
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
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                              20),
                                                      image: DecorationImage(
                                                        image:value.salesmanDetails.salesManPhoto ??
                                                            const AssetImage("assets/images/personimg.png") as ImageProvider,
                                                        fit: BoxFit.fill,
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
                                                              value.salesmanDetails.staffName,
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
                                                                text: '${value.salesmanDetails.empID}',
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
                                                          "${value.salesmanDetails.staffPhone}",
                                                          style: TextStyle(
                                                            fontSize: 10,
                                                            fontWeight:
                                                                FontWeight.w400,
                                                            color: Colors.grey,
                                                          ),
                                                        ),
                                                        const SizedBox(height: 4),
                                                        Text(
                                                          "EID ${value.salesmanDetails.empID}",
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
                                                            "${value.salesmanDetails.routeNumber.join(', ')}",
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
                                                  // Communication Button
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
                                        child: Consumer2<BranchManagerSalesProvider,SalesExecutiveProvider>(
                                          builder: (context,value,salesExPro,child) {
                                            return GridView(
                                              shrinkWrap: true,
                                              gridDelegate:
                                                  SliverGridDelegateWithFixedCrossAxisCount(
                                                      crossAxisCount: 2,
                                                      mainAxisExtent: 80,
                                                      crossAxisSpacing: 10,
                                                      mainAxisSpacing: 10,

                                                  ),
                                              children: [
                                                buildColumn(
                                                    "Sales Report",
                                                    "assets/icons/report.png",
                                                    double.infinity,
                                                    context,
                                                    () async {
                                                      SaleReportScreenProvider salesReportPro = Provider.of<SaleReportScreenProvider>(context, listen: false);
                                                      SalesManProvider salesManPro = Provider.of<SalesManProvider>(context, listen: false);

                                                      DateTime day = DateTime.now();
                                                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                                      salesReportPro.setSalesDashboardDateDefault();
                                                      salesReportPro.fetchDashboardReportForSalesman(value.salesmanDetails.staffId,firstDate,endDate);
                                                      salesReportPro.selectCategory('Dashboard');
                                                      salesManPro.fetchBMTotalPaidCreditAmount(value.salesmanDetails.routeNumber.first);
                                                      salesManPro.fetchCreditAmountForBm(value.salesmanDetails.staffId,value.salesmanDetails.routeNumber.first);
                                                      callNext(SalesReportScreen(userId: value.salesmanDetails.staffId, route: value.salesmanDetails.routeNumber.first, fromWhere: 'SALES_MANAGER',), context);

                                                    }),
                                                buildColumn(
                                                    "Customers",
                                                    "assets/icons/report.png",
                                                    double.infinity,
                                                    context,
                                                    () {
                                                      final salesManPro = Provider.of<SalesManProvider>(context, listen: false);
                                                      salesExPro.clearCalenderVariables();
                                                      salesManPro.categorySelection('Enquiries');
                                                      DateTime day = DateTime.now();
                                                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                                                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                                      salesExPro.fetchEnquiries(value.salesmanDetails.staffId,"SAVED",
                                                          value.salesmanDetails.regionId,value.salesmanDetails.routeNumber.first,firstDate,endDate);
                                                      callNext(CustomersScreen(
                                                        regionId: value.salesmanDetails.regionId,
                                                        region: value.salesmanDetails.region,
                                                        userName: value.salesmanDetails.staffName,
                                                        route:value.salesmanDetails.routeNumber.first ,
                                                        userId: value.salesmanDetails.staffId,
                                                        userPhone: value.salesmanDetails.staffPhone,
                                                          fromWhere:'BRANCH_MANAGER'
                                                      ), context);

                                                    }),
                                                buildColumn(
                                                    "Phone Orders",
                                                    "assets/web/icons/phoneorder.png",
                                                    double.infinity,
                                                    context,
                                                    () async {
                                                      final homeProvider =
                                                      Provider.of<SalesmenHomescreenProvider>(context, listen: false);
                                                      DateTime now = DateTime.now();
                                                      DateTime firstDate = DateTime(now.year, now.month, now.day);
                                                      DateTime endDate =
                                                      firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));
                                                      salesPro.buildingSearchClear();
                                                      salesPro.updatePhoneOrderDate(now);

                                                      homeProvider.selectCategoryPhoneOrder('Pending');
                                                      callNext(PhoneOrderScreen(
                                                        addedByName: value.salesmanDetails.staffName,
                                                        addedById: value.salesmanDetails.staffId,
                                                        addedByPhone: value.salesmanDetails.staffPhone,
                                                        userRouteNumber: value.salesmanDetails.routeNumber.first,
                                                        fromWhere: 'BRANCH_MANAGER',
                                                        userDesignation: value.salesmanDetails.staffJobRole,
                                                      ), context);
                                                      await salesPro.markOrdersAsViewed(value.salesmanDetails.staffId);
                                                      await salesPro.fetchPhoneOrdersForSalesMan(value.salesmanDetails.regionId!,
                                                          value.salesmanDetails.staffJobRole,
                                                          value.salesmanDetails.routeNumber.first??"",
                                                          "PENDING",firstDate,endDate);
                                                    }),
                                              ],
                                            );
                                          }
                                        )),
                                  ],
                                ),
                              ),
                              Row(
                                children: [
                                  Expanded(
                                    flex: 4,
                                    child: Container(
                                        height: 110,
                                        child: BMHorizontalCalendar()),
                                  ),
                                  SizedBox(
                                    width: 23,
                                  ),
                                  Expanded(
                                    flex: 1,
                                    child: Column(
                                      children: [
                                        InkWell(
                                          onTap: () => salesPro
                                              .fromDatePickerSalesMenBM(context),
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
                                                salesPro.selectedFromDateSalesMenBM !=
                                                        null
                                                    ? Text(DateFormat(
                                                            'dd/MM/yyyy')
                                                        .format(salesPro
                                                            .selectedFromDateSalesMenBM!))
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
                                        Consumer<BranchProvider>(
                                          builder: (context,branchPro,child) {
                                            return InkWell(
                                              onTap: () {
                                                final type = switch (branchPro.selectedToggleIndex) {
                                                  0 => 'pending',
                                                  1 => 'completed',
                                                  _ => 'cancelled',
                                                };

                                                final details = value.salesmanDetails;

                                                salesPro.toDatePickerSalesMenBM(
                                                  context,
                                                  type,
                                                  details.routeIds.first,
                                                  details.regionId,
                                                  details.routeNumber.first,
                                                  details.section,
                                                );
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
                                                    salesPro.selectedToDateSalesMenBM !=
                                                            null
                                                        ? Text(DateFormat(
                                                                'dd/MM/yyyy')
                                                            .format(salesPro
                                                                .selectedToDateSalesMenBM!))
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
                                            );
                                          }
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              SizedBox(
                                height: 20,
                              ),
                              Row(
                                children: [
                                  Container(
                                    width: 450,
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
                                              context, 0, 'Pending',
                                              count: 50),
                                          const SizedBox(width: 25),
                                          _buildToggleButton(
                                              context, 1, 'Completed',
                                              count: 50),
                                          const SizedBox(width: 25),
                                          _buildToggleButton(
                                              context, 2, 'Cancelled',
                                              count: 50),
                                        ],
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    width: 20,
                                  ),
                                  Expanded(
                                    child: Consumer<SalesManProvider>(
                                      builder: (context32, salesmanPro, child) {
                                        return Selector<SalesManProvider, String?>(
                                            selector: (_, provider) => provider.searchQuery,
                                            builder: (context, searchQuery, child) {
                                              final controller = context.read<SalesManProvider>().searchController;
                                              if (searchQuery != null && controller.text != searchQuery) {
                                                controller.text = searchQuery; // Sync controller with provider
                                              }

                                              return TextFormField(
                                                controller: controller,
                                                decoration: InputDecoration(
                                                  border: OutlineInputBorder(
                                                    borderSide: BorderSide.none,
                                                    borderRadius: BorderRadius.circular(12),
                                                  ),
                                                  hintText: "Search Customer or Buildings",
                                                  contentPadding: const EdgeInsets.only(top: 5),
                                                  hintStyle: const TextStyle(
                                                    fontSize: 11,
                                                    color: grey5454,
                                                    fontWeight: FontWeight.w400,
                                                  ),
                                                  fillColor: whiteFFFF,
                                                  filled: true,
                                                  prefixIcon: const Icon(Icons.search),
                                                ),
                                                onChanged: (value) {
                                                  salesmanPro.searchCustomerOrBuildings(value);
                                                },
                                              );
                                            }
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                height: 37,
                                child: ListView.builder(
                                  scrollDirection: Axis
                                      .horizontal, // Set scroll direction to horizontal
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

                              sizedBoxHT18,
                              // Consumer<AuthProviderForBM>(
                              //   builder: (context,pro,child) {
                              //     return BranchBuildingsWithFloorCard(addedById: pro.bmDetails.id.toString(),addedByName:pro.bmDetails.name.toString() ,
                              //       addedByPhone: pro.bmDetails.phoneNumber.toString(),);
                              //   }
                              // ),
                              Consumer2<AuthProviderForBM, BranchManagerSalesProvider>(
                                  builder: (context, authPro, salesValue, child) {
                                    String addedById;
                                    String addedByName;
                                    String addedByPhone;


                                    if (from == "GM") {
                                      addedById = salesValue.salesmanDetails.staffId;
                                      addedByName = salesValue.salesmanDetails.staffName;
                                      addedByPhone = salesValue.salesmanDetails.staffPhone;
                                    }

                                    else {
                                      addedById = authPro.bmDetails?.id.toString() ?? "";
                                      addedByName = authPro.bmDetails?.name.toString() ?? "";
                                      addedByPhone = authPro.bmDetails?.phoneNumber.toString() ?? "";
                                    }

                                    return BranchBuildingsWithFloorCard(
                                      addedById: addedById,
                                      addedByName: addedByName,
                                      addedByPhone: addedByPhone,
                                    );
                                  }
                              ),
                              // BuildingContainersSalesMen_BM(context),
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
    final generalController = Provider.of<BranchProvider>(context);
    final isSelected = generalController.selectedToggleIndex == index;

    return Consumer2<BranchManagerSalesProvider,SalesManProvider>(
      builder: (context,value,salesmanPro,child) {
        return GestureDetector(
          onTap: () async {
            generalController.updateToggleIndex(index);
            SalesManProvider salesManProvider=Provider.of<SalesManProvider>(context,listen: false);
            SalesmenHomescreenProvider salesmenHomescreenProvider=Provider.of<SalesmenHomescreenProvider>(context,listen: false);
            final now = salesmanPro.selectedDate;
            final firstDate =  DateTime(now.year, now.month, now.day);
            final endDate = firstDate.add(const Duration(hours: 23, minutes: 59, seconds: 59));

            SharedPreferences prefs = await SharedPreferences.getInstance();
            String regionID = prefs.getString('regionId').toString();

            if (value.salesmanDetails != null &&
                value.salesmanDetails.routeIds != null &&
                value.salesmanDetails.routeIds.isNotEmpty &&
                value.salesmanDetails.routeNumber != null &&
                value.salesmanDetails.routeNumber.isNotEmpty) {

              salesmenHomescreenProvider.selectCategory(text);

              salesManProvider.fetchSaleBuildings(
                text.toLowerCase(),
                firstDate,
                endDate,
                value.salesmanDetails.routeIds.first,
                value.salesmanDetails.routeNumber.first,
                regionID,
                value.salesmanDetails.section ?? '',
              );
            } else {
              debugPrint('❌ Missing salesman route details or data not loaded yet.');
            }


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
                  Consumer<SalesManProvider>(
                    builder: (context,value,child) {
                      return Container(
                        padding:
                            const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.2),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Text(
                          value.getCount(text),
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 10,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      );
                    }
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
