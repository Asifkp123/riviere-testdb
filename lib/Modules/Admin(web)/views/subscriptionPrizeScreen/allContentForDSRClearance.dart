import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Modules/Admin(web)/controllers/admin_controllers.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/views/homeScreen/widgets/rescheduleDeliveryButton.dart';
import '../../../Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';


Widget allPendingContentForDSRRequest(BuildContext context) {
  var width = MediaQuery.of(context).size.width;


  return Column(
    children: [
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: whiteEBEB),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _buildHeaderItems(width),
        ),
      ),
      sizedBoxHT10,
      Consumer<AdminProvider>(
          builder: (context, adpro, child) {

          return ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            itemCount: adpro.dsrClearanceRequestsListAdmin.length,
            itemBuilder: (context, index) {
              final order = adpro.dsrClearanceRequestsListAdmin[index];



              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Container(
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: whiteEBEB),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Image.asset(
                                  'assets/icons/personWithCircle.png',
                                  width: width / 67.36,
                                ),
                                sizedBoxWT10,
                                Text(
                                  order.customerName,
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),

                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    _buildInfoRow(
                                      '',
                                      '',
                                     order.buildingName,
                                      'assets/icons/buildingblackicon.png',
                                      width,
                                    ),
                                  ],
                                ),
                                Row(
                                  children: [
                                    _buildInfoRow(
                                      '',
                                      '',
                                     order.buildingNumber,
                                      'assets/icons/mage_building-b.png',
                                      width,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                            sizedBoxHT10,
                            Row(
                              children: [
                                _buildInfoRow(
                                  '',
                                  '',
                                 order.customerPhone,
                                  'assets/icons/call.png',
                                  width,
                                ),


                        sizedBoxWT10,
                              _buildInfoRow(
                                '',
                                '',
                               order.dsrBottle.toString(),
                                'assets/icons/emptyGallonBottleNew.png',
                                width,
                              ),
                              sizedBoxWT10,
                              _buildInfoRow(
                                '',
                                '',
                              order.floor,
                                'assets/icons/floor.png',
                                width,
                              ),
                              sizedBoxWT10,
                              _buildInfoRow(
                                '',
                                '',
                               order.roomNumber,
                                'assets/images/bed.png',
                                width,
                              ),
                              sizedBoxWT10,
                              _buildInfoRow('Region', 'Region', order.region,
                                  'assets/images/location.png', width,
                                  isBlue: true),
                              sizedBoxWT10,
                              _buildInfoRow(
                                '',
                                '',
                                order.routeNumber,
                                'assets/icons/routeIcon.png',
                                width,
                              ),
                            ]),

                            Row(
                              children: [
                                Text('Enquiry By',
                                    style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            fontSize: width / 80,
                                            fontWeight: wt400,
                                            color: grey5454))),
                                sizedBoxWT3,
                                Text(order.addedBy,
                                    style: GoogleFonts.poppins(
                                        textStyle: TextStyle(
                                            fontSize: width / 80,
                                            fontWeight: wt500,
                                            color: black1111))),
                              ],
                            ),
                            Text(
                              "Manager Remark: ${order.managerRemark}",
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  fontSize: width / 80,
                                  fontWeight: wt500,
                                  color: black1111,
                                ),
                              ),
                            ),

                            Text(
                              "Executive Remark: ${order.executiveRemark}",
                              style: GoogleFonts.poppins(
                                textStyle: TextStyle(
                                  fontSize: width / 80,
                                  fontWeight: wt500,
                                  color: black1111,
                                ),
                              ),
                            ),


                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          sizedBoxHT10,
                          Text(order.addedDate.toUtc().toString(),
                              style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                      fontSize: width / 91.42, color: black1111))),

                          sizedBoxHT10,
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
                          sizedBoxHT10,
                        InkWell(
                          onTap: () {
                            showDialog(
                              context: context,
                              builder: (context) {
                                return AlertDialog(
                                  title: const Text("Confirm Clearance"),
                                  content: const Text("Are you sure you want to clear this DSR?"),
                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context); // close dialog
                                      },
                                      child: const Text("Cancel"),
                                    ),
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);

                                        adpro.sendDsrClearanceRequestFromAdmin(
                                          context,
                                          order.docId,
                                          order.customerId,
                                        );
                                      },
                                      child: const Text(
                                        "Yes, Clear",
                                        style: TextStyle(color: Colors.red),
                                      ),
                                    ),
                                  ],
                                );
                              },
                            );
                          },
                          child: Container(
                            alignment: Alignment.center,
                            width: width / 9.14,
                            padding: EdgeInsets.symmetric(
                              horizontal: width / 106.6,
                              vertical: width / 128,
                            ),
                            decoration: BoxDecoration(
                              color: blue3F9D,
                              borderRadius: BorderRadius.circular(30),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0xFF333333),
                                  offset: Offset(0, 4),
                                  blurRadius: 10,
                                  spreadRadius: -2,
                                ),
                              ],
                            ),
                            child: Text_Widget(
                              text: "Clear",
                              fontSize: width / 80,
                              fontweight: wt500,
                              color: whiteFFFF,
                            ),
                          ),
                        )
                        ],
                      )
                    ],
                  ),
                ),
              );
            },
          );
        }
      ),
    ],
  );
}

Widget allClearedForDSRRequest(BuildContext context) {
  var width = MediaQuery.of(context).size.width;
  List<Map<String, dynamic>> orders = [
    {
      'type': 'Residence Customer',
      'name': 'Muhammed Irfan',
      'buildingName': 'Shadiya Building',
      'phone': '055 748 3347',
      'customerId': '987654',
      'price': '6.5 AED',
      'dsr': '2',
      'floor': '5',
      'room': '306',
      'region': 'Ajman',
      'route': '109',
      'buildingNo': '101',
      'orderedBy': 'Muhammed Irfan',
      'timeSlot': '12:00 Am - 01:00 PM',
      'timestamp': '20/05/2024 10:56 Am',
      'agent': 'CC Agent- Wati',
      'gallons': '2',
      'status': 'Delivered'
    },
    {
      'type': 'Corporate Customer',
      'name': 'Muhammed Irfan',
      'buildingName': 'Shadiya Building',
      'phone': '055 748 3347',
      'customerId': '987654',
      'price': '6.5 AED',
      'dsr': '2',
      'floor': '5',
      'room': '306',
      'region': 'Ajman',
      'route': '109',
      'buildingNo': '101',
      'orderedBy': 'Muhammed Irfan',
      'timeSlot': '12:00 Am - 01:00 PM',
      'timestamp': '20/05/2024 10:56 Am',
      'agent': 'CC Agent- Wati',
      'gallons': '2',
      'status': 'Delivered'
    },
    {
      'type': 'Watchman',
      'name': 'Muhammed Irfan',
      'buildingName': 'Shadiya Building',
      'phone': '055 748 3347',
      'customerId': '987654',
      'price': '6.5 AED',
      'dsr': '2',
      'floor': '5',
      'room': '306',
      'region': 'Ajman',
      'route': '109',
      'buildingNo': '101',
      'orderedBy': 'Muhammed Irfan',
      'timeSlot': '12:00 Am - 01:00 PM',
      'timestamp': '20/05/2024 10:56 Am',
      'agent': 'CC Agent- Wati',
      'gallons': '2',
      'status': 'Delivered'
    },
    {
      'type': 'Shop',
      'name': 'Muhammed Irfan',
      'buildingName': 'Shadiya Building',
      'phone': '055 748 3347',
      'customerId': '987654',
      'price': '6.5 AED',
      'dsr': '2',
      'floor': '5',
      'room': '306',
      'region': 'Ajman',
      'route': '109',
      'buildingNo': '101',
      'orderedBy': 'Muhammed Irfan',
      'timeSlot': '12:00 Am - 01:00 PM',
      'timestamp': '20/05/2024 10:56 Am',
      'agent': 'CC Agent- Wati',
      'gallons': '2',
      'status': 'Delivered'
    },
  ];

  return Column(
    children: [
      Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: whiteEBEB),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: _buildHeaderItems(width),
        ),
      ),
      sizedBoxHT10,
      Consumer<AdminProvider>(
          builder: (context, adpro, child) {

            return ListView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: adpro.dsrClearanceRequestsListAdmin.length,
              itemBuilder: (context, index) {
                final order = adpro.dsrClearanceRequestsListAdmin[index];
                Color containerColor;
                String imagePath;
                Color textColor;
                Color imageColor;
                double imageScale = 2;


                return Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: whiteEBEB),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'assets/icons/personWithCircle.png',
                                    width: width / 67.36,
                                  ),
                                  sizedBoxWT10,
                                  Text(
                                    order.customerName,
                                    style: GoogleFonts.poppins(
                                      fontSize: width / 80,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),

                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Row(
                                    children: [
                                      _buildInfoRow(
                                        '',
                                        '',
                                        order.buildingName,
                                        'assets/icons/buildingblackicon.png',
                                        width,
                                      ),
                                    ],
                                  ),
                                  Row(
                                    children: [
                                      _buildInfoRow(
                                        '',
                                        '',
                                        order.buildingNumber,
                                        'assets/icons/mage_building-b.png',
                                        width,
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                              sizedBoxHT10,
                              Row(
                                  children: [
                                    _buildInfoRow(
                                      '',
                                      '',
                                      order.customerPhone,
                                      'assets/icons/call.png',
                                      width,
                                    ),


                                    sizedBoxWT10,
                                    _buildInfoRow(
                                      '',
                                      '',
                                      order.dsrBottle.toString(),
                                      'assets/icons/emptyGallonBottleNew.png',
                                      width,
                                    ),
                                    sizedBoxWT10,
                                    _buildInfoRow(
                                      '',
                                      '',
                                      order.floor,
                                      'assets/icons/floor.png',
                                      width,
                                    ),
                                    sizedBoxWT10,
                                    _buildInfoRow(
                                      '',
                                      '',
                                      order.roomNumber,
                                      'assets/images/bed.png',
                                      width,
                                    ),
                                    sizedBoxWT10,
                                    _buildInfoRow('Region', 'Region', order.region,
                                        'assets/images/location.png', width,
                                        isBlue: true),
                                    sizedBoxWT10,
                                    _buildInfoRow(
                                      '',
                                      '',
                                      order.routeNumber,
                                      'assets/icons/routeIcon.png',
                                      width,
                                    ),
                                  ]),

                              Row(
                                children: [
                                  Text('Enquiry By',
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: width / 80,
                                              fontWeight: wt400,
                                              color: grey5454))),
                                  sizedBoxWT3,
                                  Text(order.addedBy,
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: width / 80,
                                              fontWeight: wt500,
                                              color: black1111))),
                                  Text(
                                    "Manager Remark: ${order.managerRemark}",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt500,
                                        color: black1111,
                                      ),
                                    ),
                                  ),

                                  Text(
                                    "Executive Remark: ${order.executiveRemark}",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt500,
                                        color: black1111,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            sizedBoxHT10,
                            Text(order.addedDate.toUtc().toString(),
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 91.42, color: black1111))),

                            sizedBoxHT10,
                            Row(
                              children: [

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
                            sizedBoxHT10,

                          ],
                        )
                      ],
                    ),
                  ),
                );
              },
            );
          }
      ),
    ],
  );
}
Widget _buildInfoRow(String label, String value, String labelValue,
    String iconPath, double width,
    {bool isBlue = false}) {
  return Row(
    children: [
      Image.asset(
        iconPath,
        width: width / 67.36,
        color: isBlue ? blue8ED0 : null,
      ),
      sizedBoxWT5,
      Text(
        value,
        style: GoogleFonts.poppins(
          fontSize: width / 80,
          fontWeight: wt400,
          color: isBlue ? blue8ED0 : black1111,
        ),
      ),
      sizedBoxWT10,
      Text(
        labelValue,
        style: GoogleFonts.poppins(
          fontSize: width / 80,
          fontWeight: wt600,
          color: isBlue ? blue8ED0 : black1111,
        ),
      ),
    ],
  );
}
List<Row> _buildHeaderItems(double width) {
  final headerItems = [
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

  return headerItems
      .expand((item) => [
    Row(
      children: [
        Image.asset(item['icon']!, width: width / 67.36),
        sizedBoxWT5,
        Text(item['text']!,
            style: GoogleFonts.poppins(
                textStyle: GoogleFonts.poppins(
                    textStyle: TextStyle(
                        fontSize: width / 110.42,
                        fontWeight: FontWeight.w400)))),
        sizedBoxWT5,
      ],
    ),
  ])
      .toList();
}