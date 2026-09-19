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
              String docId=order.docId;
              String custId=order.customerId;
              bool isSelected = adpro.selectedDsrListIndex.any(
                    (e) => e['docId'] == docId && e['customerId'] == custId,
              );

              return Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: InkWell(
                  onTap:  adpro.isEnableSelection?(){ adpro.addDsrSelectedIndex(docId,custId);}:null,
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
                        adpro.isEnableSelection? Checkbox(
                          value: isSelected,
                          onChanged: (value) {
                            adpro.addDsrSelectedIndex(docId,custId);
                          },
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(2), // very small = square look
                          ),
                        ):const SizedBox.shrink(),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Image.asset(
                                    'assets/web/icons/personWithCircle.png',
                                    width: width /80,
                                  ),
                                  sizedBoxWT10,
                                  Text(
                                    order.customerName,
                                    style: GoogleFonts.poppins(
                                      fontSize: width / 90,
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
                                  'assets/web/icons/emptyGallonBottleNew.png',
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
                                              fontSize: width / 90,
                                              fontWeight: wt400,
                                              color: grey5454))),
                                  sizedBoxWT3,
                                  Text(order.addedBy,
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: width / 90,
                                              fontWeight: wt500,
                                              color: black1111))),
                                ],
                              ),
                              Text(
                                "Sales Manager Remark: ${order.managerRemark}",
                                style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                    fontSize: width / 90,
                                    fontWeight: wt500,
                                    color: black1111,
                                  ),
                                ),
                              ),

                              Text(
                                "Executive Remark: ${order.executiveRemark}",
                                style: GoogleFonts.poppins(
                                  textStyle: TextStyle(
                                    fontSize: width / 90,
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
                            Text(adpro.selectedDsrStatus=='REQUESTED'?order.requestAddedDate.toUtc().toString():order.dsrClearedDate.toUtc().toString(),
                                style: GoogleFonts.poppins(
                                    textStyle: TextStyle(
                                        fontSize: width /100, color: black1111))),

                            // sizedBoxHT10,
                            // Row(
                            //   children: [
                            //     Image.asset(
                            //       'assets/mapButton.png',
                            //       scale: 3,
                            //     ),
                            //     sizedBoxWT8,
                            //     Image.asset(
                            //       'assets/whatsAppButton.png',
                            //       scale: 3,
                            //     ),
                            //     sizedBoxWT8,
                            //     Image.asset(
                            //       'assets/callButton.png',
                            //       scale: 3,
                            //     ),
                            //   ],
                            // ),
                            sizedBoxHT10,
                            order.status=="DSR_CLEARED"||adpro.isEnableSelection?SizedBox():  InkWell(
                            onTap: () {
                              showDialog(
                                context: context,
                                builder: (dialogContext) {
                                  return AlertDialog(
                                    title: const Text("Confirm Clearance"),
                                    content: const Text("Are you sure you want to clear this DSR?"),
                                    actions: [
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(dialogContext); // close dialog
                                        },
                                        child: const Text("Cancel"),
                                      ),
                                      TextButton(
                                        onPressed: () {
                                          Navigator.pop(dialogContext);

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
                              height: 40,
                              alignment: Alignment.center,
                              width: width / 9.14,
                              padding: EdgeInsets.symmetric(
                                horizontal: width / 106.6,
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
                                fontSize: width / 90,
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
                                    'assets/web/icons/personWithCircle.png',
                                    width: width / 80,
                                  ),
                                  sizedBoxWT10,
                                  Text(
                                    order.customerName,
                                    style: GoogleFonts.poppins(
                                      fontSize: width / 90,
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
                                      'assets/web/icons/emptyGallonBottleNew.png',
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
                                              fontSize: width / 90,
                                              fontWeight: wt400,
                                              color: grey5454))),
                                  sizedBoxWT3,
                                  Text(order.addedBy,
                                      style: GoogleFonts.poppins(
                                          textStyle: TextStyle(
                                              fontSize: width / 90,
                                              fontWeight: wt500,
                                              color: black1111))),
                                  Text(
                                    "Sales Manager Remark: ${order.managerRemark}",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: width / 90,
                                        fontWeight: wt500,
                                        color: black1111,
                                      ),
                                    ),
                                  ),

                                  Text(
                                    "Executive Remark: ${order.executiveRemark}",
                                    style: GoogleFonts.poppins(
                                      textStyle: TextStyle(
                                        fontSize: width / 90,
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
                                        fontSize: width / 90, color: black1111))),

                            // sizedBoxHT10,
                            // Row(
                            //   children: [
                            //
                            //     Image.asset(
                            //       'assets/whatsAppButton.png',
                            //       scale: 3,
                            //     ),
                            //     sizedBoxWT8,
                            //     Image.asset(
                            //       'assets/callButton.png',
                            //       scale: 3,
                            //     ),
                            //   ],
                            // ),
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
        width: width / 80,
        color: isBlue ? blue8ED0 : null,
      ),
      sizedBoxWT5,
      Text(
        value,
        style: GoogleFonts.poppins(
          fontSize: width / 90,
          fontWeight: wt400,
          color: isBlue ? blue8ED0 : black1111,
        ),
      ),
      sizedBoxWT10,
      Text(
        labelValue,
        style: GoogleFonts.poppins(
          fontSize: width / 90,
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
