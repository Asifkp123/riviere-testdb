import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders_screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutiveReportScreen/salesExecutiveReports_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/stock_transfer.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/vehicle_status.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/widgets/customtabbar_for_salesenquiries.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';
import 'package:url_launcher/url_launcher.dart';
import '../../../Driver/Provider/Driver_provider.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/calendarBox_Widget.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/controller/salesExecutiveProvider.dart';
import '../../../Salesman/controllers/saleReportScreenController.dart';
import '../../../Salesman/views/salesReportScreen.dart/salesReportScreen.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../Customers/widgets/searchWidgetWithAutoComplete.dart';
import '../Routes/homeScreen/edit_salesExecutive_for_route.dart';
import 'Customers/Customers_salesexecutive.dart';
import 'customerDetailScreenForSalesExective.dart';

class SalesExecutiveForVacation extends StatefulWidget {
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
  final String vacationstart;
  final String vacationend;
   SalesExecutiveForVacation({super.key,required this.staffName,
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
     required this.vacationstart,
     required this.vacationend,});

  @override
  State<SalesExecutiveForVacation> createState() =>
      _SalesExecutiveForVacationState();
}

class _SalesExecutiveForVacationState extends State<SalesExecutiveForVacation> {
  String selectedCategory = "Enquiries";
  DateTime selectedDate = DateTime.now(); // Define this in your State class
  DateTime currentMonth =  DateTime.now();
  final ScrollController scrollController = ScrollController();

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    final admin = Provider.of<SalesManagerMainProvider>(context, listen: false);
    List<String> routeNumbers = ["123", "234", "234"];
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return  Consumer<SalesExecutiveProvider>(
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
                  body: SafeArea(
                    child: Padding(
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
                                    children: [
                                      Container(
                                        height: height / 10,
                                        width: width / 5,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(17),
                                          image: widget.staffImage != null && widget.staffImage.isNotEmpty
                                              ? DecorationImage(
                                            image: NetworkImage(widget.staffImage),
                                            fit: BoxFit.cover,
                                            onError: (exception, stackTrace) {},
                                          )
                                              : null,
                                        ),
                                        child: (widget.staffImage == null || widget.staffImage.isEmpty)
                                            ? Icon(Icons.account_circle, size: width / 6, color: Colors.grey)
                                            : null,
                                      ),
                                      sizedBoxWT5,
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment: CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text_Widget(
                                                  text: widget.staffName,
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w500,
                                                  color: black1111,
                                                ),
                                                // InkWell(
                                                //     onTap: () {
                                                //       callNext(EditSalesExecutiveForRoute(),
                                                //           context);
                                                //     },
                                                //     child: Image.asset(
                                                //       "assets/images/edits.png",
                                                //       scale: 4,
                                                //     )),
                                              ],
                                            ),
                                            Row(
                                              // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(
                                                  child: Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment.start,
                                                    children: [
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
                                                              text: widget.staffEMPID,
                                                              style: GoogleFonts.poppins(
                                                                fontSize: 12,
                                                                color: blue008E,
                                                                fontWeight: FontWeight.w600,
                                                              ),
                                                            ),
                                                          ],
                                                        ),
                                                      ),
                                                      sizedBoxWT3,
                                                       Text_Widget(
                                                        text: widget.staffPhoneNumber,
                                                        fontSize: 10,
                                                        fontweight: FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                      sizedBoxWT3,
                                                       Text_Widget(
                                                        text: "EID ${ widget.staffEID}",
                                                        fontSize: 10,
                                                        fontweight: FontWeight.w400,
                                                        color: grey5454,
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                sizedBoxHT20,
                                                Expanded(
                                                  child: Consumer<
                                                          SalesManagerHomeScreenProvider>(
                                                      builder: (context1, value1, child) {
                                                    return Row(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.spaceEvenly,
                                                      children: [
                                                        InkWell(
                                                          onTap: () {
                                                            print('map Button clicked');
                                                            final double latitude = double.tryParse(widget.staffLatitude.toString()) ?? 0.0;
                                                            final double longitude = double.tryParse(widget.staffLongitude.toString()) ?? 0.0;
                    
                                                            launchMaps(latitude, longitude);
                                                          },
                                                          child: Image.asset(
                                                            'assets/mapButton.png',
                                                            scale: 3,
                                                          ),
                                                        ),
                                                        sizedBoxWT5,
                                                        InkWell(
                                                          onTap: () {
                                                            whatsappLaunch(number:widget.staffPhoneNumber, message: '');
                                                          },
                                                          child: Image.asset(
                                                            'assets/whatsAppButton.png',
                                                            scale: 3,
                                                          ),
                                                        ),
                                                        sizedBoxWT5,
                                                        InkWell(
                                                          onTap: () {
                                                            launchUrl(Uri.parse("tel://${widget.staffPhoneNumber}"));
                                                          },
                                                          child: Image.asset(
                                                            'assets/callButton.png',
                                                            scale: 2.8,
                                                          ),
                                                        ),
                                                      ],
                                                    );
                                                  }),
                                                ),
                                              ],
                                            ),
                                            Row(
                                              children: [
                                                RichText(
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: "Start : ",
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 10,
                                                          color: grey5454,
                                                          fontWeight: FontWeight.w400,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: widget.vacationstart,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 11,
                                                          color: black0000,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                sizedBoxWT5,
                                                RichText(
                                                  text: TextSpan(
                                                    children: [
                                                      TextSpan(
                                                        text: "End : ",
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 10,
                                                          color: grey5454,
                                                          fontWeight: FontWeight.w400,
                                                        ),
                                                      ),
                                                      TextSpan(
                                                        text: widget.vacationend,
                                                        style: GoogleFonts.poppins(
                                                          fontSize: 11,
                                                          color: black0000,
                                                          fontWeight: FontWeight.w500,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                            sizedBoxHT5,
                                            Container(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 5, vertical: 2),
                                              decoration: BoxDecoration(
                                                  color: Colors.orange[100],
                                                  borderRadius: BorderRadius.circular(12)),
                                              child: Text_Widget(
                                                text: "On Vacation",
                                                fontSize: 12,
                                                fontweight: FontWeight.w600,
                                                color: Colors.orange[700],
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
                            sizedBoxHT10,
                            // value1.selectedCategory != "Sales"
                            //     ?
                            Consumer< SalesManagerMainProvider>(
                                builder: (context,  managerPro, _) {
                                  return Container(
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
                                      child:  buildHorizontalCalendar(
                                        context: context,
                                        staffRegion: widget.staffRegion,
                                        selectedDate: selectedDate,
                                        currentMonth: currentMonth,
                                        scrollController: scrollController,
                                        onMonthChanged: (DateTime newMonth) {
                                          setState(() {
                                            currentMonth = newMonth;
                                            // selectedDate = DateTime(newMonth.year, newMonth.month, 1);
                                          });
                                          // managerPro.filterEnquiriesByDate(selectedDate);
                                        },
                                        onDateSelected: (DateTime date) {
                                          setState(() {
                                            selectedDate = date;
                                          });
                                          managerPro.filterSalesExecutiveByDate(date);
                                          final currentCategory = value1.selectedCategory;
                    
                                          if (currentCategory == "Enquiries") {
                                            managerPro.getSalesExecutiveEnquiry(
                                              widget.staffId,
                                              "SAVED",
                                              widget.staffRegionId,
                                              filterByDate: true,
                                              filterDate: date,
                                            );
                                          }
                                          else if (currentCategory == "Follow-Up") {
                                            managerPro.getSalesExecutiveEnquiry(
                                              widget.staffId,
                                              "FOLLOW_UP",
                                              widget.staffRegionId,
                                              filterByDate: true,
                                              filterDate: date,
                                            );
                                          }
                                          else{
                                            managerPro.getSalesExecutiveEnquiry(
                                              widget.staffId,
                                              "SALE",
                                              widget.staffRegionId,
                                              filterByDate: true,
                                              filterDate: date,
                                            );
                    
                                          }
                                        }
                                      )
                                  );
                                }
                            ),
                                // : SizedBox.shrink(),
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
                                            builder: (_) => Customers_salesexecutive(addedByName: widget.staffName,region: widget.staffRegion,staffId: widget.staffId,))),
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
                                            salesReportPro.fetchDashboardReportForSalesman(widget.staffId,firstDate,endDate);
                                            salesReportPro.selectCategory('Dashboard');
                                            callNext(SalesReportScreen(userId: widget.staffId, route: widget.staffRoutes, fromWhere: 'SALES_MANAGER',), context);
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
                                                      addedByName: '',addedById: widget.staffId,
                                                      addedByPhone: '',userRoute: '',regionId: widget.staffRegionId,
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
                                          addedByName: '',addedById: widget.staffId,
                                          addedByPhone: '',userRoute: '',regionId: widget.staffRegionId,isExecutive: true,
                                        )
                                        )),
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT12,
                            // CustomtabbarForSalesenquiries(
                            //   onCategorySelected: onCategorySelected,
                            //   EnquiriesCount: 2,
                            //   Follow_UpCount: 4,
                            //   SalesCount: 5,
                            // ),
                            Consumer< SalesManagerMainProvider>(
                                builder: (context45,  sale, _) {
                                return CustomTabbarForSalesExecutiveEnquiries(
                                  onCategorySelected: (category) {
                                    value1.onCategorySelected(category);
                                  },
                    
                                  EnquiriesCount:sale.enquiriesCount,
                                  followUpCount: sale.enquiriesCount,
                                  SalesCount: sale.enquiriesCount,
                                  staffId: widget.staffId,staffRegion: widget.staffRegionId,
                                );
                              }
                            ),
                            sizedBoxHT10,
                            Consumer<SalesManagerMainProvider>(
                              builder: (context2, value2, child) {
                                return Row(
                                  children: [
                                    Expanded(
                                      flex: value2.isDateVisible ? 2 : 7,
                                      child: SalesExecutiveDetailsPageSearch(
                                        staffDetailPageListSalesExecutive: value2.salesExecutiveEnquiryList,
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
                                    // sizedBoxWT5,
                                    // Expanded(
                                    //   child: CalenderBox_Widget(
                                    //     staffId: widget.staffId,
                                    //     currentTab: currentTab,
                                    //     staffregion: widget.staffRegion,
                                    //   ),
                                    // )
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
                                                route: widget.staffRegion,
                                                userId: widget.staffId,
                                                userName: widget.staffName,
                                                userDesignation: '',
                                                userPhone: widget.staffPhoneNumber,from: '',whereFrom: 'info',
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
                                          future: admin.getPhoneOrdersCount(widget.staffId),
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
                            getContentForSelectedCategory(value1.selectedCategory,context),
                          ],
                        ),
                      ),
                    ),
                  ),
                );
              }
            );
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

  Widget getContentForSelectedCategory(String category, BuildContext context) {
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
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 8,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () {
              callNext(CustomerDetailScreenForSalesExecutive(), context);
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
                        text: "Demo Building Name",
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
                          text: "Enquiry : 05-11-2019",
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
                          text: "Follow-Up : 05-11-2019",
                          fontSize: 10,
                          fontweight: wt400,
                        )),
                      )
                    ],
                  ),
                  CustomerCardWidget()
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget SalesTabView() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 8,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () {
              callNext(CustomerDetailScreenForSalesExecutive(), context);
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
                        text: "Demo Building Name",
                        fontSize: 14,
                        fontweight: FontWeight.w500,
                        color: black1111,
                      ),
                    ],
                  ),
                  CustomerCardWidget()
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget FollowUpTabView() {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 8,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () {
              callNext(CustomerDetailScreenForSalesExecutive(), context);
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
                      const Text_Widget(
                        text: "Demo Building Name",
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
                          text: "Enquiry : 05-11-2019",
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
                          text: "Follow-Up : 05-11-2019",
                          fontSize: 10,
                          fontweight: wt400,
                        )),
                      )
                    ],
                  ),
                  CustomerCardWidget()
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
class CustomerCardWidget extends StatelessWidget {

  CustomerCardWidget({
    super.key,
    this.items,
    this.showContactButtons,
    this.showCustomerId = true,
  });
  final EnquiryModel? items;
  final bool? showContactButtons;
  final bool showCustomerId;

  @override
  Widget build(BuildContext context) {
    final enquiry = items ?? EnquiryModel.dummy();
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<DriverProvider>(builder: (context48, value, child) {
      return Padding(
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
                            text:enquiry.roomNumber.isNotEmpty?
                            'Room':'Floor',
                            fontSize: font14,
                            color: whiteFFFF,
                            fontweight: wt500,
                          ),
                          Text_Widget(
                            text: enquiry.roomNumber.isNotEmpty?enquiry.roomNumber.toString():enquiry.floor.toString(),
                            fontSize: 20,
                            fontweight: wt700,
                            color: whiteFFFF,
                          ),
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
                            text:enquiry.enquiryStatus=="SAVED"?enquiry.requiredBottles.toString():enquiry.dsrBottles.toString(),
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
                    padding:
                    const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text_Widget(
                            text: enquiry.customerName,
                            color: black0000,
                            fontweight: wt500,
                            fontSize: font13),
                        sizedBoxHT5,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text_Widget(
                                  text: enquiry.customerPhone,
                                  fontSize: font13,
                                  color: grey5A5A,
                                ),
                                enquiry.enquiryStatus=="SALE"
                                    ? Text_Widget(
                                  // text: 'dummy',
                                  text: enquiry.customerId,
                                  fontSize: font13,
                                  color: grey5A5A,
                                )
                                    : const SizedBox(),
                              ],
                            ),
                            Column(
                              children: [
                                showContactButtons == true
                                    ? SizedBox()
                                    : SizedBox(),
                              ],
                            ),
                            Text_Widget(
                              text:"${enquiry.customerPrice.toStringAsFixed(2)} AED" ,
                              fontSize: 13.5,
                              fontweight: wt600,
                              color: blue3F9D,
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
                                text: enquiry.buildingNumber,
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ),

                        enquiry.floor.isNotEmpty?
                        Container(
                          margin: const EdgeInsets.only(left: 10),
                          padding: const EdgeInsets.symmetric(
                              vertical: 5, horizontal: 8),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: const Color.fromARGB(125, 244, 244, 245),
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
                                text: enquiry.floor.toString(),
                                fontSize: font14,
                                fontweight: wt500,
                              ),
                            ],
                          ),
                        ):const SizedBox.shrink(),
                        const SizedBox(width: 10,),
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
                                text: enquiry.route,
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
      );
    });
  }
}
class CalenderBox_WidgetVacation extends StatelessWidget {
  final Color? iconColor;
  const CalenderBox_WidgetVacation({super.key, this.iconColor});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    bool _isDateVisible =
        Provider.of<SalesExecutiveScreenProvider>(context).isDateVisible;

    TextEditingController datePickerController = TextEditingController(
      text:
          _isDateVisible ? DateFormat('dd-MM-yyyy').format(DateTime.now()) : "",
    );

    void onTapFunction(BuildContext context) async {
      DateTime? pickedDate = await showDatePicker(
        context: context,
        lastDate: DateTime(2100),
        firstDate: DateTime(2015),
        initialDate: DateTime.now(),
      );

      if (pickedDate != null && _isDateVisible) {
        datePickerController.text = DateFormat('dd-MM-yyyy').format(pickedDate);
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

class SearchBar_WidgetVacation extends StatelessWidget {
  final double? length;
  final double? boxHeight;
  final Color? iconColor;
  final String? label;
  final String? hintText;
  final Color? textColor;
  final TextEditingController? controller;
  final void Function(String)? onChanged;
  final Widget? suffixIcon;
  final String? selectedContainer; // New parameter
  final Widget? containerWidget;
  final Color? borderColor;
  final double? borderRadius;
  final double? iconSize;
  final double? fontSize;

  const SearchBar_WidgetVacation(
      {super.key,
      this.length,
      this.boxHeight,
      this.iconColor,
      this.label,
      this.textColor,
      this.hintText,
      this.suffixIcon,
      this.controller,
      this.onChanged,
      this.selectedContainer,
      this.containerWidget,
      this.borderRadius,
      this.borderColor,
      this.iconSize,
      this.fontSize});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesExecutiveScreenProvider>(
        builder: (context1, value1, child) {
      return SizedBox(
          height: boxHeight ?? 50,
          child: Focus(
            onFocusChange: (hasFocus) {
              Provider.of<SalesExecutiveScreenProvider>(context, listen: false)
                  .toggleDateVisibility(!hasFocus);
            },
            child: TextField(
              controller: controller,
              onChanged: onChanged,
              decoration: InputDecoration(
                contentPadding: const EdgeInsets.only(bottom: 11),
                filled: true,
                fillColor: whiteFFFF,
                hintText: label,
                hintStyle: GoogleFonts.poppins(
                  textStyle: TextStyle(
                    fontSize: fontSize ?? font14,
                    fontWeight: wt400,
                    color: textColor ?? grey5454,
                  ),
                ),
                prefixIcon: containerWidget ??
                    Icon(
                      Icons.search,
                      color: iconColor ?? black0000,
                      size: iconSize,
                    ),
                suffixIcon: suffixIcon,
                border: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(
                    (borderRadius ?? 12),
                  ),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1.0,
                  ),
                  borderRadius: BorderRadius.circular(
                    (borderRadius ?? 12),
                  ),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(borderRadius ?? 12),
                  borderSide: BorderSide(
                    color: borderColor ?? greyDEDEDE,
                    width: 1,
                  ),
                ),
              ),
            ),
          ));
    });
  }
}
