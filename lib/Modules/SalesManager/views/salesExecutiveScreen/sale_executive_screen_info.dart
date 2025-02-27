import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/phone_orders_screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/salesExecutiveReportScreen/salesExecutiveReports_Screen.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/stock_transfer.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/vehicle_status.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/calendarBox_Widget.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/customerCardWidget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Sales Executive/models/EnquiryModel.dart';
import '../../controllers/salesExecutiveScreenController.dart';
import '../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../controllers/salesmanager_Home_Screen_Controller.dart';
import '../Routes/homeScreen/edit_salesExecutive_for_route.dart';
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
   SaleExecutiveScreenInfo({super.key,
   required this.staffName,
   required this.staffEMPID,
   required this.staffPhoneNumber,
   required this.staffEID,
   required this.staffRoutes,
   required this.staffImage,
   required this.staffId,
   required this.status,
   });

  @override
  Widget build(BuildContext context) {

    final admin = Provider.of<SalesManagerMainProvider>(context, listen: false);

    WidgetsBinding.instance.addPostFrameCallback((_) {
      admin.getExecutiveCounts(staffId);
      admin.getSalesExecutiveEnquiry(staffId,"SAVED");
    });

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Consumer<SalesManagerMainProvider>(
      builder: (context1,sale,child) {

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
                                width: width / 4,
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
                              Column(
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
                                          text:staffEMPID,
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
                                  Text_Widget(
                                    text: staffEID,
                                    fontSize: 10,
                                    fontweight: FontWeight.w400,
                                    color: grey5454,
                                  ),
                                ],
                              ),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    InkWell(
                                        onTap: () {
                                          callNext(EditSalesExecutiveForRoute(),
                                              context);
                                        },
                                        child: Image.asset(
                                          "assets/images/edits.png",
                                          scale: 3.56,
                                        )),
                                    sizedBoxHT10,
                                    Consumer<SalesManagerHomeScreenProvider>(
                                        builder: (context1, value1, child) {
                                      return Row(
                                        // crossAxisAlignment: CrossAxisAlignment.end,
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          sizedBoxWT10,
                                          InkWell(
                                            onTap: () {
                                              value1.launchGoogleMaps();
                                            },
                                            child: Image.asset(
                                              'assets/mapButton.png',
                                              scale: 3,
                                            ),
                                          ),
                                          // SizedBox(width: 1,),
                                          InkWell(
                                            onTap: () {
                                              value1.launchWhatsApp();
                                            },
                                            child: Image.asset(
                                              'assets/whatsAppButton.png',
                                              scale: 3,
                                            ),
                                          ),
                                          // SizedBox(width: 1,),
                                          InkWell(
                                            onTap: () {
                                              value1.launchPhoneDialer();
                                            },
                                            child: Image.asset(
                                              'assets/callButton.png',
                                              scale: 2.8,
                                            ),
                                          ),
                                        ],
                                      );
                                    }),
                                  ],
                                ),
                              ),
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
                            child: HorizontalCalendar(),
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
                                    builder: (_) => Customers_salesexecutive())),
                          ),
                          _buildColumn(
                            "Report",
                            "assets/images/lab_profile.png",
                            width / 7.5,
                            context,
                            () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) => SalesExecutiveReportScreen())),
                          ),
                          _buildColumn(
                            "Stock\nTransfer",
                            "assets/images/forward.png",
                            width / 7.5,
                            context,
                            () => Navigator.push(
                                context,
                                MaterialPageRoute(
                                    builder: (_) =>
                                        StockTransferexecutive_SalesManager())),
                          ),
                          _buildColumn(
                            "Vehicle\nStatus",
                            "assets/images/bar_chart_4_bars.png",
                            width / 7.5,
                            context,
                            () => Navigator.push(context,
                                MaterialPageRoute(builder: (_) => VehicleStatus())),
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT12,
                    CustomTabbarForSalesExecutiveEnquiries(
                      onCategorySelected: value1.onCategorySelected,
                      EnquiriesCount:sale.enruiries,
                      Follow_UpCount: 4,
                      SalesCount: sale.salesCount,
                     staffId: staffId,
                    ),
                    sizedBoxHT10,
                    Consumer<SalesExecutiveScreenProvider>(
                        builder: (context2, value2, child) {
                      return Row(
                        // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Expanded(
                            flex: value2.isDateVisible ? 2 : 7,
                            child: SearchBar_Widget(
                              label: "Search",
                            ),
                          ),
                          // Filter_Widget(onPressed: () {}),
                          sizedBoxWT5,
                          Expanded(
                            child: CalenderBox_Widget(),
                          )
                        ],
                      );
                    }),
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
                          Stack(
                            clipBehavior: Clip.none,
                            children: [
                              InkWell(
                                onTap: () {
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => PhoneOrdersScreen(),
                                      ));
                                },
                                child: Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 7, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: blue8ED0,
                                    borderRadius: BorderRadius.circular(22),
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      Image.asset("assets/icons/order.png",
                                          scale: 2),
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
                              Positioned(
                                top: -6,
                                right: 0,
                                child: CircleAvatar(
                                  radius: 9,
                                  backgroundColor: Colors.red,
                                  child: Text(
                                    "3",
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 12,
                                      fontWeight: FontWeight.w400,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    sizedBoxHT12,
                    getContentForSelectedCategory(value1.selectedCategoryy),
                  ],
                ),
              ),
            ),
          );
        });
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
    return Consumer<SalesManagerMainProvider>(
      builder: (context1,saleExe,child) {
        return saleExe.salesExecutiveEnquiryList.isNotEmpty?
          ListView.builder(
          shrinkWrap: true,
          itemCount: saleExe.salesExecutiveEnquiryList.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final enquiry = saleExe.salesExecutiveEnquiryList[index];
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
                                  text: "Enquiry : ${DateFormat('d.M.y').format(enquiry.enquiryDate)}",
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
                                  text:  "Follow-Up : ${DateFormat('d.M.y').format(enquiry.followUpDate)}",
                              fontSize: 10,
                              fontweight: wt400,
                            ),
                            ),
                          )
                        ],
                      ),
                      CustomerCardWidgetSalesManagerSalesExecutiveEnquiry(
                        items:enquiry ,
                        showCustomerId: true,
                        showContactButtons: true,
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        ):Text("No Enquiry");
      }
    );
  }

  Widget SalesTabView() {
    return Consumer<SalesManagerMainProvider>(
      builder: (context2,saleExe,child) {
        return saleExe.salesExecutiveEnquiryList.isNotEmpty?
          ListView.builder(
          shrinkWrap: true,
          itemCount: saleExe.salesExecutiveEnquiryList.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final enquiry = saleExe.salesExecutiveEnquiryList[index];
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
                            text: enquiry.buildingName,
                            fontSize: 14,
                            fontweight: FontWeight.w500,
                            color: black1111,
                          ),
                        ],
                      ),
                      CustomerCardWidgetSalesManagerSalesExecutiveEnquiry(
                        items:enquiry ,
                        showCustomerId: true,
                        showContactButtons: true,
                      )
                    ],
                  ),
                ),
              ),
            );
          },
          ):Text("No Enquiry");

      }
    );
  }

  Widget FollowUpTabView() {
    return Consumer<SalesManagerMainProvider>(
        builder: (context2,saleExe,child) {
        return ListView.builder(
          shrinkWrap: true,
          itemCount: saleExe.salesExecutiveEnquiryList.length,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            final enquiry = saleExe.salesExecutiveEnquiryList[index];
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
                                  text: "Enquiry : ${DateFormat('d.M.y').format(enquiry.enquiryDate)}",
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
                                  text:  "Follow-Up : ${DateFormat('d.M.y').format(enquiry.followUpDate)}",
                              fontSize: 10,
                              fontweight: wt400,
                            )),
                          )
                        ],
                      ),
                      CustomerCardWidgetSalesManagerSalesExecutiveEnquiry(
                        items:enquiry ,
                        showCustomerId: true,
                        showContactButtons: true,
                      )
                    ],
                  ),
                ),
              ),
            );
          },
        );
      }
    );
  }
}

class CalenderBox_Widget extends StatelessWidget {
  final Color? iconColor;
  const CalenderBox_Widget({super.key, this.iconColor});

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

class SearchBar_Widget extends StatelessWidget {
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

  const SearchBar_Widget(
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
