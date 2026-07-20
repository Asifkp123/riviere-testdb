import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../Constants/fontWeights.dart';
import '../../controllers/admin_controllers.dart';
import '../../widgets/filter_buttons_for_admin.dart';

// ignore: must_be_immutable
class RefferalScreen extends StatelessWidget {
  RefferalScreen({super.key});

  List<String> generateRoutes() {
    return List.generate(
      55,
      (index) => 'Route-${101 + index}',
    );
  }

  List<String> enquiryBy = [
    'Sales Executive',
    'Call Center',
    'Sales Man',
  ];
  final List<FilterItem> statusItems = [
    FilterItem(name: 'Enquiries', count: 100),
    FilterItem(name: 'Approved Enquiries', count: 40),
    FilterItem(name: 'Converted Leads', count: 20),
  ];

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final selectedCategory = Provider.of<AdminProvider>(context);
    final dateProvider = Provider.of<AdminProvider>(context);

    return Scaffold(
      backgroundColor: whiteFFFF,
      body: Container(
        decoration: BoxDecoration(
          color: whiteFFFF,
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.1),
              offset: const Offset(0, 10),
              blurRadius: 10,
              spreadRadius: -10,
            ),
            BoxShadow(
              color: const Color(0xFF000000).withOpacity(0.2),
              offset: const Offset(0, 20),
              blurRadius: 20,
              spreadRadius: -20,
            ),
          ],
          borderRadius: BorderRadius.circular(10),
        ),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text_Widget(
                    text: 'Refferals',
                    fontSize: 22,
                    fontweight: wt500,
                    color: black1111,
                  ),
                  Container(
                    width: width / 8,
                    height: 44,
                    padding: const EdgeInsets.fromLTRB(15, 10, 18, 10),
                    decoration: BoxDecoration(
                      color: whiteFFFF,
                      border: Border.all(color: grey9B9B),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x1A000000),
                          offset: Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -2,
                        ),
                        BoxShadow(
                          color: Color(0x33000000),
                          offset: Offset(0, 4),
                          blurRadius: 10,
                          spreadRadius: -2,
                        ),
                      ],
                    ),
                    child: const TextField(
                      textAlign: TextAlign.start,
                      textAlignVertical: TextAlignVertical.center,
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(vertical: 10),
                        hintText: "Search here",
                        hintStyle: TextStyle(color: grey5454),
                        border: InputBorder.none,
                        prefixIcon: Icon(Icons.search, color: black1111),
                      ),
                    ),
                  ),
                ],
              ),
              sizedBoxHT10,
              allContent(context),
            ],
          ),
        ),
      ),
    );
  }

  Widget allContent(BuildContext context) {
    final provider = Provider.of<DashboardScreenProviderForAdmin>(context);
    var width = MediaQuery.of(context).size.width;
    List<String> customerNames = [
      'Muhammed Irfan',
      'Omar Khalid',
      'Zainab Ali',
    ];
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: whiteEBEB)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: _buildHeaderItems(width),
          ),
        ),
        sizedBoxHT10,
        ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: customerNames.length,
            itemBuilder: (context, index) {
              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap: () {
                    provider.showEnquiryDetailScreen();
                  },
                  child: Container(
                    padding: const EdgeInsets.all(8),
                    decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        border: Border.all(color: whiteEBEB)),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Image.asset('assets/web/icons/personWithCircle.png',
                                width: width / 67.36),
                            sizedBoxWT10,
                            Text(customerNames[index],
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: black0000))),
                            Spacer(),
                            Container(
                              padding: EdgeInsets.symmetric(horizontal: 10),
                              height: 30,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30),
                                  color: blueF3FF),
                              child: Center(
                                child: Row(
                                  children: [
                                    Image.asset(
                                      'assets/icons/user.png',
                                      scale: 4,
                                    ),
                                    sizedBoxWT5,
                                    Text_Widget(
                                      text: 'Residence Customer',
                                      fontSize: 12,
                                      color: blue3F9D,
                                    )
                                  ],
                                ),
                              ),
                            )
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  'assets/web/icons/refferals.png',
                                  scale: 4,
                                  width: width / 67.36,
                                  color: blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text('Refferals 10',
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.w500,
                                        color: blue8ED0,
                                      ),
                                    )),
                              ],
                            ),
                            Row(
                              children: _buildDetailsRow(width),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                    'assets/icons/buildingblackicon.png',
                                    width: width / 67.36),
                                sizedBoxWT10,
                                Text('Shadiya Building',
                                    style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            fontSize: 16,
                                            fontWeight: wt600,
                                            color: black1111))),
                              ],
                            ),
                            Row(
                              children: [
                                Image.asset('assets/web/icons/mage_building-b.png',
                                    width: width / 67.36),
                                sizedBoxWT3,
                                Text('101',
                                    style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            fontSize: 16, color: black1111))),
                                sizedBoxWT10
                              ],
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              );
            })
      ],
    );
  }

  List<Widget> _buildHeaderItems(double width) {
    final List<Map<String, String>> items = [
      {'icon': 'assets/web/icons/personWithCircle.png', 'text': 'Customer'},
      {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
      {'icon': 'assets/icons/call.png', 'text': 'Phone'},
      {'icon': 'assets/web/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
      {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
      {'icon': 'assets/images/bed.png', 'text': 'Room'},
      {'icon': 'assets/images/location.png', 'text': 'Region'},
      {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
      {'icon': 'assets/web/icons/mage_building-b.png', 'text': 'Building No'},
      {'icon': 'assets/web/icons/customer id.png', 'text': 'Customer ID'},
      {'icon': 'assets/web/icons/price.png', 'text': 'Price'},
    ];

    return items
        .expand((item) => [
              Row(
                children: [
                  Image.asset(item['icon']!, width: width / 67.36),
                  sizedBoxWT5,
                  Text(item['text']!,
                      style: GoogleFonts.poppins(
                          textStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w400)))),
                  sizedBoxWT5,
                ],
              ),
            ])
        .toList();
  }

  List<Widget> _buildDetailsRow(double width) {
    final List<Map<String, dynamic>> details = [
      {
        'icon': 'assets/icons/call.png',
        'text': '055 748 3347',
        'isBlue': false
      },
      {
        'icon': 'assets/web/icons/emptyGallonBottleNew.png',
        'text': '2',
        'isBlue': false
      },
      {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
      {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
      {'icon': 'assets/images/location.png', 'text': 'Ajman', 'isBlue': true},
      {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
      {
        'icon': 'assets/web/icons/customer id.png',
        'text': 'Customer ID',
        'isBlue': false
      },
      {'icon': 'assets/web/icons/price.png', 'text': 'Price', 'isBlue': false},
    ];

    return details
        .expand((detail) => [
              Image.asset(
                detail['icon'],
                width: width / 67.36,
                color: detail['isBlue'] ? blue8ED0 : null,
              ),
              sizedBoxWT5,
              Text(detail['text'],
                  style: GoogleFonts.poppins(
                    textStyle: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w500,
                      color: detail['isBlue'] ? blue8ED0 : black1111,
                    ),
                  )),
              sizedBoxWT5,
            ])
        .toList();
  }
}
