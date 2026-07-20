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
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/dropDownButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../Salesman/controllers/salesManProvider.dart';
import '../../../../Store Operator/modals/class.dart';
import '../../../controllers/salesManager/salesManagerMainProvider.dart';
import '../../Routes/homeScreen/StatisticsView/salesManagerDriverAssigned.dart';
import '../../Routes/homeScreen/transferReportForDriver.dart';
import '../../salesExecutiveScreen/phone_orders_screen.dart';
import 'driverInventory.dart';
import 'driver_phone_order.dart';

class Driverview extends StatelessWidget {
  final String addedById;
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
  final String staffRouteId;
  final String staffId;

  Driverview({super.key,
  required this.addedById,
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
  required this.staffRouteId,
  required this.staffId,
  });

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
    final pro = Provider.of<SalesManagerMainProvider>(context, listen: false);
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
                                        Expanded(
                                          child: Text_Widget(
                                            text: staffName,
                                            fontSize: 14,
                                            fontweight: FontWeight.w500,
                                            color: black1111,
          
                                          ),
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
                                Flexible(
                                  child: Container(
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
                                        Expanded(
                                          child: SingleChildScrollView(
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
                                        ),
                                        InkWell(
                                          onTap: ()  {

                                            showDialog(
                                              context: context,
                                              builder: (_) => _buildDriverRouteChangeDialog(
                                                context,
                                                staffId,
                                                staffregionId,
                                              ),
                                            );
                                          },
                                          child: Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                                            decoration: BoxDecoration(
                                              color: blue2C3F,
                                              borderRadius: BorderRadius.circular(18),
                                            ),
                                            child: const Text_Widget(
                                              text: "Change",
                                              fontSize: 11,
                                              fontweight: FontWeight.w500,
                                              color: Colors.white,
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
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
                  Column(
                    children: [
                      Container(
                        padding: EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(13),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceAround,
                          children: [

                            Consumer2<SalesManagerMainProvider,SalesManProvider>(
                                builder: (context, provider,salesmanPro ,child) {
                                  return InkWell(
                                    onTap:() async {
                                      provider.clearPhoneOrderCount();
                                      await provider.fetchPhoneOrdersForSalesMan(staffRoute,'PENDING',staffId);
                                      await provider.markOrdersAsViewedForSm(addedById);
          
                                      print(provider.filterSaleManagerPhoneOrdersList.length);
                                      Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                PhoneOrdersScreen(userPhone:staffPhoneNumber,userDesignation:staffJobRole ,
                                                  userName:staffName ,userId:staffId,route:staffRoute,from:'Salesman',whereFrom: 'Salesman',
                                                ),
                                          ));
          
          
          
                                    },
                                    child: _buildIconColumn(
          
                                      iconWidget: Stack(
                                        alignment: Alignment.topRight,
                                        children: [
                                          const Center(child: Icon(Icons.phone, color: Colors.white)),
                                          Consumer<SalesManProvider>(
                                              builder: (context12,salesManPro,child) {
          
                                                return StreamBuilder<int>(
                                                    stream: salesManPro.getNotViewedPendingOrdersStreamSalesMan(staffRoute,staffregionId,addedById),
                                                    initialData: 0,
                                                    builder: (context, snapshot) {
                                                      int notViewedCount = snapshot.data ?? 0;
                                                      return notViewedCount>0?
                                                      Positioned(
                                                        right: 2,
                                                        top: -2,
                                                        child: Container(
                                                          padding: const EdgeInsets.all(3),
                                                          decoration: const BoxDecoration(
                                                            color: Colors.red,
                                                            shape: BoxShape.circle,
                                                          ),
                                                          child: Text(
                                                            notViewedCount.toString(),
                                                            style: const TextStyle(color: Colors.white, fontSize: 8),
                                                          ),
                                                        ),
                                                      ):const SizedBox.shrink();
                                                    }
                                                );
                                              }
                                          ),
          
                                        ],
                                      ),
                                      label: "Phone\nOrders",
                                    ),
                                  );
                                }
                            ),
          
                            Consumer<DriverProvider>(
                                builder: (context1,driverPro,child) {
                                  return InkWell(
                                    onTap:(){
                                      print(staffEid+"Dddddddddddd");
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
                                                  userName: staffName, userRouteNumber: staffRoute, userRegionId: staffregionId, userJobRole: '',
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
                                print("staffRouteId: $staffRouteId");
                                print("staffName: $staffName");
                                callNext(transferReportDriver(addedByName: '',addedById: staffEid,
                                  addedByPhone: '',userRoute:staffRoute,regionId:staffregionId,routeId: staffRouteId,staffId: staffId,), context);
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
                      sizedBoxHT10,
                      Consumer<DriverProvider>(
                          builder: (context12, driverPro, child) {
                            if (driverPro.istockLoading) {
                              return const CircularProgressIndicator();
                            }
          
                            if (driverPro.driverCurrentStatus == "NO_DATA" ||
                                driverPro.driverCurrentStatus == null) {
                              return const Text("No Stock available");
                            }
                            return Column(
                              crossAxisAlignment:
                              CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT5,
                                Container(
                                  padding: EdgeInsets.symmetric(vertical: 15),
                                  decoration: BoxDecoration(
                                      color: whiteFFFF,
                                      borderRadius: BorderRadius.circular(8)),
                                  child: Column(
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Text_Widget(
                                            text: " Daily Closing Status: ",
                                            fontSize: 15,
                                            color: grey5454,
                                          ),
                                          Text_Widget(
                                            text: pro.dailyClosingStatus,
                                            // text: "Pending",
                                            fontSize: 14,
                                            color: pro.dailyClosingStatus == "CLOSED"
                                                ? red30000
                                                : orange9500,
                                          )
                                        ],
                                      ),
                                      sizedBoxHT5,
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Text_Widget(
                                            text: "Accounts Status: ",
                                            fontSize: 15,
                                            color: grey5454,
                                          ),
                                          Text_Widget(
                                            text: pro.accountClosingStatus,//ss
                                            // text: "Pending",
                                            fontSize: 14,
                                            color: pro.accountClosingStatus == "CLOSED"
                                                ? red30000
                                                : orange9500,
                                          )
                                        ],
                                      ),
          
                                    ],
                                  ),
                                ),
                                sizedBoxHT5,
                                Container(
                                  height: 108,
                                  width: double.infinity,
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 14, horizontal: 26),
                                  // margin: const EdgeInsets.symmetric(
                                  //   horizontal: 16,
                                  // ),
                                  decoration: BoxDecoration(
                                      color: blue4E9E,
                                      borderRadius: BorderRadius.circular(17),
                                      image: const DecorationImage(
                                        image:
                                        AssetImage('assets/bottleStatusBG_Img.png'),
                                        fit: BoxFit.cover,
                                      )),
                                  child: Column(
                                    children: [
                                      FittedBox(
                                        child: Text_Widget(
                                          text: '5 Gallon Bottles ',
                                          color: whiteFFFF,
                                          fontSize: font14,
                                          fontweight: wt600,
                                        ),
                                      ),
                                      sizedBoxHT10,
                                      SizedBox(
                                        height: 50,
                                        child: Row(
                                          children: [
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  const SizedBox(
                                                      height: 50,
                                                      child: Image(
                                                          image: AssetImage(
                                                              'assets/bottleFilled_Img.png'))),
                                                  sizedBoxWT10,
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        driverPro.istockLoading?
                                                        Text("Loading...",style: TextStyle(color: Colors.white,fontSize: 12),) :
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text: '${driverPro.driverCurrentStatus!.filledFiveGallonStock}',
                                                            fontSize: font14,
                                                            fontweight: wt600,
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text: "Filled",
                                                            fontSize: font12,
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  const SizedBox(
                                                      height: 50,
                                                      child: Image(
                                                          image: AssetImage(
                                                              'assets/bottleEmpty_Img.png'))),
                                                  sizedBoxWT10,
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        driverPro.istockLoading?
                                                        Text("Loading...",style: TextStyle(color: Colors.white,fontSize: 12),) :
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text: '${driverPro.driverCurrentStatus!.emptyFiveGallonStock}',
                                                            fontSize: font14,
                                                            fontweight: wt600,
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text: 'Empty',
                                                            fontSize: font12,
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  const SizedBox(
                                                      height: 50,
                                                      child: Image(
                                                          image: AssetImage(
                                                              'assets/bottleDamage_Img.png'))),
                                                  sizedBoxWT10,
                                                  Expanded(
                                                    child: Column(
                                                      mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                      crossAxisAlignment:
                                                      CrossAxisAlignment.start,
                                                      children: [
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text:
                                                            '${driverPro.totalDamagedCountHome}',
                                                            fontSize: font14,
                                                            fontweight: wt600,
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                        FittedBox(
                                                          child: Text_Widget(
                                                            text: 'Damaged',
                                                            fontSize: font12,
                                                            color: whiteFFFF,
                                                          ),
                                                        ),
                                                      ],
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            ),
                                          ],
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
          
                                Text_Widget(
                                  text: 'Pet Bottles',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: driverPro.driverCurrentStatus!.petBottles.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                    final petBottle = driverPro.driverCurrentStatus!.petBottles[index];
                                    final base64Str = petBottle.productImageBase64.split(',').last;
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 3, vertical: 8),
                                      width: width / 1.1,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 40,
                                            width: 40,
                                            margin: const EdgeInsets.only(right: 10),
                                            padding: const EdgeInsets.all(3),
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
                                            child:
                                            Image.network(petBottle.productImage,scale: 3,
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                              // scale: scales[index]
                                            ),
                                          ),
                                          Text_Widget(
                                            text: petBottle.name,
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          driverPro.istockLoading?
                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
                                          Text_Widget(
                                            text: '${petBottle.stock}',
                                            fontSize: font16,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                Text_Widget(
                                  text: 'Accessories',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                                const SizedBox(
                                  height: 13,
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: driverPro.driverCurrentStatus!.accessories.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                    final accessory = driverPro.driverCurrentStatus!.accessories[index];
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 3, vertical: 8),
                                      width: width / 1.1,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height:40,
                                            width: 40,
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
                                            child: Image(
                                              image:
                                              NetworkImage(accessory.productImage,),
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          Text_Widget(
                                            text: accessory.name,
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          driverPro.istockLoading?
                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
                                          Text_Widget(
                                            text: '${accessory.stock}',
                                            fontSize: font16,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
                                Text_Widget(
                                  text: 'Others',
                                  fontSize: font14,
                                  fontweight: wt600,
                                ),
                                const SizedBox(
                                  height: 13,
                                ),
                                ListView.builder(
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: driverPro.driverCurrentStatus!.others.length,
                                  shrinkWrap: true,
                                  itemBuilder: (BuildContext context, int index) {
                                    final otherItem = driverPro.driverCurrentStatus!.others[index];
                                    return Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 10, horizontal: 10),
                                      margin: const EdgeInsets.symmetric(
                                          horizontal: 3, vertical: 8),
                                      width: width / 1.1,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(15),
                                        color: whiteFFFF,
                                      ),
                                      child: Row(
                                        children: [
                                          Container(
                                            height: 40,
                                            width: 40,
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
                                            child:  Image(
                                              image:
                                              NetworkImage(otherItem.productImage,),
                                              errorBuilder: (context, error, stackTrace) {
                                                return Container(
                                                  color: Colors.grey[200],
                                                  child: const Icon(
                                                    Icons.broken_image_outlined,
                                                    color: Colors.grey,
                                                    size: 32,
                                                  ),
                                                );
                                              },
                                            ),
                                          ),
                                          Text_Widget(
                                            text: otherItem.name,
                                            fontSize: font14,
                                          ),
                                          const Spacer(),
                                          driverPro.istockLoading?
                                          Text("Loading...",style: TextStyle(color: Colors.black,fontSize: 13),) :
                                          Text_Widget(
                                            text: '${otherItem.stock}',
                                            fontSize: font16,
                                            fontweight: wt600,
                                          ),
                                        ],
                                      ),
                                    );
                                  },
                                ),
                                sizedBoxHT25,
          
          
                              ],
                            );
                          }
                      ),
                    ],
                  ),
          
          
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
Widget _buildDriverRouteChangeDialog(
    BuildContext context, String id, String region) {
  return AlertDialog(
    backgroundColor: whiteF4F4,
    insetPadding: const EdgeInsets.symmetric(horizontal: 10),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.circular(15),
    ),
    content: Container(
      width: 400,
      padding: const EdgeInsets.symmetric(vertical: 1),
      child: Consumer<SalesManagerMainProvider>(
          builder: (context58, value, child) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CustomDropDownButton(
                  items: value.routeNumberChange,
                  initialValue:
                  value.changeroutes.isNotEmpty ? value.changeroutes : null,
                  onChanged: (selected) {
                    if (selected != null) {
                      print("Route Selected: $selected");
                      value.setChangeRoutes(selected);
                    }
                  },
                  label: 'Select Route',
                  title: 'Change to',
                  textColor: black1111,
                ),
                sizedBoxHT10,

                Row(
                  children: [
                    Expanded(
                      child: SecondaryButton_Widget(
                        text: 'Cancel',
                        onPressed: () {
                          back(context);
                        },
                      ),
                    ),
                    sizedBoxWT5,
                    Expanded(
                      child: PrimaryButton_Widget(
                        text: 'Confirm',
                        onPressed: () async {
                          showDialog(
                              context: context,
                              builder: (_) =>
                              const Center(child: CircularProgressIndicator()));
                          await value.updateStaffRoute(staffId: id);
                          back(context);
                          back(context);

                          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
                              backgroundColor: Colors.green,
                              content: Text('Route updated')));
                        },
                      ),
                    )
                  ],
                ),
              ],
            );
          }),
    ),
  );
}