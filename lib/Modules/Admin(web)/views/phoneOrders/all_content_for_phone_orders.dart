import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../Salesman/controllers/salesmanHomeScreenController.dart';
import '../../../Salesman/views/homeScreen/widgets/updateDeliveryTimeButton.dart';


//
// Widget allContentForPhoneOrders(BuildContext context) {
//   var width = MediaQuery.of(context).size.width;
//   List<String> customerNames = [
//     'Muhammed Irfan',
//     'Omar Khalid',
//     'Zainab Ali',
//   ];
//   return Column(
//     children: [
//       Container(
//         padding: const EdgeInsets.all(8),
//         decoration: BoxDecoration(
//             color: Colors.white,
//             borderRadius: BorderRadius.circular(8),
//             border: Border.all(color: whiteEBEB)),
//         child: Row(
//           mainAxisAlignment: MainAxisAlignment.spaceBetween,
//           children: _buildHeaderItems(width),
//         ),
//       ),
//       sizedBoxHT10,
//       ListView.builder(
//           shrinkWrap: true,
//           physics: const NeverScrollableScrollPhysics(),
//           itemCount: customerNames.length,
//           itemBuilder: (context, index) {
//             return Padding(
//               padding: const EdgeInsets.only(bottom: 10),
//               child: InkWell(
//                 onTap: (){
//                   // callNext(const NewEnquiryDetailsForAdmin(), context);
//                 },
//                 child: Container(
//                   padding: const EdgeInsets.all(8),
//                   decoration: BoxDecoration(
//                       color: Colors.white,
//                       borderRadius: BorderRadius.circular(8),
//                       border: Border.all(color: whiteEBEB)),
//                   child: Row(
//                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                     children: [
//                       Expanded(
//                         child: Column(
//                           crossAxisAlignment: CrossAxisAlignment.start,
//                           children: [
//                             Row(
//                               children: [
//                                 Image.asset('assets/icons/personWithCircle.png',
//                                     width: width / 67.36),
//                                 sizedBoxWT10,
//                                 Text(customerNames[index],
//                                     style: GoogleFonts.poppins(
//                                         textStyle: TextStyle(
//                                             fontSize: width / 80,
//                                             fontWeight: FontWeight.w500,color: black0000)
//                                     )),
//                               ],
//                             ),
//                             sizedBoxHT10,
//                             Row(
//                               mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                               children: [
//
//                                 Row(
//                                   children: [
//                                     Image.asset('assets/icons/buildingblackicon.png',
//                                         width: width / 67.36),
//                                     sizedBoxWT10,
//                                     Text('Shadiya Building',
//                                         style: GoogleFonts.poppins(
//                                             textStyle: TextStyle(
//                                                 fontSize: width / 80,
//                                                 fontWeight: wt600,
//                                                 color: black1111)
//                                         )),
//                                   ],
//                                 ),
//                                 Row(
//                                   children: [
//                                     Image.asset('assets/icons/mage_building-b.png',
//                                         width: width / 67.36),
//                                     sizedBoxWT3,
//                                     Text('101',
//                                         style: GoogleFonts.poppins(
//                                             textStyle: TextStyle(
//                                                 fontSize: width / 91.42,
//                                                 color: black1111)
//                                         )),
//                                     sizedBoxWT10
//                                   ],
//                                 ),
//
//                               ],
//                             ),
//                             sizedBoxHT10,
//                             Row(
//                               children: _buildDetailsRow(width),
//                             ),
//                             sizedBoxHT10,
//                             Row(
//                               children: [
//                                 Text('Enquiry By',
//                                     style: GoogleFonts.poppins(
//                                         textStyle: TextStyle(
//                                             fontSize: width / 91.42,
//                                             color: grey5454)
//                                     )),
//                                 sizedBoxWT3,
//                                 Text('Muhammed Irfan',
//                                     style: GoogleFonts.poppins(
//                                         textStyle: TextStyle(fontSize: width / 91.42)
//                                     )),
//                               ],
//                             ),
//                           ],
//                         ),
//                       ),
//                       Column(
//                         crossAxisAlignment: CrossAxisAlignment.end,
//                         children: [
//                           Text('20/06/2024 10:56 AM',
//                               style: GoogleFonts.poppins(
//                                   textStyle: TextStyle(
//                                       fontSize: width / 91.42,
//                                       color: black1111)
//                               )),
//                           sizedBoxHT5,
//                           Row(
//                             children: [
//                               Image.asset(
//                                 'assets/mapButton.png',
//                                 scale: 3,
//                               ),
//                               sizedBoxWT8,
//                               Image.asset(
//                                 'assets/whatsAppButton.png',
//                                 scale: 3,
//                               ),
//                               sizedBoxWT8,
//                               Image.asset(
//                                 'assets/callButton.png',
//                                 scale: 3,
//                               ),
//                             ],
//                           ),
//                           sizedBoxHT5,
//                           Text_Widget(
//                             text: 'Sales Executive',
//                             fontSize: width / 91.42,
//                             fontweight: wt400,
//                             color: black1111,
//                           ),
//                           sizedBoxHT5,
//                         ],
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           })
//     ],
//   );
// }
//
// List<Widget> _buildHeaderItems(double width) {
//   final List<Map<String, String>> items = [
//     {'icon': 'assets/icons/personWithCircle.png', 'text': 'Customer'},
//     {'icon': 'assets/icons/buildingblackicon.png', 'text': 'Building Name'},
//     {'icon': 'assets/icons/call.png', 'text': 'Phone'},
//     {'icon': 'assets/icons/emptyGallonBottleNew.png', 'text': 'DSR'},
//     {'icon': 'assets/icons/floor.png', 'text': 'Floor'},
//     {'icon': 'assets/images/bed.png', 'text': 'Room'},
//     {'icon': 'assets/images/location.png', 'text': 'Region'},
//     {'icon': 'assets/icons/routeIcon.png', 'text': 'Route'},
//     {'icon': 'assets/icons/mage_building-b.png', 'text': 'Building No'},
//     {'icon': 'assets/icons/customer id.png', 'text': 'Customer ID'},
//     {'icon': 'assets/icons/price.png', 'text': 'Price'},
//   ];
//
//   return items
//       .expand((item) => [
//     Row(
//       children: [
//         Image.asset(item['icon']!, width: width / 67.36),
//         sizedBoxWT5,
//         Text(item['text']!,
//             style: GoogleFonts.poppins(
//                 textStyle: GoogleFonts.poppins(
//                     textStyle: TextStyle(
//                         fontSize: width / 110.42,
//                         fontWeight: FontWeight.w400)
//                 )
//             )),
//         sizedBoxWT5,
//       ],
//     ),
//   ])
//       .toList();
// }
//
// List<Widget> _buildDetailsRow(double width) {
//   final List<Map<String, dynamic>> details = [
//     {'icon': 'assets/icons/call.png', 'text': '055 748 3347', 'isBlue': false},
//     {
//       'icon': 'assets/icons/emptyGallonBottleNew.png',
//       'text': '2',
//       'isBlue': false
//     },
//     {'icon': 'assets/icons/floor.png', 'text': '5', 'isBlue': false},
//     {'icon': 'assets/images/bed.png', 'text': '306', 'isBlue': false},
//     {'icon': 'assets/images/location.png', 'text': 'Ajman', 'isBlue': true},
//     {'icon': 'assets/icons/routeIcon.png', 'text': '109', 'isBlue': false},
//   ];
//
//   return details
//       .expand((detail) => [
//     Image.asset(
//       detail['icon'],
//       width: width / 67.36,
//       color: detail['isBlue'] ? blue8ED0 : null,
//     ),
//     sizedBoxWT5,
//     Text(
//         detail['text'],
//         style: GoogleFonts.poppins(
//           textStyle: TextStyle(
//             fontSize: width / 91.42,
//             fontWeight: FontWeight.w400,
//             color: detail['isBlue'] ? blue8ED0 : black1111,
//           ),
//         )
//     ),
//     sizedBoxWT5,
//   ])
//       .toList();
// }

Widget allContentForPhoneOrders(BuildContext context) {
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
          return Padding(
            padding: const EdgeInsets.only(bottom: 10),
            child: Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: whiteEBEB),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                Image.asset('assets/images/user.png',scale: 4.6,color: blue3F9D,),
                                sizedBoxWT5,
                                Text(
                                  order['type'],
                                  style: GoogleFonts.poppins(
                                    fontSize: width / 100,
                                    color: blue3F9D,
                                    fontWeight: wt500
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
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
                                fontWeight: wt500
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Image.asset(
                                  'assets/icons/personWithCircle.png',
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
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          _buildInfoRow(
                                            'Building Name',
                                            order['buildingName'],
                                            'assets/icons/buildingblackicon.png',
                                            width,
                                          ),
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      _buildInfoRow(
                                        'Phone',
                                        order['phone'],
                                        'assets/icons/call.png',
                                        width,
                                      ),
                                      sizedBoxHT5,
                                      _buildInfoRow(
                                        'Customer ID',
                                        order['customerId'],
                                        'assets/icons/customer id.png',
                                        width,
                                      ),
                                    ],
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildInfoRow(
                                      'DSR',
                                      order['dsr'],
                                      'assets/icons/emptyGallonBottleNew.png',
                                      width,
                                    ),
                                    sizedBoxHT5,
                                    _buildInfoRow(
                                      'Floor',
                                      order['floor'],
                                      'assets/icons/floor.png',
                                      width,
                                    ),
                                    sizedBoxHT5,
                                    _buildInfoRow(
                                      'Room',
                                      order['room'],
                                      'assets/images/bed.png',
                                      width,
                                    ),
                                  ],
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    _buildInfoRow(
                                      'Region',
                                      order['region'],
                                      'assets/images/location.png',
                                      width,
                                      isBlue: true,
                                    ),
                                    sizedBoxHT5,
                                    _buildInfoRow(
                                      'Route',
                                      order['route'],
                                      'assets/icons/routeIcon.png',
                                      width,
                                    ),
                                    sizedBoxHT5,
                                    _buildInfoRow(
                                      'Building No',
                                      order['buildingNo'],
                                      'assets/icons/mage_building-b.png',
                                      width,
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Consumer<Salesmanhomescreencontroller>(
                            builder: (context, ref, child) {
                              var customerName;
                              return ref.isUpdateDeliveryTime == true &&
                                  customerName == 'Customer Name 1'
                                  ? EditDeliveryTimeButton()
                                  : UpdateDeliveryTimeButton();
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
                          Text(
                            order['agent'],
                            style: GoogleFonts.poppins(
                              fontSize: width / 91.42,
                              color: black1111,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Text(
                        'Ordered By',
                        style: GoogleFonts.poppins(
                          fontSize: width / 91.42,
                          color: grey5454,
                        ),
                      ),
                      sizedBoxWT5,
                      Text(
                        order['orderedBy'],
                        style: GoogleFonts.poppins(
                          fontSize: width / 91.42,
                          color: black1111,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          );
        },
      ),
    ],
  );
}

Widget _buildInfoRow(String label, String value, String iconPath, double width, {bool isBlue = false}) {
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
          fontSize: width / 91.42,
          color: isBlue ? blue8ED0 : black1111,
        ),
      ),
    ],
  );
}
List<Expanded> _buildHeaderItems(double width) {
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
      .map((item) => Expanded(
    child: Row(
      children: [
        Image.asset(
          item['icon']!,
          width: width / 67.36,
        ),
        sizedBoxWT5,
        Text(
          item['text']!,
          style: GoogleFonts.poppins(
            fontSize: width / 110.42,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    ),
  ))
      .toList();
}