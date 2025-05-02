import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_driver_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/salesman_assigned.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/stock_transfer.dart';
import 'package:riviere/Widgets/containerWidgets/bottleStatus_Widgets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import 'driverInventory.dart';
import 'driver_phone_order.dart';

class Driverview extends StatelessWidget {
  final String staffName;
  final String staffEmpId;
  final String staffPhoneNumber;
  final String staffEid;
  final String staffImage;
  final String staffRoute;
  final String staffLatitude;
  final String staffLongitude;
  final String staffregion;
  Driverview({super.key,
  required this.staffName,
  required this.staffEmpId,
  required this.staffPhoneNumber,
  required this.staffEid,
  required this.staffImage,
  required this.staffRoute,
  required this.staffLatitude,
  required this.staffLongitude,
  required this.staffregion,
  });
  List<String> petbottlesName = [
    '220 ml x 1 Carton',
    '330 ml x 24 Pcs',
    '500 ml x 24 Pcs',
    '1.5 Ltr x 12 Pcs',
  ];
  List<String> petbottlesImg = [
    'assets/petBottles/220ml.png',
    'assets/petBottles/b330ml.png',
    'assets/petBottles/b500ml.png',
    'assets/petBottles/b1.5l.png',
  ];
  List<String> accessoriesName = [
    'Hot&Cool Dispenser',
    'Mini Water Dispenser',
    'Manual Pump',
    'Tissue 1x5 150 Doubly ply',
    'Bottle Rak',
  ];
  List<String> accessoriesImg = [
    'assets/hot&Cool Dispenser.png',
    'assets/miniwaterdispenser.png',
    'assets/manual pump.png',
    'assets/Tissue.png',
    'assets/bottleRak.png'
  ];
  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    var height = MediaQuery.of(context).size.height;
    return Scaffold(
        appBar: Appbar_Widget(title: "Drivers"),
        backgroundColor: whiteF4F4,
        body: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Container(
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Padding(
                    padding:
                    const EdgeInsets.symmetric(horizontal: 5, vertical: 15),
                    child: Column(
                      children: [
                        Row(
                          children: [
                            Container(
                              height: 80,
                              width: width / 4.9,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(17),
                                color: Colors.grey[300], // Background color
                              ),
                              child: staffImage != null &&staffImage!.isNotEmpty
                                  ? ClipRRect(
                                borderRadius: BorderRadius.circular(17),
                                child: Image.network(
                                  staffImage,
                                  fit: BoxFit.cover,
                                  errorBuilder: (context, error, stackTrace) {
                                    return const Icon(
                                      Icons.account_circle,
                                      size: 50,
                                      color: Colors.grey,
                                    );
                                  },
                                ),
                              )
                                  : const Icon(
                                Icons.account_circle,
                                size: 50,
                                color: Colors.grey,
                              ),
                            ),
                            sizedBoxWT10,
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: staffName,
                                        fontSize: 14,
                                        fontweight: FontWeight.w500,
                                        color: black1111,
                                      ),
                                      // InkWell(
                                      //   onTap: () {
                                      //     callNext(EditDriverForRoute(), context);
                                      //   },
                                      //   child: Image.asset(
                                      //     "assets/images/edits.png",
                                      //     scale: 4,
                                      //   ),
                                      // ),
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
                                          text: staffEmpId,
                                          style: GoogleFonts.poppins(
                                            fontSize: 12,
                                            color: blue008E,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  sizedBoxHT3,
                                  Text_Widget(
                                    text: staffPhoneNumber,
                                    fontSize: 10,
                                    fontweight: FontWeight.w400,
                                    color: grey5454,
                                  ),
                                  sizedBoxHT3,
                                  Row( mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text_Widget(
                                        text: "EID ${staffEid}",
                                        fontSize: 10,
                                        fontweight: FontWeight.w400,
                                        color: grey5454,
                                      ),

                                    ],
                                  ),
                                ],
                              ),
                            ),

                            Flexible(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [

                              // InkWell(
                              //     onTap: () {
                              //                         callNext(EditDriverForRoute(), context);
                              //                       },
                              //   child: Image.asset(
                              //                           "assets/images/edits.png",
                              //                           scale: 4,
                              //                         ),
                              // ),
                                 sizedBoxHT10,
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.end,
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      sizedBoxWT5,
                                      InkWell(
                                        onTap: () {
                                          print('map Button clicked');
                                          final double latitude = double.tryParse(staffLatitude.toString()) ?? 0.0;
                                          final double longitude = double.tryParse(staffLongitude.toString()) ?? 0.0;

                                          launchMaps(latitude, longitude);

                                        },
                                        child: Image.asset(
                                          'assets/mapButton.png',
                                          scale: 2.9,
                                        ),
                                      ),
                                      //sizedBoxWT5,
                                      InkWell(
                                        onTap: () {
                                          whatsappLaunch(number:staffPhoneNumber, message: '');
                                        },
                                        child: Image.asset(
                                          'assets/whatsAppButton.png',
                                          scale: 3.1,
                                        ),
                                      ),
                                      //sizedBoxWT5,
                                      InkWell(
                                        onTap: () {
                                          launchUrl(Uri.parse("tel://${staffPhoneNumber}"));
                                        },
                                        child: Image.asset(
                                          'assets/callButton.png',
                                          scale: 2.8,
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
                            if (staffRoute.isNotEmpty)
                              Container(
                                padding: const EdgeInsets.only(top: 1, left: 6, right: 6, bottom: 1),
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
                                        children: staffRoute.split(",").map((route) {
                                          return Padding(
                                            padding: const EdgeInsets.only(left: 5),
                                            child: Container(
                                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                                              decoration: BoxDecoration(
                                                color: whiteFFFF,
                                                borderRadius: BorderRadius.circular(18),
                                              ),
                                              child: Center(
                                                child: Text_Widget(
                                                  text: route,
                                                  fontSize: 12,
                                                  fontweight: FontWeight.w400,
                                                  color: Colors.black,
                                                ),
                                              ),
                                            ),
                                          );
                                        }).toList(),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            sizedBoxWT5,
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT15,
                Consumer<DriverProvider>(
                    builder: (context1,val,child) {
                    return Container(
                      // width: width,
                      padding: EdgeInsets.symmetric(horizontal: 10, vertical: 18),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          color: whiteFFFF),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  callNext(StockTransfer(), context);
                                },
                                child: Container(
                                  padding: EdgeInsets.only(right: 5, top: 5),
                                  child: Container(
                                    height: 46,
                                    width: 46,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: blue008E,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/forward.png",
                                          scale: 3.5,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "  Stock \nTransfer",
                                  fontSize: 11,
                                  fontweight: FontWeight.w400,
                                  color: black1111),
                            ],
                          ),
                          Column(
                            children: [
                              Stack(
                                children: [
                                  InkWell(
                                    onTap: () {

                                      callNext(DriverPhoneOrder(userName: staffName,userDesignation: 'DRIVER',userPhone: staffPhoneNumber,route:staffRoute ,userId: staffEmpId,), context);
                                    },
                                    child: Container(
                                      padding: EdgeInsets.only(right: 5, top: 5),
                                      child: Container(
                                        height: 46,
                                        width: 46,
                                        padding: EdgeInsets.symmetric(
                                          horizontal: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(12),
                                          color: blue008E,
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Icon(
                                              Icons.phone,
                                              color: whiteFFFF,
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ),
                                  Positioned(
                                    top: 2,
                                    right: 3,
                                    child: CircleAvatar(
                                      radius: 10,
                                      backgroundColor: Colors.red,
                                      child: Text_Widget(
                                        text: "3",
                                        fontSize: 12,
                                        fontweight: FontWeight.w400,
                                        color: whiteFFFF,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: " Phone \nOrders",
                                  fontSize: 11,
                                  fontweight: FontWeight.w400,
                                  color: black1111),
                            ],
                          ),
                          Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  val.fetchSharedToDriverAllBuildings(DateTime.now(),DateTime.now(),staffregion);
                                  callNext(SalesmanAssigned(), context);
                                },
                                child: Container(
                                  padding: EdgeInsets.only(right: 5, top: 5),
                                  child: Container(
                                    height: 46,
                                    width: 46,
                                    padding: EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 0),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: blue008E,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/icons/user-switch.png",
                                          scale: 3.5,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "Salesman\n Assigned",
                                  fontSize: 11,
                                  fontweight: FontWeight.w400,
                                  color: black1111),
                            ],
                          ),
                          Column(
                            children: [
                              InkWell(
                                onTap: () {
                                  callNext(DriverInventory(), context);
                                },
                                child: Container(
                                  padding: EdgeInsets.only(right: 5, top: 5),
                                  child: Container(
                                    height: 46,
                                    width: 46,
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(12),
                                      color: blue008E,
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.library_books,
                                          color: whiteFFFF,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                              sizedBoxHT5,
                              Text_Widget(
                                  text: "Inventory\n  ",
                                  fontSize: 11,
                                  fontweight: FontWeight.w400,
                                  color: black1111),
                            ],
                          ),
                        ],
                      ),
                    );
                  }
                ),
                sizedBoxHT15,
                Bottlestatus_Widget(
                    showDamagedSection: true,
                    title: '5 Gallon Bottles - 50',
                    filledCount: '30',
                    emptyCount: '20',
                    damagedCount: '0'),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text_Widget(
                    text: 'Pet Bottles',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ),
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: 4,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            children: [
                              Container(
                                  height: height / 19,
                                  width: width / 8,
                                  margin: const EdgeInsets.only(right: 10),
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: grey0D0D,
                                        blurRadius: 1,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                    color: whiteFFFF,
                                  ),
                                  child: Image.asset(petbottlesImg[index])),
                              Text_Widget(
                                text: petbottlesName[index],
                                fontSize: font14,
                              ),
                              const Spacer(),
                              Text_Widget(
                                text: '20',
                                fontSize: font16,
                                fontweight: wt600,
                              )
                            ],
                          ));
                    }),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  child: Text_Widget(
                    text: 'Accessories',
                    fontSize: font14,
                    fontweight: wt600,
                  ),
                ),
                ListView.builder(
                    physics: NeverScrollableScrollPhysics(),
                    itemCount: accessoriesName.length,
                    shrinkWrap: true,
                    itemBuilder: (BuildContext context, int index) {
                      return Container(
                          padding: const EdgeInsets.symmetric(
                              vertical: 10, horizontal: 10),
                          margin: const EdgeInsets.symmetric(vertical: 5),
                          width: width / 1.1,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(15),
                            color: whiteFFFF,
                          ),
                          child: Row(
                            children: [
                              Container(
                                  height: height / 19,
                                  width: width / 8,
                                  margin: const EdgeInsets.only(right: 10),
                                  padding: const EdgeInsets.all(6),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(10),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: grey0D0D,
                                        blurRadius: 1,
                                        spreadRadius: 1,
                                      ),
                                    ],
                                    color: whiteFFFF,
                                  ),
                                  child: Image.asset(accessoriesImg[index])),
                              Text_Widget(
                                text: accessoriesName[index],
                                fontSize: font14,
                              ),
                              const Spacer(),
                              Text_Widget(
                                text: '2',
                                fontSize: font16,
                                fontweight: wt600,
                              )
                            ],
                          ));
                    }),
              ],
            ),
          ),
        ));
  }
}
