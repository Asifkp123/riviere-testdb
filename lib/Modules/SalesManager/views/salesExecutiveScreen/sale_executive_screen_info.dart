import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveProvider.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders_screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutiveReportScreen/salesExecutiveReports_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/stock_transfer.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/vehicle_status.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarBox_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/customerCardWidget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../../Sales Executive/models/customerDetailsModel.dart';
import '../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../Customers/widgets/searchWidgetWithAutoComplete.dart';
import '../Routes/homeScreen/edit_salesExecutive_for_route.dart';
import '../SalesManScreen/Views/SalesmanWithThreeTab.dart';
import 'Customers/Customers_salesexecutive.dart';
import 'customerDetailScreenForSalesExective.dart';
import 'widgets/customtabbar_for_salesenquiries.dart';

class SaleExecutiveScreenInfo extends StatelessWidget {
  final String staffName;
  final String staffEMPID;
  final String staffPhoneNumber;
  final String staffEID;
  final String staffRoutes;
  final String staffImage;
  final String staffId;
  final String status;
  final String staffLatitude;
  final String staffLongitude;
  final String staffRegion;
  final String staffRegionId;
   SaleExecutiveScreenInfo({super.key,
   required this.staffName,
   required this.staffEMPID,
   required this.staffPhoneNumber,
   required this.staffEID,
   required this.staffRoutes,
   required this.staffImage,
   required this.staffId,
   required this.status,
   required this.staffLatitude,
   required this.staffLongitude,
   required this.staffRegion,
   required this.staffRegionId,
   });

  @override
  Widget build(BuildContext context) {

    final admin = Provider.of<SalesManagerMainProvider>(context, listen: false);


    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveProvider>(
      builder: (context2,exe,child) {

        return Consumer<SalesManagerMainProvider>(
          builder: (context1,sale,child) {
            String currentTabStatus = sale.filtersalesExecutiveEnquiryList.isNotEmpty
                ? sale.filtersalesExecutiveEnquiryList.first.enquiryStatus
                : "SAVED";

            // Convert status to tab name
            String currentTab = "Enquiries"; // Default
            if (currentTabStatus == "SALE") {
              currentTab = "Sales";
            } else if (currentTabStatus == "FOLLOW_UP") {
              currentTab = "Follow-Up";
            }
            return Consumer<SalesExecutiveScreenProvider>(
                builder: (context1, value1, chaild) {
              return Scaffold(
                backgroundColor: whiteF4F4,
                appBar: Appbar_Widget(
                  title: "Sale Executive",
                  fontSize: 16,
                  fontWeight: wt600,
                ),
                body: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  child: SingleChildScrollView(
                    child: Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(8),
                          margin: EdgeInsets.only(bottom: 10),
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Column(
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Container(
                                    height: height / 10,
                                    width: width / 5,
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(17),
                                      image: staffImage != null && staffImage.isNotEmpty
                                          ? DecorationImage(
                                        image: NetworkImage(staffImage),
                                        fit: BoxFit.cover,
                                      )
                                          : null,
                                    ),
                                    child: (staffImage == null || staffImage.isEmpty)
                                        ? Icon(Icons.account_circle, size: width / 6, color: Colors.grey)
                                        : null,
                                  ),

                                  sizedBoxWT5,
                                  Expanded(
                                    child: Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: staffName,
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: "EMP ID ",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 10,
                                                  color: grey5454,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              TextSpan(
                                                text: staffEMPID,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 12,
                                                  color: blue008E,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Text_Widget(
                                          text: staffPhoneNumber,
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                          color: grey5454,
                                        ),
                                        RichText(
                                          text: TextSpan(
                                            children: [
                                              TextSpan(
                                                text: "EMIRATE ID ",
                                                style: GoogleFonts.poppins(
                                                  fontSize: 10,
                                                  color: grey5454,
                                                  fontWeight: FontWeight.w400,
                                                ),
                                              ),
                                              TextSpan(
                                                text: staffEID,
                                                style: GoogleFonts.poppins(
                                                  fontSize: 10,
                                                  color: grey5454,
                                                  fontWeight: FontWeight.w600,
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),

                                  SizedBox(height: 44,),
                                  Consumer<SalesManagerHomeScreenProvider>(
                                      builder: (context1, value1, child) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(vertical: 20.0,horizontal: 20),
                                      child: Row(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,

                                        children: [
                                          sizedBoxWT10,
                                          InkWell(
                                            onTap: () {
                                              print('map Button clicked');
                                              final double latitude = double.tryParse(staffLatitude.toString()) ?? 0.0;
                                              final double longitude = double.tryParse(staffLongitude.toString()) ?? 0.0;

                                              launchMaps(latitude, longitude);
                                            },
                                            child: Image.asset(
                                              'assets/mapButton.png',
                                              scale: 3,
                                            ),
                                          ),
                                          SizedBox(width: 10,),
                                          InkWell(
                                            onTap: () {
                                              whatsappLaunch(number:staffPhoneNumber, message: '');
                                            },
                                            child: Image.asset(
                                              'assets/whatsAppButton.png',
                                              scale: 3,
                                            ),
                                          ),
                                          SizedBox(width: 10,),
                                          InkWell(
                                            onTap: () {
                                              launchUrl(Uri.parse("tel://${staffPhoneNumber}"));
                                            },
                                            child: Image.asset(
                                              'assets/callButton.png',
                                              scale: 2.8,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  staffRoutes.length > 1
                                      ? Container(
                                          padding: const EdgeInsets.only(
                                              top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              SingleChildScrollView(
                                                scrollDirection: Axis.horizontal,
                                                child: Row(
                                                  children: [
                                                    ...staffRoutes.split(",").map((route) {
                                                      return Padding(
                                                        padding: const EdgeInsets.only(
                                                            left: 5),
                                                        child: Container(
                                                          padding: const EdgeInsets
                                                              .symmetric(
                                                              horizontal: 10,
                                                              vertical: 4),
                                                          decoration: BoxDecoration(
                                                            color: whiteFFFF,
                                                            borderRadius:
                                                                BorderRadius.circular(
                                                                    18),
                                                          ),
                                                          child: Center(
                                                            child: Text_Widget(
                                                              text: route,
                                                              fontSize: 12,
                                                              fontweight:
                                                                  FontWeight.w400,
                                                              color: Colors.black,
                                                            ),
                                                          ),
                                                        ),
                                                      );
                                                    }),
                                                  ],
                                                ),
                                              ),
                                            ],
                                          ),
                                        )
                                      : Container(
                                          padding: const EdgeInsets.only(
                                              top: 1, left: 6, right: 6, bottom: 1),
                                          decoration: const BoxDecoration(
                                            borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(26),
                                              bottomRight: Radius.circular(26),
                                            ),
                                            color: blueDBF3,
                                          ),
                                          child: Row(
                                            children: [
                                              const Text_Widget(
                                                text: "In charge Route",
                                                fontSize: 10,
                                                fontweight: FontWeight.w400,
                                                color: blue2C3F,
                                              ),
                                              sizedBoxWT5,
                                              Container(
                                                padding: const EdgeInsets.symmetric(
                                                    horizontal: 10, vertical: 4),
                                                decoration: BoxDecoration(
                                                  color: whiteFFFF,
                                                  borderRadius:
                                                      BorderRadius.circular(18),
                                                ),
                                                child: Center(
                                                  child: Text_Widget(
                                                    text: staffRoutes,
                                                    fontSize: 12,
                                                    fontweight: FontWeight.w400,
                                                    color: Colors.black,
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                  sizedBoxWT5,
                                ],
                              )
                            ],
                          ),
                        ),
                        sizedBoxHT10,
                        value1.selectedCategory == "Enquiries"
                            ? Container(
                                padding:
                                    EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                                decoration: BoxDecoration(
                                  color: whiteFFFF,
                                  borderRadius: BorderRadius.circular(12),
                                  boxShadow: [
                                    BoxShadow(
                                      color: grey.withOpacity(0.1),
                                      spreadRadius: 0,
                                      blurRadius: 2,
                                      offset: const Offset(0, 0),
                                    ),
                                  ],
                                ),
                                child: HorizontalCalendar(staffRegionId: '',),
                              )
                            : SizedBox.shrink(),
                        sizedBoxHT10,
                        Container(
                          padding: EdgeInsets.symmetric(horizontal: 10, vertical: 18),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              _buildColumn(
                                "Customers",
                                "assets/images/user-group.png",
                                width / 7.5,
                                context,
                                () => Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                        builder: (_) => Customers_salesexecutive(addedByName: staffName,region: staffRegion,))),
                              ),
                              Consumer<SaleReportScreenProvider>(
                                  builder: (context12,salesReportPro,child) {
                                  return _buildColumn(
                                    "Sales Report",
                                    "assets/images/lab_profile.png",
                                    width / 7.5,
                                    context,
                                    () {
                                      DateTime day = DateTime.now();
                                      DateTime firstDate = DateTime(day.year, day.month, day.day);
                                      DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                      salesReportPro.setSalesDashboardDateDefault();
                                      salesReportPro.fetchDashboardReportForSalesman(staffId,firstDate,endDate);
                                      salesReportPro.selectCategory('Dashboard');
                                      callNext(SalesReportScreen(userId: staffId, route: staffRoutes, fromWhere: 'SALES_MANAGER',), context);
                                    },
                                    // () => Navigator.push(
                                    //     context,
                                    //     MaterialPageRoute(
                                    //         builder: (_) => SalesExecutiveReportScreen())),
                                  );
                                }
                              ),
                              _buildColumn(
                                "Transfer\nReport",
                                "assets/images/forward.png",
                                width / 7.5,
                                context,
                                () {
                                  final stock = Provider.of<SalesManagerMainProvider>(context, listen: false);
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                          builder: (_) =>
                                              StockTransferexecutive_SalesManager(
                                                addedByName: '',addedById: staffId,
                                                addedByPhone: '',userRoute: '',regionId: staffRegionId,
                                              )));
                                }
                              ),
                              _buildColumn(
                                "Vehicle\nStatus",
                                "assets/images/bar_chart_4_bars.png",
                                width / 7.5,
                                context,
                                () => Navigator.push(context,
                                    MaterialPageRoute(builder: (_) => VehicleStatus(
                                      addedByName: '',addedById: staffId,
                                      addedByPhone: '',userRoute: '',regionId: staffRegionId,isExecutive: true,
                                    )
                                    )),
                              ),
                            ],
                          ),
                        ),
                        sizedBoxHT12,
                        CustomTabbarForSalesExecutiveEnquiries(
                          onCategorySelected: value1.onCategorySelected,
                          EnquiriesCount:sale.enquiriesCount,
                          followUpCount: 4,
                          SalesCount: sale.salesCount,
                         staffId: staffId,staffRegion: staffRegion,
                        ),
                        sizedBoxHT10,
                        Consumer<SalesManagerMainProvider>(
                          builder: (context2, value2, child) {
                            return Row(
                              children: [
                                Expanded(
                                  flex: value2.isDateVisible ? 2 : 7,
                                  child: SalesExecutiveDetailsPageSearch(
                                    staffDetailPageListSalesExecutive: admin.salesExecutiveEnquiryList,
                                    label: "Search",
                                    textColor: grey9B9B,
                                    onCustomerSelected: (salesMen) async {
                                      value2.searchExecutiveEnquiry(salesMen.customerName);
                                      // If you want to get customer details & navigate, you can uncomment below:
                                      // String enquiryId = salesMen.enquiryId;
                                      // CustomerDetailsModel? customerDetails = await exe.getCustomerDetails(enquiryId);
                                      // callNext(CustomerDetailScreenForSalesExecutive3TabInfo(
                                      //   customer: customerDetails!,
                                      // ), context);
                                    },
                                  ),
                                ),
                                sizedBoxWT5,
                                Expanded(
                                  child: CalenderBox_Widget(
                                    staffId: staffId,
                                    currentTab: currentTab,
                                    staffregion: staffRegion,
                                  ),
                                )
                              ],
                            );
                          },
                        ),

                        sizedBoxHT12,
                        SizedBox(
                          width: width / 1.08,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.corporate_fare_outlined,
                                      size: 12,
                                      color: black0000,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: 'Building',
                                      fontSize: font12,
                                      color: grey8181,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    const Image(
                                      image: AssetImage('assets/icons/stackIcon.png'),
                                      width: 12,
                                      color: black0000,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: 'floor',
                                      fontSize: font12,
                                      color: grey8181,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Row(
                                  children: [
                                    const Icon(
                                      Icons.circle,
                                      size: 12,
                                      color: greenCF08,
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: 'New',
                                      fontSize: font12,
                                      color: grey8181,
                                    ),
                                  ],
                                ),
                              ),
                              SizedBox(
                                  child: Row(
                                children: [
                                  const Icon(
                                    Icons.remove_circle,
                                    size: 12,
                                    color: red30000,
                                  ),
                                  sizedBoxWT3,
                                  Text_Widget(
                                    text: 'DND',
                                    fontSize: font12,
                                    color: grey8181,
                                  ),
                                ],
                              )),
                              sizedBoxWT10,
                              // Stack(
                              //   clipBehavior: Clip.none,
                              //   children: [
                              //     InkWell(
                              //       onTap: () {
                              //         Navigator.push(
                              //             context,
                              //             MaterialPageRoute(
                              //               builder: (context) => PhoneOrdersScreen(route:staffRoutes ,userId: staffId,userName:staffName ,userDesignation: '',userPhone:staffPhoneNumber,),
                              //             ));
                              //       },
                              //       child: Container(
                              //         padding: EdgeInsets.symmetric(
                              //             horizontal: 7, vertical: 8),
                              //         decoration: BoxDecoration(
                              //           color: blue8ED0,
                              //           borderRadius: BorderRadius.circular(22),
                              //         ),
                              //         child: Row(
                              //           mainAxisAlignment: MainAxisAlignment.center,
                              //           crossAxisAlignment: CrossAxisAlignment.center,
                              //           children: [
                              //             Image.asset("assets/icons/order.png",
                              //                 scale: 2),
                              //             sizedBoxWT5,
                              //             Text_Widget(
                              //               text: "Phone Orders",
                              //               fontSize: 13,
                              //               color: Colors.white,
                              //             ),
                              //           ],
                              //         ),
                              //       ),
                              //     ),
                              //     Positioned(
                              //       top: -6,
                              //       right: 0,
                              //       child: CircleAvatar(
                              //         radius: 9,
                              //         backgroundColor: Colors.red,
                              //         child: Text(
                              //           "3",
                              //           style: TextStyle(
                              //             color: Colors.white,
                              //             fontSize: 12,
                              //             fontWeight: FontWeight.w400,
                              //           ),
                              //         ),
                              //       ),
                              //     ),
                              //   ],
                              // ),
                              Stack(
                                clipBehavior: Clip.none,
                                children: [
                                  InkWell(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (context) => PhoneOrdersScreen(
                                            route: staffRegion,
                                            userId: staffId,
                                            userName: staffName,
                                            userDesignation: '',
                                            userPhone: staffPhoneNumber,from: '',whereFrom: 'info',
                                          ),
                                        ),
                                      );
                                    },
                                    child: Container(
                                      padding: EdgeInsets.symmetric(horizontal: 7, vertical: 8),
                                      decoration: BoxDecoration(
                                        color: blue8ED0,
                                        borderRadius: BorderRadius.circular(22),
                                      ),
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Image.asset("assets/icons/order.png", scale: 2),
                                          sizedBoxWT5,
                                          Text_Widget(
                                            text: "Phone Orders",
                                            fontSize: 13,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),

                                  /// 🔴 Dynamic Order Count Badge
                                  Positioned(
                                    top: -6,
                                    right: 0,
                                    child: FutureBuilder<int>(
                                      future: admin.getPhoneOrdersCount(staffId),
                                      builder: (context, snapshot) {
                                        if (snapshot.connectionState == ConnectionState.waiting) {
                                          return SizedBox(); // or CircularProgressIndicator()
                                        }
                                        if (!snapshot.hasData || snapshot.data == 0) {
                                          return SizedBox(); // No orders = no badge
                                        }

                                        return CircleAvatar(
                                          radius: 9,
                                          backgroundColor: Colors.red,
                                          child: Text(
                                            snapshot.data.toString(),
                                            style: TextStyle(
                                              color: Colors.white,
                                              fontSize: 12,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                        );
                                      },
                                    ),
                                  ),
                                ],
                              ),

                            ],
                          ),
                        ),
                        sizedBoxHT12,
                        getContentForSelectedCategory(value1.selectedCategory),
                      ],
                    ),
                  ),
                ),
              );
            });
          }
        );
      }
    );
  }

  Widget _buildColumn(
    String text,
    String imagePath,
    double width,
    BuildContext context,
    VoidCallback onTap,
  ) {
    return Column(
      children: [
        InkWell(
          onTap: onTap,
          child: Container(
            height: 50,
            width: width,
            padding: EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: blue008E,
            ),
            child: Center(
              child: Image.asset(imagePath, scale: 3),
            ),
          ),
        ),
        SizedBox(height: 5),
        Text(
          text,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.w400,
            color: black1111,
          ),
        ),
      ],
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Enquiries":
        return EnquiriesTabView();
      case "Sales":
        return SalesTabView();
      case "Follow-Up":
        return FollowUpTabView();
      default:
        return EnquiriesTabView();
    }
  }

  Widget EnquiriesTabView() {
    return Consumer2<SalesExecutiveProvider, SalesManagerMainProvider>(
      builder: (context, exe, saleExe, child) {
        DateTime selectedDate = saleExe.selectedDateAsDateTime;


        final filteredEnquiries = saleExe.filtersalesExecutiveEnquiryList.where((enquiry) {
          return enquiry.enquiryDate != null &&
              DateFormat('dd-MM-yyyy').format(enquiry.enquiryDate!) ==
                  DateFormat('dd-MM-yyyy').format(selectedDate);
        }).toList();

        return
          filteredEnquiries.isNotEmpty
            ? ListView.builder(
          shrinkWrap: true,
          itemCount: filteredEnquiries.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final enquiry = filteredEnquiries[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () async {
                  String enquiryId = enquiry.enquiryId ?? '';
                  CustomerDetailsModel? customerDetails =
                  await exe.getCustomerDetailsFromEnquiries(enquiryId);
                  callNext(
                    CustomerDetailScreenForSalesExecutive3TabInfo(
                      customer: customerDetails!,
                    ),
                    context,
                  );
                },
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: 150,
                        padding: const EdgeInsets.all(8),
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
                              padding: const EdgeInsets.only(left: 2),
                              child: Text_Widget(
                                text: enquiry.customerCategory,
                                fontSize: font10,
                                color: blue3F9D,
                              ),
                            )
                          ],
                        ),
                      ),

                      Row(
                        children: [
                          Image.asset(
                            "assets/images/corporate_fare.png",
                            scale: 4,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: enquiry.buildingName,
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: whiteF9F9,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                              child: Text_Widget(
                                text:
                                "Enquiry : ${DateFormat('d.M.y').format(enquiry.enquiryDate)}",
                                fontSize: 10,
                                fontweight: wt400,
                              ),
                            ),
                          ),
                          sizedBoxWT15,
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: whiteF9F9,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                              child: Text_Widget(
                                text:
                                "Follow-Up : ${DateFormat('d.M.y').format(enquiry.followUpDate)}",
                                fontSize: 10,
                                fontweight: wt400,
                              ),
                            ),
                          )
                        ],
                      ),
                      CustomerCardWidgetSalesManagerSalesExecutiveEnquiry(
                        items: enquiry,
                        showCustomerId: true,
                        showContactButtons: true,
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        )
            : Center(
          child: Text(
            "No Enquiry on selected date",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.w500, color: Colors.grey),
          ),
        );
      },
    );
  }

  Widget SalesTabView() {
    return Consumer2<SalesExecutiveProvider, SalesManagerMainProvider>(
      builder: (context, exe, saleExe, child) {
        DateTime selectedDate = saleExe.selectedDateAsDateTime; // Convert String to DateTime

        // Filter enquiries based on selectedDate
        final filteredList = saleExe.filtersalesExecutiveEnquiryList.where((enquiry) {
          return enquiry.enquiryDate != null &&
              DateFormat('dd-MM-yyyy').format(enquiry.enquiryDate!) ==
                  DateFormat('dd-MM-yyyy').format(selectedDate);
        }).toList();

        return filteredList.isNotEmpty
            ? ListView.builder(
          shrinkWrap: true,
          itemCount: filteredList.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final enquiry = filteredList[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () async {
                  String enquiryId = enquiry.enquiryId ?? '';
                  CustomerDetailsModel? customerDetails =
                  await exe.getCustomerDetailsFromEnquiries(enquiryId);
                  callNext(
                      CustomerDetailScreenForSalesExecutive3TabInfo(
                        customer: customerDetails!,
                      ),
                      context);
                },
                child: Container(
                  padding:
                  EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/corporate_fare.png",
                            scale: 4,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: enquiry.buildingName,
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                        ],
                      ),
                      CustomerCardWidgetSalesManagerSalesExecutiveEnquiry(
                        items: enquiry,
                        showCustomerId: true,
                        showContactButtons: true,
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        )
            : Text("No Sales for Selected Date");
      },
    );
  }

  Widget FollowUpTabView() {
    return Consumer2<SalesExecutiveProvider, SalesManagerMainProvider>(
      builder: (context, exe, saleExe, child) {
        DateTime selectedDate = saleExe
            .selectedDateAsDateTime; // Convert String to DateTime

        // Filter enquiries based on selectedDate
        final filteredList = saleExe.filtersalesExecutiveEnquiryList.where((enquiry) {
          return enquiry.enquiryDate != null &&
              DateFormat('dd-MM-yyyy').format(enquiry.enquiryDate!) ==
                  DateFormat('dd-MM-yyyy').format(selectedDate);
        }).toList();

        return filteredList.isNotEmpty
            ? ListView.builder(
          shrinkWrap: true,
          itemCount: saleExe.filtersalesExecutiveEnquiryList.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final enquiry = saleExe.filtersalesExecutiveEnquiryList[index];


            return Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: InkWell(
                onTap: () async {
                  String enquiryId = enquiry.enquiryId ?? '';
                  CustomerDetailsModel? customerDetails = await exe
                      .getCustomerDetailsFromEnquiries(enquiryId);
                  callNext(CustomerDetailScreenForSalesExecutive3TabInfo(
                    customer: customerDetails!,
                  ), context);
                },
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 10, vertical: 10),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Image.asset(
                            "assets/images/corporate_fare.png",
                            scale: 4,
                          ),
                          sizedBoxWT5,
                          Text_Widget(
                            text: enquiry.buildingName,
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                        ],
                      ),
                      sizedBoxHT8,
                      Row(
                        children: [
                          Container(
                            padding:
                            EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: whiteF9F9,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                                child: Text_Widget(
                                  text: "Enquiry : ${DateFormat('d.M.y').format(
                                      enquiry.enquiryDate)}",
                                  fontSize: 10,
                                  fontweight: wt400,
                                )),
                          ),
                          sizedBoxWT15,
                          Container(
                            padding:
                            EdgeInsets.symmetric(horizontal: 6, vertical: 4),
                            decoration: BoxDecoration(
                              color: whiteF9F9,
                              borderRadius: BorderRadius.circular(18),
                            ),
                            child: Center(
                                child: Text_Widget(
                                  text: "Follow-Up : ${DateFormat('d.M.y')
                                      .format(enquiry.followUpDate)}",
                                  fontSize: 10,
                                  fontweight: wt400,
                                )),
                          )
                        ],
                      ),
                      CustomerCardWidgetSalesManagerSalesExecutiveEnquiry(
                        items: enquiry,
                        showCustomerId: true,
                        showContactButtons: true,
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ) : Text("No Follow up");
      }
    );

  }



}
class CalenderBox_Widget extends StatelessWidget {
  final Color? iconColor;
  final String staffId;
  final String currentTab;
  final String staffregion;

  const CalenderBox_Widget({
    super.key,
    this.iconColor,
    required this.staffId,
    required this.currentTab,
    required this.staffregion,
  });

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    final salesManagerProvider = Provider.of<SalesManagerMainProvider>(context);

    // Use selected date from provider
    TextEditingController datePickerController = TextEditingController(
      text: salesManagerProvider.selectedDate, // Show selected date
    );

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime(2100),
        firstDate: DateTime(2015),
        initialDate: DateFormat('dd-MM-yyyy').parse(salesManagerProvider.selectedDate),
      );

      if (pickedDate != null) {
        String formattedDate = DateFormat('dd-MM-yyyy').format(pickedDate);
        datePickerController.text = formattedDate;

        // Update the provider with selected date
        salesManagerProvider.updateSelectedDate(formattedDate);

        // Get data for the current tab based on the selected date
        String status = "SAVED"; // Default
        if (currentTab == "Sales") {
          status = "SALE";
        } else if (currentTab == "Follow-Up") {
          status = "FOLLOW_UP";
        }

        // Load data for selected tab with date filter
        salesManagerProvider.getSalesExecutiveEnquiry(
            staffId,
            status,staffregion,
            filterByDate: true
        );
      }
    }

    return Container(
      height: 47,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: Colors.white,
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: datePickerController,
              textAlign: TextAlign.center,
              readOnly: true,
              decoration: InputDecoration(
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 5),
              ),
              style: TextStyle(fontSize: 13),
            ),
          ),
          SizedBox(
            width: width / 8.67,
            child: IconButton(
              icon: Icon(Icons.calendar_month_outlined, color: Colors.black),
              onPressed: () {
                onTapFunction(context);
              },
            ),
          ),
        ],
      ),
    );
  }
}