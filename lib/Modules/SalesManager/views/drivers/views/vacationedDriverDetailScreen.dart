import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/SalesManager/views/Routes/homeScreen/edit_driver_for_route.dart';
import 'package:riviere/Modules/SalesManager/views/drivers/views/stockTransferScreenForVacationedDriver.dart';
import 'package:riviere/Widgets/containerWidgets/bottleStatus_Widgets.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../Constants/SizedBox.dart';
import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/fontWeights.dart';
import '../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Driver/Provider/Driver_provider.dart';
import '../../../../Store Operator/modals/class.dart';
import '../../Routes/homeScreen/StatisticsView/salesManagerDriverAssigned.dart';
import '../../Routes/homeScreen/transferReportForDriver.dart';
import '../../salesExecutiveScreen/phone_orders_screen.dart';
import 'driverInventory.dart';

class VacationedDriverDetailScreen extends StatelessWidget {
  final String staffName;
  final String staffEmpId;
  final String staffPhoneNumber;
  final String staffEid;
  final String staffImage;
  final String staffRoute;
  final String staffLatitude;
  final String staffLongitude;
  final String staffregion;
  final String staffregionId;
  final String staffJobRole;
  final String staffvacationstart;
  final String staffvacationend;
  VacationedDriverDetailScreen({super.key,
    required this.staffName,
    required this.staffEmpId,
    required this.staffPhoneNumber,
    required this.staffEid,
    required this.staffImage,
    required this.staffRoute,
    required this.staffLatitude,
    required this.staffLongitude,
    required this.staffregion,
    required this.staffregionId,
    required this.staffJobRole,
    required this.staffvacationstart,
    required this.staffvacationend,
  });
  List<String> petbottlesName = [
    '220 ml x 1 Carton',
    '330 ml x 24 Pcs',
    '500 ml x 24 Pcs',
    '1.5 Ltr x 12 Pcs',
  ];
  List<String> PetBottlesImages = [
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
    "assets/petBottles/petBottle.png",
  ];

  List<double> scales = [
    3,
    2.6,
    2.3,
    1,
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
        body: SafeArea(
          child: SingleChildScrollView(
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
                      padding: const EdgeInsets.symmetric(
                          horizontal: 10, vertical: 15),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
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
                          sizedBoxWT5,
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
          
                                  children: [
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: staffName,
                                          fontSize: 14,
                                          fontweight: FontWeight.w500,
                                          color: black1111,
                                        ),
                                        Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                              children: [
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
          
                                                sizedBoxWT3,
                                                Text_Widget(
                                                  text: staffPhoneNumber,
                                                  fontSize: 10,
                                                  fontweight: FontWeight.w400,
                                                  color: grey5454,
                                                ),
                                                sizedBoxWT3,
                                                Text_Widget(
                                                  text: "EID ${staffEid}",
                                                  fontSize: 10,
                                                  fontweight: FontWeight.w400,
                                                  color: grey5454,
                                                ),
                                              ],
                                            ),
                                            // Expanded(
                                            //   child: Row(
                                            //     mainAxisAlignment:
                                            //         MainAxisAlignment.spaceEvenly,
                                            //     children: [
                                            //       Image.asset(
                                            //         'assets/mapButton.png',
                                            //         scale: 2.8,
                                            //       ),
                                            //       //sizedBoxWT5,
                                            //       Image.asset(
                                            //         'assets/whatsAppButton.png',
                                            //         scale: 2.8,
                                            //       ),
                                            //       //sizedBoxWT5,
                                            //       Image.asset(
                                            //         'assets/callButton.png',
                                            //         scale: 2.8,
                                            //       ),
                                            //     ],
                                            //   ),
                                            // ),
                                          ],
                                        ),
                                      ],
                                    ),
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.end,
                                      children: [
                                        // InkWell(
                                        //   onTap: () {
                                        //     callNext(EditDriverForRoute(), context);
                                        //   },
                                        //   child: Image.asset(
                                        //     "assets/images/edits.png",
                                        //     scale: 4,
                                        //   ),
                                        // ),
                                        const SizedBox(height: 10),
                                        Row(
          
                                          children: [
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
                                            SizedBox(width: 3,),
                                            InkWell(
                                              onTap: () {
                                                whatsappLaunch(number:staffPhoneNumber, message: '');
                                              },
                                              child: Image.asset(
                                                'assets/whatsAppButton.png',
                                                scale: 3.1,
                                              ),
                                            ),
                                            SizedBox(width: 3,),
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
                                        )
                                      ],
                                    )
          
          
                                  ],
                                ),
          
                                Row(
                                  children: [
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "Start : ",
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: grey5454,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text: staffvacationstart,
                                            style: GoogleFonts.poppins(
                                              fontSize: 11,
                                              color: black0000,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    sizedBoxWT5,
                                    RichText(
                                      text: TextSpan(
                                        children: [
                                          TextSpan(
                                            text: "End : ",
                                            style: GoogleFonts.poppins(
                                              fontSize: 10,
                                              color: grey5454,
                                              fontWeight: FontWeight.w400,
                                            ),
                                          ),
                                          TextSpan(
                                            text:staffvacationend,
                                            style: GoogleFonts.poppins(
                                              fontSize: 11,
                                              color: black0000,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                Container(
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 5, vertical: 2),
                                  decoration: BoxDecoration(
                                      color: Colors.orange[100],
                                      borderRadius: BorderRadius.circular(12)),
                                  child: Text_Widget(
                                    text: "On Vacation",
                                    fontSize: 12,
                                    fontweight: FontWeight.w600,
                                    color: Colors.orange[700],
                                  ),
                                ),
                              ],
                            ),
                          ),
          
          
                        ],
                      ),
                    ),
                  ),
                  sizedBoxHT15,
                  Container(
                    padding: EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        // Common column builder to avoid repetition
                        // _buildIconColumn(
                        // iconWidget: Image.asset(
                        // 'assets/icons/stockTransfer_Icon.png',
                        // scale: 2.5,
                        // ),
                        // label: "Stock\nTransfer",
                        // ),
          
                        InkWell(
                          onTap:(){
                            print(staffJobRole+"fffffff");
                            Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) =>
                                      PhoneOrdersScreen(userPhone:staffPhoneNumber,userDesignation:staffJobRole ,
                                        userName:staffName ,userId:staffEid ,route: staffRoute,from:staffJobRole,whereFrom: '',
                                      ),
                                ));
                          },
                          child: _buildIconColumn(
          
                            iconWidget: Stack(
                              alignment: Alignment.topRight,
                              children: [
                                Center(child: Icon(Icons.phone, color: Colors.white)),
                                Positioned(
                                  right: 2,
                                  top: -2,
                                  child: Container(
                                    padding: EdgeInsets.all(3),
                                    decoration: BoxDecoration(
                                      color: Colors.red,
                                      shape: BoxShape.circle,
                                    ),
                                    child: Text(
                                      '3',
                                      style: TextStyle(color: Colors.white, fontSize: 8),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            label: "Phone\nOrders",
                          ),
                        ),
          
                        Consumer<DriverProvider>(
                            builder: (context1,driverPro,child) {
                              return InkWell(
                                onTap:(){
                                  DateTime day = DateTime.now();
                                  DateTime firstDate = DateTime(day.year, day.month, day.day);
                                  DateTime endDate = firstDate.add(const Duration(hours: 23, seconds: 59, minutes: 59));
                                  driverPro.fetchSharedToDriverPendingBuilding(firstDate,endDate, staffRoute,staffregionId);
                                  driverPro.clearSharedDataCt();
                                  Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            SalesmanAssignedDriverScreen(
                                              userId:staffEid,
                                              userPhone:staffPhoneNumber,
                                              userName: staffName, userRouteNumber: staffRoute, userRegionId:staffregionId, userJobRole: '',
                                            ),
                                      ));
          
                                },
                                child: _buildIconColumn(
                                  iconWidget: Image.asset(
                                    'assets/icons/user-switch.png',
                                    width: 24,
                                    height: 24,
                                  ),
                                  label: "Assigned",
                                ),
                              );
                            }
                        ),
          
                        InkWell(
                          onTap: () {
          
                            callNext(transferReportDriver(addedByName: '',addedById: staffEid,
                              addedByPhone: '',userRoute:staffRoute,regionId: "",), context);
                            print("idddddddddddddddd${staffEid}");
          
                          },
          
                          child: _buildIconColumn(
                            iconWidget:
                            Icon(Icons.receipt, color: Colors.white),
                            label: "Transfer\nReport",
                          ),
                        ),
                      ],
                    ),
                  ),
                  sizedBoxHT15,
                  // Consumer<DriverProvider>(
                  //     builder: (context2, value, child) {
                  //       return FutureBuilder<
                  //           Map<String, List<StockTransferClass>>>(
                  //           future:
                  //           value.getStoreOperatorAddedStockTransfer(),
                  //           builder: (context, snapshot) {
                  //             if (snapshot.connectionState ==
                  //                 ConnectionState.waiting) {
                  //               return Center(
                  //                   child: CircularProgressIndicator());
                  //             }
                  //
                  //             if (snapshot.hasError) {
                  //               return Center(child: Text("Error: ${snapshot.error}"));
                  //             }
                  //
                  //             List<StockTransferClass> allTransfers = [];
                  //
                  //             if (snapshot.hasData) {
                  //               allTransfers = [
                  //                 ...snapshot.data!['loadedOnly'] ?? [],
                  //                 ...snapshot.data!['unloadedOnly'] ?? [],
                  //                 ...snapshot.data!['loadedAndUnloaded'] ?? []
                  //               ];
                  //             }
                  //
                  //             Map<String, dynamic> netInventory =
                  //             value.calculateNetInventory(allTransfers);
                  //
                  //             Map<String, int> petBottlesMap = netInventory['petBottles'];
                  //             Map<String, int> accessoriesMap = netInventory['accessories'];
                  //
                  //             List<MapEntry<String, int>> petBottlesList =
                  //             petBottlesMap.entries.toList();
                  //             List<MapEntry<String, int>> accessoriesList =
                  //             accessoriesMap.entries.toList();
                  //             return  Column(
                  //               children: [
                  //                 Container(
                  //                   height: 108,
                  //                   width: double.infinity,
                  //                   padding: const EdgeInsets.symmetric(
                  //                       vertical: 14, horizontal: 26),
                  //                   // margin: const EdgeInsets.symmetric(
                  //                   //   horizontal: 16,
                  //                   // ),
                  //                   decoration: BoxDecoration(
                  //                       color: blue4E9E,
                  //                       borderRadius: BorderRadius.circular(17),
                  //                       image: const DecorationImage(
                  //                         image:
                  //                         AssetImage('assets/bottleStatusBG_Img.png'),
                  //                         fit: BoxFit.cover,
                  //                       )),
                  //                   child: Column(
                  //                     children: [
                  //                       FittedBox(
                  //                         child: Text_Widget(
                  //                           text: '5 Gallon Bottles ',
                  //                           color: whiteFFFF,
                  //                           fontSize: font14,
                  //                           fontweight: wt600,
                  //                         ),
                  //                       ),
                  //                       sizedBoxHT10,
                  //                       SizedBox(
                  //                         height: 50,
                  //                         child: Row(
                  //                           children: [
                  //                             Expanded(
                  //                               child: Row(
                  //                                 children: [
                  //                                   SizedBox(
                  //                                       height: 50,
                  //                                       child: const Image(
                  //                                           image: AssetImage(
                  //                                               'assets/bottleFilled_Img.png'))),
                  //                                   sizedBoxWT10,
                  //                                   Expanded(
                  //                                     child: Column(
                  //                                       mainAxisAlignment:
                  //                                       MainAxisAlignment.center,
                  //                                       crossAxisAlignment:
                  //                                       CrossAxisAlignment.start,
                  //                                       children: [
                  //                                         FittedBox(
                  //                                           child: Text_Widget(
                  //                                             text:
                  //                                             '${netInventory["filledBottles"].abs()}',
                  //                                             fontSize: font14,
                  //                                             fontweight: wt600,
                  //                                             color: whiteFFFF,
                  //                                           ),
                  //                                         ),
                  //                                         FittedBox(
                  //                                           child: Text_Widget(
                  //                                             text: "Filled",
                  //                                             fontSize: font12,
                  //                                             color: whiteFFFF,
                  //                                           ),
                  //                                         ),
                  //                                       ],
                  //                                     ),
                  //                                   ),
                  //                                 ],
                  //                               ),
                  //                             ),
                  //                             Expanded(
                  //                               child: Row(
                  //                                 children: [
                  //                                   SizedBox(
                  //                                       height: 50,
                  //                                       child: const Image(
                  //                                           image: AssetImage(
                  //                                               'assets/bottleEmpty_Img.png'))),
                  //                                   sizedBoxWT10,
                  //                                   Expanded(
                  //                                     child: Column(
                  //                                       mainAxisAlignment:
                  //                                       MainAxisAlignment.center,
                  //                                       crossAxisAlignment:
                  //                                       CrossAxisAlignment.start,
                  //                                       children: [
                  //                                         FittedBox(
                  //                                           child: Text_Widget(
                  //                                             text:
                  //                                             '${netInventory["emptyBottles"].abs()}',
                  //                                             fontSize: font14,
                  //                                             fontweight: wt600,
                  //                                             color: whiteFFFF,
                  //                                           ),
                  //                                         ),
                  //                                         FittedBox(
                  //                                           child: Text_Widget(
                  //                                             text: 'Empty',
                  //                                             fontSize: font12,
                  //                                             color: whiteFFFF,
                  //                                           ),
                  //                                         ),
                  //                                       ],
                  //                                     ),
                  //                                   ),
                  //                                 ],
                  //                               ),
                  //                             ),
                  //                             Expanded(
                  //                               child: Row(
                  //                                 children: [
                  //                                   SizedBox(
                  //                                       height: 50,
                  //                                       child: const Image(
                  //                                           image: AssetImage(
                  //                                               'assets/bottleDamage_Img.png'))),
                  //                                   sizedBoxWT10,
                  //                                   Expanded(
                  //                                     child: Column(
                  //                                       mainAxisAlignment:
                  //                                       MainAxisAlignment.center,
                  //                                       crossAxisAlignment:
                  //                                       CrossAxisAlignment.start,
                  //                                       children: [
                  //                                         FittedBox(
                  //                                           child: Text_Widget(
                  //                                             text:
                  //                                             '${value.totalDamagedCount}',
                  //                                             fontSize: font14,
                  //                                             fontweight: wt600,
                  //                                             color: whiteFFFF,
                  //                                           ),
                  //                                         ),
                  //                                         FittedBox(
                  //                                           child: Text_Widget(
                  //                                             text: 'Damaged',
                  //                                             fontSize: font12,
                  //                                             color: whiteFFFF,
                  //                                           ),
                  //                                         ),
                  //                                       ],
                  //                                     ),
                  //                                   ),
                  //                                 ],
                  //                               ),
                  //                             ),
                  //                           ],
                  //                         ),
                  //                       )
                  //                     ],
                  //                   ),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 20,
                  //                 ),
                  //                 Align(
                  //                   alignment: AlignmentDirectional.topStart,
                  //                   child: Text_Widget(
                  //                     text: 'Pet Bottles',
                  //                     fontSize: font14,
                  //                     fontweight: wt600,
                  //                   ),
                  //                 ),
                  //                 petBottlesList.isNotEmpty?
                  //
                  //                 ListView.builder(
                  //                   physics: const NeverScrollableScrollPhysics(),
                  //                   itemCount: petBottlesList.length,
                  //                   shrinkWrap: true,
                  //                   itemBuilder: (BuildContext context, int index) {
                  //                     final petBottle = petBottlesList[index];
                  //                     return Container(
                  //                       padding: const EdgeInsets.symmetric(
                  //                           vertical: 10, horizontal: 10),
                  //                       margin: EdgeInsets.symmetric(
                  //                           horizontal: 3, vertical: 8),
                  //                       width: width / 1.1,
                  //                       decoration: BoxDecoration(
                  //                         borderRadius: BorderRadius.circular(15),
                  //                         color: whiteFFFF,
                  //                       ),
                  //                       child: Row(
                  //                         children: [
                  //                           Container(
                  //                             height: 50,
                  //                             width: 50,
                  //                             margin: EdgeInsets.only(right: 10),
                  //                             padding: EdgeInsets.all(3),
                  //                             decoration: BoxDecoration(
                  //                               borderRadius: BorderRadius.circular(10),
                  //                               boxShadow: const [
                  //                                 BoxShadow(
                  //                                   color: grey0D0D,
                  //                                   blurRadius: 1,
                  //                                   spreadRadius: 1,
                  //                                 ),
                  //                               ],
                  //                               color: whiteFFFF,
                  //                             ),
                  //                             child: Image.asset(PetBottlesImages[index],
                  //                                 scale: scales[index]),
                  //                           ),
                  //                           Text_Widget(
                  //                             text: petBottle.key,
                  //                             fontSize: font14,
                  //                           ),
                  //                           const Spacer(),
                  //                           Text_Widget(
                  //                             text: '${petBottle.value.abs()}',
                  //                             fontSize: font16,
                  //                             fontweight: wt600,
                  //                           ),
                  //                         ],
                  //                       ),
                  //                     );
                  //                   },
                  //                 ):
                  //                 Center(child: Text("No PetBottles Found"),),
                  //                 Align(
                  //                   alignment: AlignmentDirectional.topStart,
                  //                   child: Text_Widget(
                  //                     text: 'Accessories',
                  //                     fontSize: font14,
                  //                     fontweight: wt600,
                  //                   ),
                  //                 ),
                  //                 SizedBox(
                  //                   height: 13,
                  //                 ),
                  //                 accessoriesList.isNotEmpty?
                  //                 ListView.builder(
                  //                   physics: NeverScrollableScrollPhysics(),
                  //                   itemCount: accessoriesList.length,
                  //                   shrinkWrap: true,
                  //                   itemBuilder: (BuildContext context, int index) {
                  //                     final accessory = accessoriesList[index];
                  //                     return Container(
                  //                       padding: const EdgeInsets.symmetric(
                  //                           vertical: 10, horizontal: 10),
                  //                       margin: EdgeInsets.symmetric(
                  //                           horizontal: 3, vertical: 8),
                  //                       width: width / 1.1,
                  //                       decoration: BoxDecoration(
                  //                         borderRadius: BorderRadius.circular(15),
                  //                         color: whiteFFFF,
                  //                       ),
                  //                       child: Row(
                  //                         children: [
                  //                           Container(
                  //                             height: height / 19,
                  //                             width: 50,
                  //                             margin: EdgeInsets.only(right: 10),
                  //                             padding: EdgeInsets.all(6),
                  //                             decoration: BoxDecoration(
                  //                               borderRadius: BorderRadius.circular(10),
                  //                               boxShadow: const [
                  //                                 BoxShadow(
                  //                                   color: grey0D0D,
                  //                                   blurRadius: 1,
                  //                                   spreadRadius: 1,
                  //                                 ),
                  //                               ],
                  //                               color: whiteFFFF,
                  //                             ),
                  //                             child: Image(
                  //                               image:
                  //                               AssetImage(PetBottlesImages[index]),
                  //                             ),
                  //                           ),
                  //                           Text_Widget(
                  //                             text: accessory.key,
                  //                             fontSize: font14,
                  //                           ),
                  //                           const Spacer(),
                  //                           Text_Widget(
                  //                             text: '${accessory.value.abs()}',
                  //                             fontSize: font16,
                  //                             fontweight: wt600,
                  //                           ),
                  //                         ],
                  //                       ),
                  //                     );
                  //                   },
                  //                 ):
                  //                 Center(child:Text("No accessories found")),
                  //               ],
                  //             );
                  //           }
                  //       );
                  //     }
                  // ),
                ],
              ),
            ),
          ),
        ));
  }
}
Widget _buildIconColumn({required Widget iconWidget, required String label}) {
  return Column(
    children: [
      Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: Colors.blue,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Center(child: iconWidget),
      ),
      SizedBox(height: 5),
      Text(
        label,
        textAlign: TextAlign.center,
        style: TextStyle(fontSize: 10, color: Colors.black),
      ),
    ],
  );
}
