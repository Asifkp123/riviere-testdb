import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_salesExecutive_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/salesExecutiveScreen/customerDetailScreenForSalesExective.dart';
import 'package:riviere/Widgets/customerCardWidget.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/calendarBox_Widget.dart';
import '../../../../../Widgets/calendarWidgets/horizontalCalender_Widget.dart';
import '../../../../../Widgets/searchBar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/Salesman/salesmanController_SalesManager.dart';
import '../../../controllers/salesExecutiveScreenController.dart';
import '../../salesExecutiveScreen/phone_orders_screen.dart';
import '../../salesExecutiveScreen/salesExecutiveReportScreen/salesExecutiveReports_Screen.dart';
import '../../salesExecutiveScreen/widgets/customtabbar_for_salesenquiries.dart';
import 'customers_for_route.dart';

class SaleExecutiveForRoute extends StatelessWidget {
  String personName;
  List<String> routeNumber;
  SaleExecutiveForRoute(
      {super.key, required this.personName, required this.routeNumber});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;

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
          child: Consumer<SalesExecutiveScreenProvider>(
              builder: (context, value, child) {
            String selectedCategory = value.selectedCategory;

            return Column(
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
                                height: height / 10,
                                width: width / 4,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: const DecorationImage(
                                      image: AssetImage(
                                        "assets/images/Rahman.png",
                                      ),
                                      fit: BoxFit.fill),
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      // crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment:
                                          MainAxisAlignment.start,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text_Widget(
                                              text: personName,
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
                                                      fontWeight:
                                                          FontWeight.w400,
                                                    ),
                                                  ),
                                                  TextSpan(
                                                    text: "1030",
                                                    style: GoogleFonts.poppins(
                                                      fontSize: 12,
                                                      color: blue008E,
                                                      fontWeight:
                                                          FontWeight.w600,
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Text_Widget(
                                              text: "055 7483347",
                                              fontSize: 10,
                                              fontweight: FontWeight.w400,
                                              color: grey5454,
                                            ),
                                            Text_Widget(
                                              text: "EID 784 9876 1234567 1",
                                              fontSize: 10,
                                              fontweight: FontWeight.w400,
                                              color: grey5454,
                                            ),
                                          ],
                                        ),
                                        Flexible(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  callNext(
                                                      EditSalesExecutiveForRoute(),
                                                      context);
                                                },
                                                child: Image.asset(
                                                  "assets/images/edits.png",
                                                  scale: 4,
                                                ),
                                              ),
                                              sizedBoxHT10,
                                              Consumer<
                                                      SalesExecutiveScreenProvider>(
                                                  builder:
                                                      (context, lValue, child) {
                                                return Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    sizedBoxWT5,
                                                    InkWell(
                                                      onTap: () {
                                                        lValue
                                                            .launchGoogleMaps();
                                                      },
                                                      child: Image.asset(
                                                        'assets/mapButton.png',
                                                        scale: 3,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        lValue.launchWhatsApp();
                                                      },
                                                      child: Image.asset(
                                                        'assets/whatsAppButton.png',
                                                        scale: 3,
                                                      ),
                                                    ),
                                                    InkWell(
                                                      onTap: () {
                                                        lValue
                                                            .launchPhoneDialer();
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
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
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
                                    const Text_Widget(
                                        text: "In charge Route",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: blue2C3F),
                                    sizedBoxWT5,
                                    ...routeNumber.map(
                                      (route) {
                                        return Container(
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 10, vertical: 4),
                                          decoration: BoxDecoration(
                                              color: whiteFFFF,
                                              borderRadius:
                                                  BorderRadius.circular(18)),
                                          child: Center(
                                            child: Text_Widget(
                                              text: route,
                                              fontSize: 12,
                                              fontweight: FontWeight.w400,
                                              color: Colors.black,
                                            ),
                                          ),
                                        );
                                      },
                                    ).toList(),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                sizedBoxHT10,
                Consumer<SalesExecutiveScreenProvider>(
                  builder: (context, provider, _) {
                    return provider.selectedCategory == "Enquiries"
                        ? Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 8),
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
                            child: const HorizontalCalendar(),
                          )
                        : const SizedBox.shrink();
                  },
                ),

                ///report,customers
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 18),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12),
                    color: whiteFFFF,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: _buildColumn(
                            "Report",
                            "assets/images/lab_profile.png",
                            width,
                            context, () {
                          callNext(const SalesExecutiveReportScreen(), context);
                        }),
                      ),
                      sizedBoxWT5,
                      Expanded(
                        child: _buildColumn("Customers",
                            "assets/images/user-group.png", width, context, () {
                          callNext(const CustomersForRoute(), context);
                        }),
                      ),
                    ],
                  ),
                ),
                sizedBoxHT12,
                CustomtabbarForSalesenquiries(
                  onCategorySelected: (category) {
                    value.onCategorySelected(category);
                  },
                  EnquiriesCount: 2,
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
                    const CalenderBox_Widget(
                      iconColor: blue3F9D,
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
                                    builder: (context) =>
                                         PhoneOrdersScreen(userPhone: '',userDesignation:'' ,userName:'' ,userId:'' ,route: '',
                                       ),
                                  ));
                            },
                            child: Container(
                              padding: const EdgeInsets.symmetric(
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
                                  const Text_Widget(
                                    text: "Phone Orders",
                                    fontSize: 13,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const Positioned(
                            top: -7,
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
                sizedBoxHT15,
                SingleChildScrollView(
                  child: getContentForSelectedCategory(selectedCategory),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _buildColumn(
    String label,
    String imageAssetPath,
    double buttonWidth,
    BuildContext context,
    VoidCallback onTap,
  ) {
    return InkWell(
      onTap: onTap,
      child: Container(
        height: 50,
        width: buttonWidth,
        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: blue008E,
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(imageAssetPath, scale: 3),
              sizedBoxWT5,
              Text(
                label,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                  color: whiteFFFF,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget getContentForSelectedCategory(String category) {
    switch (category) {
      case "Enquiries":
        return enquiriesTabView();
      case "Sales":
        return salesTabView();
      case "Follow-Up":
        return followUpTabView();
      default:
        return enquiriesTabView();
    }
  }

  Widget enquiriesTabView() {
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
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
                  CustomerCardWidget(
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

  Widget salesTabView() {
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                  CustomerCardWidget(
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

  Widget followUpTabView() {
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
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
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
                        padding: const EdgeInsets.symmetric(
                            horizontal: 6, vertical: 4),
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
                  CustomerCardWidget(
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
}
