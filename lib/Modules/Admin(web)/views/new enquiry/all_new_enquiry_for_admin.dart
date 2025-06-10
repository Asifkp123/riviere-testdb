import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import 'package:riviere/Modules/Admin(web)/controllers/dashboardScreenControllerForAdmin.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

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
      Consumer<AdminProvider>(
        builder: (context,value,child) {
          print('Enquiries count: ${value.allEnquiriesList.length}');
          if (value.allEnquiriesList.isEmpty) {
            return const Text("No enquiries found.");
          }


          return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: value.allEnquiriesList.length,
              itemBuilder: (context, index) {
                var items = value.allEnquiriesList[index];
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
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    Image.asset('assets/icons/personWithCircle.png',
                                        width: width / 67.36),
                                    sizedBoxWT10,
                                    Text(items.customerName,
                                        style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                                color: black0000))),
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
                                        Image.asset(
                                            'assets/icons/mage_building-b.png',
                                            width: width / 67.36),
                                        sizedBoxWT3,
                                        Text('101',
                                            style: GoogleFonts.poppins(
                                                textStyle: TextStyle(
                                                    fontSize: 16,
                                                    color: black1111))),
                                        sizedBoxWT10
                                      ],
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: _buildDetailsRow(width),
                                ),
                                sizedBoxHT10,
                                Row(
                                  children: [
                                    Text('Enquiry By',
                                        style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                                fontSize: 16,
                                                color: grey5454,
                                                fontWeight: FontWeight.w400))),
                                    sizedBoxWT3,
                                    Text('Muhammed Irfan',
                                        style: GoogleFonts.poppins(
                                            textStyle: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500))),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text('20/06/2024 10:56 AM',
                                  style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                          fontSize: 16, color: black1111))),
                              sizedBoxHT5,
                              Row(
                                children: [
                                  Image.asset(
                                    'assets/mapButton.png',
                                    scale: 3,
                                  ),
                                  sizedBoxWT8,
                                  Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 3,
                                  ),
                                  sizedBoxWT8,
                                  Image.asset(
                                    'assets/callButton.png',
                                    scale: 3,
                                  ),
                                ],
                              ),
                              sizedBoxHT20,
                              Text_Widget(
                                text: 'Sales Executive',
                                fontSize: 14,
                                fontweight: wt400,
                                color: black1111,
                              ),
                              sizedBoxHT5,
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                );
              });
        }
      )
    ],
  );
}

List<Widget> _buildHeaderItems(double width) {
  final List<Map<String, String>> items = [
    {'icon': 'assets/icons/personWithCircle.png', 'text': 'Customer'},
    {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
    {'icon': 'assets/icons/call.png', 'text': 'Phone'},
    {'icon': 'assets/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
    {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
    {'icon': 'assets/images/bed.png', 'text': 'Room'},
    {'icon': 'assets/images/location.png', 'text': 'Region'},
    {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
    {'icon': 'assets/icons/mage_building-b.png', 'text': 'Building No'},
    {'icon': 'assets/icons/customer id.png', 'text': 'Customer ID'},
    {'icon': 'assets/icons/price.png', 'text': 'Price'},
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
    {'icon': 'assets/icons/call.png', 'text': '055 748 3347', 'isBlue': false},
    {
      'icon': 'assets/icons/emptyGallonBottleNew.png',
      'text': '2',
      'isBlue': false
    },
    {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
    {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
    {'icon': 'assets/images/location.png', 'text': 'Ajman', 'isBlue': true},
    {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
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
