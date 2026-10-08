import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/rescheduleDeliveryButton.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';

Widget allPendingContentForPhoneOrders(BuildContext context) {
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
      'status': 'Pending'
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
      'status': 'Pending'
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
      'status': 'Pending'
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
      'status': 'Pending'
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
      ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: 2,
        itemBuilder: (context, index) {
          final order = orders[index];
          Color containerColor;
          String imagePath;
          Color textColor;
          Color imageColor;
          double imageScale = 2;

          // switch (order['type']) {
          //   case 'Residence Customer':
          //     containerColor = blueF3FF;
          //     imagePath = 'assets/images/user.png';
          //     textColor = blue3F9D;
          //     imageColor = blue3F9D;
          //     imageScale = 4.6;
          //     break;
          //   case 'Corporate Customer':
          //     containerColor = yellowFEDB;
          //     imagePath = 'assets/icons/corporate.png';
          //     textColor = yellowC500;
          //     imageColor = yellowC500;
          //     break;
          //   case 'Watchman':
          //     containerColor = greenF5E9;
          //     imagePath = 'assets/icons/watchman.png';
          //     textColor = green9E2D;
          //     imageColor = green9E2D;
          //     break;
          //   case 'Shop':
          //     containerColor = orangeF4E5;
          //     imagePath = 'assets/icons/shop.png';
          //     textColor = orange9501;
          //     imageColor = orange9501;
          //     break;
          //   default:
          //     containerColor = Colors.white;
          //     imagePath = 'assets/images/default.png';
          //     textColor = Colors.black;
          //     imageColor = Colors.grey;
          // }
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
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    'assets/images/user.png',
                                    scale: imageScale,
                                    color: blue3F9D,
                                  ),
                                  sizedBoxWT5,
                                  Text(
                                    'Residence Customer',
                                    style: GoogleFonts.poppins(
                                        fontSize: width / 100,
                                        color: blue3F9D,
                                        fontWeight: wt500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/web/icons/personWithCircle.png',
                              width: width / 67.36,
                            ),
                            sizedBoxWT10,
                            Text(
                              'febina',
                              style: GoogleFonts.poppins(
                                fontSize: width / 80,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Stack(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Icon(
                                    Icons.circle,
                                    size: 14,
                                    color: greenCF08,
                                  ),
                                ),
                                Positioned(
                                  right: 0,
                                  child: Icon(
                                    Icons.remove_circle,
                                    size: 14,
                                    color: red30000,
                                  ),
                                ),
                              ],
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
                                  width: width / 67.36,
                                  color:blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Building Name',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  'Shadiya Building',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),

                            // Row(
                            //   children: [
                            //     _buildInfoRow(
                            //       'Building Name',
                            //       'Building Name',
                            //       order['buildingName'],
                            //       'assets/icons/buildingblackicon.png',
                            //       width,
                            //     ),
                            //   ],
                            // ),

                            Row(
                              children: [
                                Image.asset(
                                  'assets/web/icons/mage_building-b.png',
                                  width: width / 67.36,
                                  color: blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Building No',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color:  black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '101',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),

                            // Row(
                            //   children: [
                            //     _buildInfoRow(
                            //       'Building No',
                            //       'Building No',
                            //       order['buildingNo'],
                            //       'assets/web/icons/mage_building-b.png',
                            //       width,
                            //     ),
                            //   ],
                            // ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  'assets/icons/call.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Phone',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '055 748 3347',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),
                            // _buildInfoRow(
                            //   'Phone',
                            //   'Phone',
                            //   order['phone'],
                            //   'assets/icons/call.png',
                            //   width,
                            // ),
                            sizedBoxWT10,
                            Row(
                              children: [
                                Image.asset(
                                  'assets/web/icons/customer id.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Customer ID',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '867546',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),
                            // _buildInfoRow(
                            //   'Customer ID',
                            //   'Customer ID',
                            //   order['customerId'],
                            //   'assets/web/icons/customer id.png',
                            //   width,
                            // ),
                            sizedBoxWT10,
                            Row(
                              children: [
                                Image.asset(
                                  'assets/web/icons/price.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Price',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '6.5 AED',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),
                            // _buildInfoRow(
                            //   'Price',
                            //   'Price',
                            //   order['price'],
                            //   'assets/web/icons/price.png',
                            //   width,
                            // ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  'assets/web/icons/emptyGallonBottleNew.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'DSR',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '2',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),

                            // _buildInfoRow(
                            //   'DSR',
                            //   'DSR',
                            //   order['dsr'],
                            //   'assets/web/icons/emptyGallonBottleNew.png',
                            //   width,
                            // ),

                            sizedBoxWT10,
                            Row(
                              children: [
                                Image.asset(
                                  'assets/icons/floor.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Floor',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '5',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),

                            // _buildInfoRow(
                            //   'Floor',
                            //   'Floor',
                            //   order['floor'],
                            //   'assets/icons/floor.png',
                            //   width,
                            // ),
                            sizedBoxWT10,
                            Row(
                              children: [
                                Image.asset(
                                  'assets/images/bed.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Room',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '306',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),

                            // _buildInfoRow(
                            //   'Room',
                            //   'Room',
                            //   order['room'],
                            //   'assets/images/bed.png',
                            //   width,
                            // ),
                            sizedBoxWT10,
                            Row(
                              children: [
                                Image.asset(
                                  'assets/images/location.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Region',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  'Ajman',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),

                            // _buildInfoRow('Region', 'Region', order['region'],
                            //     'assets/images/location.png', width,
                            //     isBlue: true),
                            sizedBoxWT10,
                            Row(
                              children: [
                                Image.asset(
                                  'assets/icons/routeIcon.png',
                                  width: width / 67.36,
                                  color:  blue8ED0,
                                ),
                                sizedBoxWT5,
                                Text(
                                  'Route',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt400,
                                    color: black1111,
                                  ),
                                ),
                                sizedBoxWT10,
                                Text(
                                  '109',
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 80,
                                    fontWeight: wt600,
                                    color: black1111,
                                  ),
                                ),
                              ],
                            ),

                            // _buildInfoRow(
                            //   'Route',
                            //   'Route',
                            //   order['route'],
                            //   'assets/icons/routeIcon.png',
                            //   width,
                            // ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Text('Ordered By',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt400,
                                        color: grey5454))),
                            sizedBoxWT3,
                            Text('Muhammed Irfan',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt500,
                                        color: black1111))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Five Gallon : 2',
                            style: GoogleFonts.poppins(
                              fontSize: width / 100,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          sizedBoxWT10,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: redFEBEB,
                              borderRadius: BorderRadius.circular(42),
                            ),
                            child: Text(
                              'Pending',
                              style: GoogleFonts.poppins(
                                  fontSize: width / 106.66,
                                  color: red30000,
                                  fontWeight: wt500),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Consumer<SalesmenHomescreenProvider>(
                        builder: (context, ref, child) {
                          var customerName;
                          return ref.isUpdateDeliveryTime == true &&
                                  customerName == 'Customer Name 1'
                              ? EditDeliveryTimeButton(deliveryTime: '', customerId: '', phoneOrderId: '',)
                              : UpdateDeliveryTimeButton(deliveryTime: '', customerId: '', phoneOrderId: '');
                        },
                      ),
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
                      Text('20/06/2024 10:56 AM',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                      sizedBoxHT10,
                      Text('CC Agent- Wati',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

Widget allDeliveredForPhoneOrders(BuildContext context) {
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
      ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          Color containerColor;
          String imagePath;
          Color textColor;
          Color imageColor;
          double imageScale = 2;

          switch (order['type']) {
            case 'Residence Customer':
              containerColor = blueF3FF;
              imagePath = 'assets/images/user.png';
              textColor = blue3F9D;
              imageColor = blue3F9D;
              imageScale = 4.6;
              break;
            case 'Corporate Customer':
              containerColor = yellowFEDB;
              imagePath = 'assets/icons/corporate.png';
              textColor = yellowC500;
              imageColor = yellowC500;
              break;
            case 'Watchman':
              containerColor = greenF5E9;
              imagePath = 'assets/icons/watchman.png';
              textColor = green9E2D;
              imageColor = green9E2D;
              break;
            case 'Shop':
              containerColor = orangeF4E5;
              imagePath = 'assets/icons/shop.png';
              textColor = orange9501;
              imageColor = orange9501;
              break;
            default:
              containerColor = Colors.white;
              imagePath = 'assets/images/default.png';
              textColor = Colors.black;
              imageColor = Colors.grey;
          }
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
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: containerColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    imagePath,
                                    scale: imageScale,
                                    color: imageColor,
                                  ),
                                  sizedBoxWT5,
                                  Text(
                                    order['type'],
                                    style: GoogleFonts.poppins(
                                        fontSize: width / 100,
                                        color: textColor,
                                        fontWeight: wt500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/web/icons/personWithCircle.png',
                              width: width / 67.36,
                            ),
                            sizedBoxWT10,
                            Text(
                              order['name'],
                              style: GoogleFonts.poppins(
                                fontSize: width / 80,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Stack(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Icon(
                                    Icons.circle,
                                    size: 14,
                                    color: greenCF08,
                                  ),
                                ),
                                Positioned(
                                  right: 0,
                                  child: Icon(
                                    Icons.remove_circle,
                                    size: 14,
                                    color: red30000,
                                  ),
                                ),
                              ],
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
                                  'Building Name',
                                  'Building Name',
                                  order['buildingName'],
                                  'assets/icons/buildingblackicon.png',
                                  width,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                _buildInfoRow(
                                  'Building No',
                                  'Building No',
                                  order['buildingNo'],
                                  'assets/web/icons/mage_building-b.png',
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
                              'Phone',
                              'Phone',
                              order['phone'],
                              'assets/icons/call.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Customer ID',
                              'Customer ID',
                              order['customerId'],
                              'assets/web/icons/customer id.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Price',
                              'Price',
                              order['price'],
                              'assets/web/icons/price.png',
                              width,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            _buildInfoRow(
                              'DSR',
                              'DSR',
                              order['dsr'],
                              'assets/web/icons/emptyGallonBottleNew.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Floor',
                              'Floor',
                              order['floor'],
                              'assets/icons/floor.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Room',
                              'Room',
                              order['room'],
                              'assets/images/bed.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow('Region', 'Region', order['region'],
                                'assets/images/location.png', width,
                                isBlue: true),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Route',
                              'Route',
                              order['route'],
                              'assets/icons/routeIcon.png',
                              width,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Text('Delivered By',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt400,
                                        color: grey5454))),
                            sizedBoxWT3,
                            Text('Muhammed Irfan',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt500,
                                        color: black1111))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Five Gallon : ${order['gallons']}',
                            style: GoogleFonts.poppins(
                              fontSize: width / 100,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          sizedBoxWT10,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: greenF5E9,
                              borderRadius: BorderRadius.circular(42),
                            ),
                            child: Text(
                              order['status'],
                              style: GoogleFonts.poppins(
                                  fontSize: width / 106.66,
                                  color: green9E2D,
                                  fontWeight: wt500),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 7),
                        height: 30,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(13)),
                        child: Row(
                          children: [
                            Image.asset("assets/icons/updateTimeIcon.png"),
                            sizedBoxWT5,
                            const Center(
                              child: Text_Widget(
                                text: "12:00 PM",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            )
                          ],
                        ),
                      ),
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
                      Text('20/06/2024 10:56 AM',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                      sizedBoxHT10,
                      Text('CC Agent- Wati',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

Widget allCancelledForPhoneOrders(BuildContext context) {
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
      'status': 'Cancelled'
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
      'status': 'Cancelled'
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
      'status': 'Cancelled'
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
      'status': 'Cancelled'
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
      ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          Color containerColor;
          String imagePath;
          Color textColor;
          Color imageColor;
          double imageScale = 2;

          switch (order['type']) {
            case 'Residence Customer':
              containerColor = blueF3FF;
              imagePath = 'assets/images/user.png';
              textColor = blue3F9D;
              imageColor = blue3F9D;
              imageScale = 4.6;
              break;
            case 'Corporate Customer':
              containerColor = yellowFEDB;
              imagePath = 'assets/icons/corporate.png';
              textColor = yellowC500;
              imageColor = yellowC500;
              break;
            case 'Watchman':
              containerColor = greenF5E9;
              imagePath = 'assets/icons/watchman.png';
              textColor = green9E2D;
              imageColor = green9E2D;
              break;
            case 'Shop':
              containerColor = orangeF4E5;
              imagePath = 'assets/icons/shop.png';
              textColor = orange9501;
              imageColor = orange9501;
              break;
            default:
              containerColor = Colors.white;
              imagePath = 'assets/images/default.png';
              textColor = Colors.black;
              imageColor = Colors.grey;
          }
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
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: containerColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    imagePath,
                                    scale: imageScale,
                                    color: imageColor,
                                  ),
                                  sizedBoxWT5,
                                  Text(
                                    order['type'],
                                    style: GoogleFonts.poppins(
                                        fontSize: width / 100,
                                        color: textColor,
                                        fontWeight: wt500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/web/icons/personWithCircle.png',
                              width: width / 67.36,
                            ),
                            sizedBoxWT10,
                            Text(
                              order['name'],
                              style: GoogleFonts.poppins(
                                fontSize: width / 80,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Stack(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Icon(
                                    Icons.circle,
                                    size: 14,
                                    color: greenCF08,
                                  ),
                                ),
                                Positioned(
                                  right: 0,
                                  child: Icon(
                                    Icons.remove_circle,
                                    size: 14,
                                    color: red30000,
                                  ),
                                ),
                              ],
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
                                  'Building Name',
                                  'Building Name',
                                  order['buildingName'],
                                  'assets/icons/buildingblackicon.png',
                                  width,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                _buildInfoRow(
                                  'Building No',
                                  'Building No',
                                  order['buildingNo'],
                                  'assets/web/icons/mage_building-b.png',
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
                              'Phone',
                              'Phone',
                              order['phone'],
                              'assets/icons/call.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Customer ID',
                              'Customer ID',
                              order['customerId'],
                              'assets/web/icons/customer id.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Price',
                              'Price',
                              order['price'],
                              'assets/web/icons/price.png',
                              width,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            _buildInfoRow(
                              'DSR',
                              'DSR',
                              order['dsr'],
                              'assets/web/icons/emptyGallonBottleNew.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Floor',
                              'Floor',
                              order['floor'],
                              'assets/icons/floor.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Room',
                              'Room',
                              order['room'],
                              'assets/images/bed.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow('Region', 'Region', order['region'],
                                'assets/images/location.png', width,
                                isBlue: true),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Route',
                              'Route',
                              order['route'],
                              'assets/icons/routeIcon.png',
                              width,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Text('Cancelled By',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt400,
                                        color: grey5454))),
                            sizedBoxWT3,
                            Text('Muhammed Irfan',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt500,
                                        color: black1111))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Five Gallon : ${order['gallons']}',
                            style: GoogleFonts.poppins(
                              fontSize: width / 100,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          sizedBoxWT10,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: redFEBEB,
                              borderRadius: BorderRadius.circular(42),
                            ),
                            child: Text(
                              order['status'],
                              style: GoogleFonts.poppins(
                                  fontSize: width / 106.66,
                                  color: red30000,
                                  fontWeight: wt500),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 7),
                        height: 30,
                        decoration: BoxDecoration(
                            color: blueF3FF,
                            borderRadius: BorderRadius.circular(13)),
                        child: Row(
                          children: [
                            Image.asset("assets/icons/updateTimeIcon.png"),
                            sizedBoxWT5,
                            const Center(
                              child: Text_Widget(
                                text: "12:00 PM",
                                fontSize: 10,
                                fontweight: FontWeight.w400,
                              ),
                            )
                          ],
                        ),
                      ),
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
                      Text('20/06/2024 10:56 AM',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                      sizedBoxHT10,
                      Text('CC Agent- Wati',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                    ],
                  )
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

Widget allRescheduledForPhoneOrders(BuildContext context) {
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
      'status': 'Rescheduled'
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
      'status': 'Rescheduled'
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
      'status': 'Rescheduled'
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
      'status': 'Rescheduled'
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
      ListView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: orders.length,
        itemBuilder: (context, index) {
          final order = orders[index];
          Color containerColor;
          String imagePath;
          Color textColor;
          Color imageColor;
          double imageScale = 2;

          switch (order['type']) {
            case 'Residence Customer':
              containerColor = blueF3FF;
              imagePath = 'assets/images/user.png';
              textColor = blue3F9D;
              imageColor = blue3F9D;
              imageScale = 4.6;
              break;
            case 'Corporate Customer':
              containerColor = yellowFEDB;
              imagePath = 'assets/icons/corporate.png';
              textColor = yellowC500;
              imageColor = yellowC500;
              break;
            case 'Watchman':
              containerColor = greenF5E9;
              imagePath = 'assets/icons/watchman.png';
              textColor = green9E2D;
              imageColor = green9E2D;
              break;
            case 'Shop':
              containerColor = orangeF4E5;
              imagePath = 'assets/icons/shop.png';
              textColor = orange9501;
              imageColor = orange9501;
              break;
            default:
              containerColor = Colors.white;
              imagePath = 'assets/images/default.png';
              textColor = Colors.black;
              imageColor = Colors.grey;
          }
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
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 8,
                                vertical: 4,
                              ),
                              decoration: BoxDecoration(
                                color: containerColor,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  Image.asset(
                                    imagePath,
                                    scale: imageScale,
                                    color: imageColor,
                                  ),
                                  sizedBoxWT5,
                                  Text(
                                    order['type'],
                                    style: GoogleFonts.poppins(
                                        fontSize: width / 100,
                                        color: textColor,
                                        fontWeight: wt500),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Image.asset(
                              'assets/web/icons/personWithCircle.png',
                              width: width / 67.36,
                            ),
                            sizedBoxWT10,
                            Text(
                              order['name'],
                              style: GoogleFonts.poppins(
                                fontSize: width / 80,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                            const Stack(
                              children: [
                                SizedBox(
                                  width: 30,
                                  child: Icon(
                                    Icons.circle,
                                    size: 14,
                                    color: greenCF08,
                                  ),
                                ),
                                Positioned(
                                  right: 0,
                                  child: Icon(
                                    Icons.remove_circle,
                                    size: 14,
                                    color: red30000,
                                  ),
                                ),
                              ],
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
                                  'Building Name',
                                  'Building Name',
                                  order['buildingName'],
                                  'assets/icons/buildingblackicon.png',
                                  width,
                                ),
                              ],
                            ),
                            Row(
                              children: [
                                _buildInfoRow(
                                  'Building No',
                                  'Building No',
                                  order['buildingNo'],
                                  'assets/web/icons/mage_building-b.png',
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
                              'Phone',
                              'Phone',
                              order['phone'],
                              'assets/icons/call.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Customer ID',
                              'Customer ID',
                              order['customerId'],
                              'assets/web/icons/customer id.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Price',
                              'Price',
                              order['price'],
                              'assets/web/icons/price.png',
                              width,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            _buildInfoRow(
                              'DSR',
                              'DSR',
                              order['dsr'],
                              'assets/web/icons/emptyGallonBottleNew.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Floor',
                              'Floor',
                              order['floor'],
                              'assets/icons/floor.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Room',
                              'Room',
                              order['room'],
                              'assets/images/bed.png',
                              width,
                            ),
                            sizedBoxWT10,
                            _buildInfoRow('Region', 'Region', order['region'],
                                'assets/images/location.png', width,
                                isBlue: true),
                            sizedBoxWT10,
                            _buildInfoRow(
                              'Route',
                              'Route',
                              order['route'],
                              'assets/icons/routeIcon.png',
                              width,
                            ),
                          ],
                        ),
                        sizedBoxHT10,
                        Row(
                          children: [
                            Text('Rescheduled By',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt400,
                                        color: grey5454))),
                            sizedBoxWT3,
                            Text('Muhammed Irfan',
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width / 80,
                                        fontWeight: wt500,
                                        color: black1111))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Row(
                        children: [
                          Text(
                            'Five Gallon : ${order['gallons']}',
                            style: GoogleFonts.poppins(
                              fontSize: width / 100,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          sizedBoxWT10,
                          Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 8,
                              vertical: 4,
                            ),
                            decoration: BoxDecoration(
                              color: yellowFEDB,
                              borderRadius: BorderRadius.circular(42),
                            ),
                            child: Text(
                              order['status'],
                              style: GoogleFonts.poppins(
                                  fontSize: width / 106.66,
                                  color: yellowC500,
                                  fontWeight: wt500),
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                       RescheduleDeliveryButton(phoneOrderId: '',),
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
                      Text('20/06/2024 10:56 AM',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                      sizedBoxHT10,
                      Text('CC Agent- Wati',
                          style: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                  fontSize: width / 91.42, color: black1111))),
                    ],
                  )
                ],
              ),
            ),
          );
        },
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
