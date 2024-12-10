import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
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
import '../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../Widgets/searchBar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import 'Customers/Customers_salesexecutive.dart';
import 'widgets/customtabbar_for_salesenquiries.dart';

class SaleExecutiveScreenInfo extends StatefulWidget {
  const SaleExecutiveScreenInfo({super.key});

  @override
  State<SaleExecutiveScreenInfo> createState() =>
      _SaleExecutiveScreenInfoState();
}

class _SaleExecutiveScreenInfoState extends State<SaleExecutiveScreenInfo> {
  String selectedCategory = "Enquiries";

  void onCategorySelected(String category) {
    setState(() {
      selectedCategory = category;
    });
  }

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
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
              Padding(
                padding: const EdgeInsets.only(bottom: 12),
                child: Container(
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 15),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 70,
                              width: width / 4.9,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                image: DecorationImage(
                                    image: AssetImage(
                                      "assets/images/personimg.png",
                                    ),
                                    fit: BoxFit.cover),
                              ),
                            ),
                            sizedBoxWT5,
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Text_Widget(
                                      text: "Ahsan Abdullah",
                                      fontSize: 14,
                                      fontweight: FontWeight.w500,
                                      color: black1111,
                                    ),
                                    SizedBox(
                                      width: width / 3.6,
                                    ),
                                    Row(
                                      children: [
                                        Image.asset(
                                          "assets/images/edits.png",
                                          scale: 4,
                                        ),
                                      ],
                                    ),
                                  ],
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
                                        text: "1030",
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
                                  text: "055 7483347",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                  color: grey5454,
                                ),
                                sizedBoxWT3,
                                Text_Widget(
                                  text: "EID 784 9876 12345671",
                                  fontSize: 10,
                                  fontweight: FontWeight.w400,
                                  color: grey5454,
                                ),
                              ],
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 15, vertical: 6),
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(26),
                                  bottomRight: Radius.circular(26),
                                ),
                                color: blueDBF3,
                              ),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                      text: "In charge Route",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: blue2C3F),
                                  sizedBoxWT5,
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(18)),
                                    child: const Center(
                                      child: Text_Widget(
                                        text: "110",
                                        fontSize: 12,
                                        fontweight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT5,
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(18)),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "102",
                                        fontSize: 12,
                                        fontweight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  sizedBoxWT5,
                                  Container(
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 4),
                                    decoration: BoxDecoration(
                                        color: whiteFFFF,
                                        borderRadius:
                                            BorderRadius.circular(18)),
                                    child: Center(
                                      child: Text_Widget(
                                        text: "115",
                                        fontSize: 12,
                                        fontweight: FontWeight.w400,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Row(
                              children: [
                                Image.asset(
                                  'assets/mapButton.png',
                                  scale: 4,
                                ),
                                sizedBoxWT5,
                                Image.asset(
                                  'assets/whatsAppButton.png',
                                  scale: 4,
                                ),
                                sizedBoxWT5,
                                Image.asset(
                                  'assets/callButton.png',
                                  scale: 4,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              sizedBoxHT10,
              selectedCategory == "Enquiries"
                  ? Container(
                      padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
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
                              builder: (_) => StockTransferexecutive())),
                    ),
                    _buildColumn(
                      "Vehicle Status",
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
              CustomtabbarForSalesenquiries(
                onCategorySelected: onCategorySelected,
                EnqiriesCount: 2,
                Follow_UpCount: 4,
                SalesCount: 5,
              ),
              sizedBoxHT10,
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  SearchBar_Widget(
                    label: "Search",
                    length: width / 1.28,
                  ),
                  // Filter_Widget(onPressed: () {}),
                  CalenderBox_Widget(
                    iconColor: Colors.blue,
                  )
                ],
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
              getContentForSelectedCategory(selectedCategory),
            ],
          ),
        ),
      ),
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
    return ListView.builder(
      shrinkWrap: true,
      itemCount: 8,
      physics: const NeverScrollableScrollPhysics(),
      itemBuilder: (context, index) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 12),
          child: InkWell(
            onTap: () {},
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
                  sizedBoxHT8,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                            color: whiteF9F9,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            )),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 8),
                              decoration: BoxDecoration(
                                  color: blue008E,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  Text_Widget(
                                    text: "Room",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: blueDBF3,
                                  ),
                                  Text_Widget(
                                    text: "307",
                                    fontSize: 20,
                                    fontweight: FontWeight.w700,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Row(
                              children: [
                                Image.asset(
                                  "assets/petBottles/bttle.png",
                                  scale: 4,
                                ),
                                Text_Widget(
                                  text: "15",
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                  color: blue2C3F,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT5,
                      Expanded(
                        child: Column(
                          children: [
                            Container(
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
                                      text: 'Customer Name 1',
                                      color: black0000,
                                      fontweight: wt500,
                                      fontSize: font12),
                                  //sizedBoxHT5,
                                  Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: '055 7483347 ',
                                            fontSize: font10,
                                            color: grey5A5A,
                                          ),
                                          Text_Widget(
                                            text: 'J14602',
                                            fontSize: font10,
                                            color: grey5A5A,
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            InkWell(
                                              onTap: () {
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
                                                print('whatapp Button clicked');
                                              },
                                              child: Image.asset(
                                                'assets/whatsAppButton.png',
                                                scale: 2.9,
                                              ),
                                            ),
                                            sizedBoxWT10,
                                            InkWell(
                                              onTap: () {
                                                print('call Button clicked');
                                              },
                                              child: Image.asset(
                                                'assets/callButton.png',
                                                scale: 2.9,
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
                            SizedBox(
                              height: 13,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 6),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(42),
                                        color: whiteFFFF,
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
                                            text: '1025',
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(42),
                                        color: whiteFFFF,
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
                                            text: '5',
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWT8,
                                    Image.asset(
                                      "assets/images/img1111.png",
                                      scale: 3,
                                    )
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: blue2C3F,
                                  size: 15,
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  )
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
            onTap: () {},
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
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                            color: whiteF9F9,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            )),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 8),
                              decoration: BoxDecoration(
                                  color: blue008E,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  Text_Widget(
                                    text: "Room",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: blueDBF3,
                                  ),
                                  Text_Widget(
                                    text: "307",
                                    fontSize: 20,
                                    fontweight: FontWeight.w700,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Row(
                              children: [
                                Image.asset(
                                  "assets/petBottles/bttle.png",
                                  scale: 4,
                                ),
                                Text_Widget(
                                  text: "15",
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                  color: blue2C3F,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT5,
                      Expanded(
                        child: Column(
                          children: [
                            Container(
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
                                      text: 'Customer Name 1',
                                      color: black0000,
                                      fontweight: wt400,
                                      fontSize: font10),
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: '055 7483347 ',
                                            fontSize: font10,
                                            color: grey5A5A,
                                          ),
                                          Text_Widget(
                                            text: 'J14602',
                                            fontSize: font10,
                                            color: grey5A5A,
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            InkWell(
                                              onTap: () {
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
                                                print('whatapp Button clicked');
                                              },
                                              child: Image.asset(
                                                'assets/whatsAppButton.png',
                                                scale: 2.9,
                                              ),
                                            ),
                                            sizedBoxWT10,
                                            InkWell(
                                              onTap: () {
                                                print('call Button clicked');
                                              },
                                              child: Image.asset(
                                                'assets/callButton.png',
                                                scale: 2.9,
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
                            SizedBox(
                              height: 13,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 6),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(42),
                                        color: whiteFFFF,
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
                                            text: '1025',
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(42),
                                        color: whiteFFFF,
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
                                            text: '5',
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWT8,
                                    Image.asset(
                                      "assets/images/img1111.png",
                                      scale: 3,
                                    )
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: blue2C3F,
                                  size: 15,
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  )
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
            onTap: () {},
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
                  sizedBoxHT8,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      Container(
                        padding:
                            EdgeInsets.symmetric(horizontal: 8, vertical: 10),
                        decoration: BoxDecoration(
                            color: whiteF9F9,
                            borderRadius: BorderRadius.only(
                              topRight: Radius.circular(15),
                              bottomRight: Radius.circular(15),
                            )),
                        child: Column(
                          children: [
                            Container(
                              padding: EdgeInsets.symmetric(
                                  horizontal: 8, vertical: 8),
                              decoration: BoxDecoration(
                                  color: blue008E,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Column(
                                children: [
                                  Text_Widget(
                                    text: "Room",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: blueDBF3,
                                  ),
                                  Text_Widget(
                                    text: "307",
                                    fontSize: 20,
                                    fontweight: FontWeight.w700,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                            sizedBoxHT5,
                            Row(
                              children: [
                                Image.asset(
                                  "assets/petBottles/bttle.png",
                                  scale: 4,
                                ),
                                Text_Widget(
                                  text: "15",
                                  fontSize: 16,
                                  fontweight: FontWeight.w600,
                                  color: blue2C3F,
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      sizedBoxWT5,
                      Expanded(
                        child: Column(
                          children: [
                            Container(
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
                                      text: 'Customer Name 1',
                                      color: black0000,
                                      fontweight: wt400,
                                      fontSize: font10),
                                  sizedBoxHT5,
                                  Row(
                                    children: [
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: '055 7483347 ',
                                            fontSize: font10,
                                            color: grey5A5A,
                                          ),
                                          Text_Widget(
                                            text: 'J14602',
                                            fontSize: font10,
                                            color: grey5A5A,
                                          ),
                                        ],
                                      ),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            InkWell(
                                              onTap: () {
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
                                                print('whatapp Button clicked');
                                              },
                                              child: Image.asset(
                                                'assets/whatsAppButton.png',
                                                scale: 2.9,
                                              ),
                                            ),
                                            sizedBoxWT10,
                                            InkWell(
                                              onTap: () {
                                                print('call Button clicked');
                                              },
                                              child: Image.asset(
                                                'assets/callButton.png',
                                                scale: 2.9,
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
                            SizedBox(
                              height: 13,
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 6),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(42),
                                        color: whiteFFFF,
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
                                            text: '1025',
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                    SizedBox(
                                      width: 5,
                                    ),
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 5, horizontal: 8),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(42),
                                        color: whiteFFFF,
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
                                            text: '5',
                                            fontSize: font14,
                                            fontweight: wt500,
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWT8,
                                    Image.asset(
                                      "assets/images/img1111.png",
                                      scale: 3,
                                    )
                                  ],
                                ),
                                Icon(
                                  Icons.arrow_forward_ios_rounded,
                                  color: blue2C3F,
                                  size: 15,
                                )
                              ],
                            )
                          ],
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
