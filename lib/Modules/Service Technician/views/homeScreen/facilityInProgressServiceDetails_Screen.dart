import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/customerDetailScreenController.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../Widgets/serviceTech_Alertwidget_Screen.dart';
import '../../controllers/serviceTech_Provider.dart';
import 'package:dotted_border/dotted_border.dart';

class FacilityInProgressServiceDetailsScreen extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  final ServiceRequestSalesMan request;
  FacilityInProgressServiceDetailsScreen(
      {super.key,
      required this.userName,
      required this.userId,
      required this.userRouteNumber,
      required this.userRegion,
      required this.userPhone,
      required this.userDesignation,
      required this.userRegionId,
      required this.userPhoto,
      required this.request});

  @override
  Widget build(BuildContext context) {
    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }

    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
        backgroundColor: whiteF4F4,
        appBar: Appbar_Widget(
          title: "Service  Details",
          fontSize: 16,
          fontWeight: wt500,
          onBackPressed: () {
            Navigator.pop(context);
          },
        ),
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 100,
            ),
            child: Column(
              children: [
                Consumer<ServiceTechProvider>(
                    builder: (context, provider, child) {
                  return InkWell(
                    onTap: () {
                      provider.toggle(0);
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 16, vertical: 16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                          color: whiteFFFF),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/images/user 2.png",
                                scale: 1.9,
                              ),
                              const SizedBox(
                                width: 5,
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: request.customerName,
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: black1111,
                                  ),
                                  Text_Widget(
                                    text: request.customerPhone,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 10, vertical: 6),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(20),
                                        color: blueDBF3),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Image.asset(
                                          "assets/images/user.png",
                                          scale: 5,
                                          color: blue2C3F,
                                        ),
                                        const SizedBox(
                                          width: 3,
                                        ),
                                        Text_Widget(
                                          text: request.customerType,
                                          fontSize: 10,
                                          fontweight: FontWeight.w400,
                                          color: blue2C3F,
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              )
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                width: width / 2.5,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 11),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteF4F4),
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                      text: "Customer Status",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                    Text_Widget(
                                      text: "Active",
                                      fontSize: 16,
                                      fontweight: FontWeight.w700,
                                      color: green35CB,
                                    ),
                                    Text_Widget(
                                      text: "",
                                      fontSize: 10,
                                      fontweight: FontWeight.w700,
                                      color: green35CB,
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                width: width / 2.5,
                                padding:
                                    const EdgeInsets.symmetric(vertical: 11),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: whiteF4F4),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    const Text_Widget(
                                      text: "Weekly Average \n Consumption",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                    Consumer<CustomerDetailsProvider>(builder:
                                        (context32, customerPro, child) {
                                      return Text_Widget(
                                        text: customerPro.weeklyAverage
                                            .toStringAsFixed(2),
                                        fontSize: 16,
                                        fontweight: FontWeight.w700,
                                        color: blue008E,
                                      );
                                    }),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          if (provider.isExpanded(0))
                            Column(
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    // InkWell(
                                    //   onTap: () {},
                                    //   child: Image.asset(
                                    //     "assets/mapButton.png",
                                    //     scale: 2.6,
                                    //   ),
                                    // ),
                                    // sizedBoxWT20,
                                    InkWell(
                                      onTap: () {
                                        whatsappLaunch(
                                            number: request.whatsappnum,
                                            message: '');
                                        print('whatapp Button clicked');
                                      },
                                      child: Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.7,
                                      ),
                                    ),
                                    sizedBoxWT20,
                                    Consumer<ServiceTechProvider>(
                                        builder: (context1, value1, child) {
                                      return InkWell(
                                        onTap: () {
                                          launchUrl(Uri.parse(
                                              "tel://${request.customerPhone}"));

                                          print('call Button clicked');
                                        },
                                        child: Image.asset(
                                          'assets/callButton.png',
                                          scale: 2.6,
                                        ),
                                      );
                                    }),
                                  ],
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                              ],
                            ),
                          const Text_Widget(
                            text: "Building Name",
                            fontSize: 12,
                            fontweight: FontWeight.w400,
                            color: grey9B9B,
                          ),
                          const SizedBox(
                            height: 3,
                          ),
                          Text_Widget(
                            text: request.buildingname,
                            fontSize: 14,
                            fontweight: FontWeight.w400,
                            color: black1111,
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Region",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Text_Widget(
                                    text: request.region,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text_Widget(
                                    text: "Route ",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text_Widget(
                                    text: request.routeno,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text_Widget(
                                    text: "Floor ",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text_Widget(
                                    text: request.floorno,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text_Widget(
                                    text: "Room Number",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  Text_Widget(
                                    text: request.roomNo,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                            ],
                          ),
                          const SizedBox(
                            height: 16,
                          ),
                          if (provider.isExpanded(0))
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        SizedBox(
                                          width: width / 2.5,
                                          child: const Text_Widget(
                                            text: "Service Day",
                                            fontSize: 12,
                                            fontweight: FontWeight.w400,
                                            color: grey9B9B,
                                          ),
                                        ),
                                        const SizedBox(
                                          height: 3,
                                        ),
                                        const Text_Widget(
                                          text: "Wednessday",
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                    if (provider.isExpanded(0))
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: "Customer ID",
                                            fontSize: 12,
                                            fontweight: FontWeight.w400,
                                            color: grey9B9B,
                                          ),
                                          SizedBox(
                                            height: 3,
                                          ),
                                          Text_Widget(
                                            text: request.customerId,
                                            fontSize: 14,
                                            fontweight: FontWeight.w400,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                    const SizedBox()
                                  ],
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                const Text_Widget(
                                  text: "WhatsApp Number",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: request.whatsappnum,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                const Text_Widget(
                                  text: "Email ID",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: request.email,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                const Text_Widget(
                                  text: "Location",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: request.location,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                const Text_Widget(
                                  text: "Street Name",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: request.street,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                const Text_Widget(
                                  text: "Main Road",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                Text_Widget(
                                  text: request.mainroad,
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Column(
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text_Widget(
                                          text: "salesman",
                                          fontSize: 12,
                                          fontweight: FontWeight.w400,
                                          color: grey9B9B,
                                        ),
                                        SizedBox(
                                          height: 3,
                                        ),
                                        Text_Widget(
                                          text: request.salesmanName,
                                          fontSize: 14,
                                          fontweight: FontWeight.w400,
                                          color: black1111,
                                        ),
                                      ],
                                    ),
                                    if (provider.isExpanded(0))
                                      Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text_Widget(
                                            text: "Sales Executive",
                                            fontSize: 12,
                                            fontweight: FontWeight.w400,
                                            color: grey9B9B,
                                          ),
                                          SizedBox(
                                            height: 3,
                                          ),
                                          Text_Widget(
                                            text: request.salesexeutiveName,
                                            fontSize: 14,
                                            fontweight: FontWeight.w400,
                                            color: black1111,
                                          ),
                                        ],
                                      ),
                                  ],
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                              ],
                            ),
                          provider.isExpanded(0)
                              ? InkWell(
                                  onTap: () {
                                    provider.toggle(0);
                                  },
                                  child: Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 7),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: whiteF4F4,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/images/foldIcon.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        const Text_Widget(
                                          text: "View Less",
                                          fontSize: 16,
                                          fontweight: FontWeight.w400,
                                          color: blue2C3F,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              : InkWell(
                                  onTap: () {
                                    provider.toggle(0);
                                  },
                                  child: Container(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 7),
                                    decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: whiteF4F4,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        Image.asset(
                                          "assets/images/foldIcon.png",
                                          scale: 4,
                                        ),
                                        const SizedBox(
                                          width: 5,
                                        ),
                                        const Text_Widget(
                                          text: "View More",
                                          fontSize: 16,
                                          fontweight: FontWeight.w400,
                                          color: blue2C3F,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                        ],
                      ),
                    ),
                  );
                }),
                const SizedBox(
                  height: 16,
                ),
                Container(
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 8, vertical: 8),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Expanded(
                              child: Text_Widget(
                                text: request.serialNumber,
                                textOverflow: TextOverflow.ellipsis,
                                maxLine: 2,
                                fontSize: font16,
                                color: blue2C3F,
                                fontweight: wt600,
                              ),
                            ),
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 13, vertical: 6),
                              decoration: BoxDecoration(
                                color: orange9501.withOpacity(0.06),
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  const Text_Widget(
                                      text: "In Progress",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: yellowF395),
                                  sizedBoxWT3,
                                  Image.asset(
                                    "assets/images/loading.png",
                                    scale: 3.5,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              height: 100,
                              width: 100,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(19),
                                image: DecorationImage(
                                  image: request.serviceProductImage != null
                                      ? MemoryImage(
                                          request.serviceProductImage!)
                                      : const AssetImage(
                                              'assets/images/cooler.jpg')
                                          as ImageProvider,
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: request.complaintTitle,
                                    color: blue8ED0,
                                    fontweight: FontWeight.w600,
                                    fontSize: 16,
                                  ),
                                  Text_Widget(
                                    text: request.customerType,
                                    color: Colors.black,
                                    fontweight: FontWeight.w500,
                                    fontSize: 10,
                                  ),
                                  const SizedBox(height: 4),
                                  Text_Widget(
                                    text: request.complaintDetails,
                                    fontSize: 12,
                                    fontweight: wt400,
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    formatDate(request.createdDate),
                                    style: const TextStyle(
                                        color: Colors.grey, fontSize: 12),
                                  ),
                                  const SizedBox(height: 4),
                                  Consumer<ServiceTechProvider>(
                                    builder: (context, serTech, _) {
                                      if (serTech.fetchedSaleDate == null)
                                        return const SizedBox.shrink();
                                      return Text(
                                        'Purchased on : ${DateFormat('dd-MM-yyyy').format(serTech.fetchedSaleDate!)}',
                                        style: const TextStyle(
                                            color: Colors.grey, fontSize: 11),
                                      );
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(42),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          padding: const EdgeInsets.symmetric(
                              vertical: 7, horizontal: 13),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text_Widget(
                                          text: request.customerName,
                                          color: black0000,
                                          fontweight: wt400,
                                          fontSize: font10),
                                      sizedBoxHT3,
                                      Text_Widget(
                                        text: request.customerPhone,
                                        fontweight: wt400,
                                        fontSize: font10,
                                        color: grey5A5A,
                                      ),
                                    ],
                                  ),
                                  Consumer<ServiceTechProvider>(
                                      builder: (context1, value1, child) {
                                    return Expanded(
                                      child: Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.end,
                                        children: [
                                          InkWell(
                                            onTap: () {
                                              print('whatapp Button clicked');
                                              whatsappLaunch(
                                                  number: request.whatsappnum,
                                                  message: '');
                                            },
                                            child: Image.asset(
                                              'assets/whatsAppButton.png',
                                              scale: 2.50,
                                            ),
                                          ),
                                          sizedBoxWT10,
                                          InkWell(
                                            onTap: () {
                                              launchUrl(Uri.parse(
                                                  "tel://${request.customerPhone}"));

                                              print('call Button clicked');
                                            },
                                            child: Image.asset(
                                              'assets/callButton.png',
                                              scale: 2.30,
                                            ),
                                          ),
                                        ],
                                      ),
                                    );
                                  }),
                                ],
                              ),
                              sizedBoxHT3,
                              Row(
                                mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  // SizedBox(
                                  //   width:width/5,
                                  //   child: Text_Widget(
                                  //     text: request.buildingno,
                                  //     fontweight: wt400,
                                  //     fontSize: font10,
                                  //     color: grey5A5A,
                                  //   ),
                                  // ),

                                  SizedBox(
                                    width: width / 2,
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/location.png",
                                              scale: 4.5,
                                              color: grey5454,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: request.region,
                                              fontweight: wt400,
                                              fontSize: font10,
                                              color: grey5454,
                                            ),
                                          ],
                                        ),

                                        Row(
                                          children: [
                                            Image.asset(
                                              "assets/images/routeimg.png",
                                              scale: 4.5,
                                              color: grey5454,
                                            ),
                                            const SizedBox(
                                              width: 2,
                                            ),
                                            Text_Widget(
                                              text: request.routeno,
                                              fontweight: wt400,
                                              fontSize: font10,
                                              color: grey5454,
                                            ),
                                          ],
                                        ),
                                        // Row(
                                        //   children: [
                                        //     Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                        //     const SizedBox(width: 2,),
                                        //     Text_Widget(
                                        //       text: 'Rahman Ali',
                                        //       fontweight: wt400,
                                        //       fontSize: font10,
                                        //       color: grey5454,
                                        //     ),
                                        //
                                        //   ],
                                        // ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      ),
                      sizedBoxHT10,
                    ],
                  ),
                ),
                const SizedBox(
                  height: 10,
                ),
                Consumer<ServiceTechProvider>(
                  builder: (context, serTech, _) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: serTech.selectedSpareParts.isNotEmpty ||
                                  serTech.isSparePartsOpen
                              ? null
                              : () => serTech.toggleMarkDamage(),
                          child: Opacity(
                            opacity: serTech.selectedSpareParts.isNotEmpty ||
                                    serTech.isSparePartsOpen
                                ? 0.4
                                : 1.0,
                            child: Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                  vertical: 12, horizontal: 16),
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12),
                                color: blue2C3F,
                                border: Border.all(
                                  color: Colors.transparent,
                                  width: 1,
                                ),
                              ),
                              child: const Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Text_Widget(
                                    text: "Mark Damage",
                                    fontSize: 14,
                                    fontweight: FontWeight.w500,
                                    color: whiteFFFF,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (serTech.isDamageMarked) ...[
                          const SizedBox(height: 12),
                          const Padding(
                            padding: EdgeInsets.only(left: 2, bottom: 6),
                            child: Text_Widget(
                              text: "Damage Reason",
                              fontSize: 14,
                              fontweight: FontWeight.w400,
                              color: grey9B9B,
                            ),
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: greyEBEB,
                            ),
                            child: TextFormField(
                              controller: serTech.damageReasonController,
                              maxLines: 3,
                              decoration: InputDecoration(
                                hintText: "Describe the damage...",
                                hintStyle: GoogleFonts.poppins(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 14,
                                  color: grey9B9B,
                                ),
                                contentPadding: const EdgeInsets.all(12),
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                      color: Colors.transparent),
                                ),
                                enabledBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide: const BorderSide(
                                      color: Colors.transparent),
                                ),
                                focusedBorder: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(12),
                                  borderSide:
                                      BorderSide(color: Colors.red.shade200),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ],
                    );
                  },
                ),
                sizedBoxHT10,
                Consumer<ServiceTechProvider>(builder: (context, serTech, _) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // ── Selected chips with qty ──
                      if (serTech.selectedSpareParts.isNotEmpty) ...[
                        Wrap(
                          spacing: 6,
                          runSpacing: 6,
                          children: serTech.selectedSpareParts.map((entry) {
                            final part = entry.key;
                            final qty = entry.value;
                            return Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 10, vertical: 6),
                              decoration: BoxDecoration(
                                color: blue2C3F,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    '${part.productName} x$qty',
                                    style: const TextStyle(
                                      fontSize: 12,
                                      fontWeight: FontWeight.w500,
                                      color: whiteFFFF,
                                    ),
                                  ),
                                  const SizedBox(width: 6),
                                  GestureDetector(
                                    onTap: () => serTech.removeSparePart(part),
                                    child: const Icon(
                                      Icons.close,
                                      size: 14,
                                      color: whiteFFFF,
                                    ),
                                  ),
                                ],
                              ),
                            );
                          }).toList(),
                        ),
                        const SizedBox(height: 8),
                      ],

                      // ── Dropdown button ──
                      InkWell(
                        onTap: serTech.isDamageMarked
                            ? null
                            : () => serTech.toggleSparePartsDropdown(context),
                        child: Opacity(
                          opacity: serTech.isDamageMarked ? 0.4 : 1.0,
                          child: Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(
                                vertical: 12, horizontal: 16),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              color: blue2C3F,
                              border: Border.all(
                                  color: Colors.transparent, width: 1),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  serTech.selectedSpareParts.isEmpty
                                      ? "Spare Parts"
                                      : "${serTech.selectedSpareParts.length} selected",
                                  style: const TextStyle(
                                    fontSize: 14,
                                    fontWeight: FontWeight.w500,
                                    color: whiteFFFF,
                                  ),
                                ),
                                AnimatedRotation(
                                  turns: serTech.isSparePartsOpen ? 0.5 : 0,
                                  duration: const Duration(milliseconds: 250),
                                  child: const Icon(
                                    Icons.keyboard_arrow_down,
                                    color: whiteFFFF,
                                    size: 20,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),

                      // ── Dropdown list ──
                      if (serTech.isSparePartsOpen) ...[
                        const SizedBox(height: 6),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            color: greyEBEB,
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.06),
                                blurRadius: 8,
                                offset: const Offset(0, 4),
                              ),
                            ],
                          ),
                          child: serTech.isLoadingSpares
                              ? const Padding(
                                  padding: EdgeInsets.all(20),
                                  child: Center(
                                    child: SizedBox(
                                      width: 22,
                                      height: 22,
                                      child: CircularProgressIndicator(
                                          strokeWidth: 2),
                                    ),
                                  ),
                                )
                              : serTech.sparePartsList.isEmpty
                                  ? Padding(
                                      padding: const EdgeInsets.all(16),
                                      child: Text(
                                        "No spare parts found.",
                                        style: GoogleFonts.poppins(
                                            fontSize: 13, color: grey9B9B),
                                      ),
                                    )
                                  : ClipRRect(
                                      borderRadius: BorderRadius.circular(12),
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                            maxHeight: 250),
                                        child: ListView.separated(
                                          shrinkWrap: true,
                                          padding: const EdgeInsets.symmetric(
                                              vertical: 6),
                                          itemCount:
                                              serTech.sparePartsList.length,
                                          separatorBuilder: (_, __) => Divider(
                                            height: 1,
                                            color: Colors.grey.shade300,
                                            indent: 12,
                                            endIndent: 12,
                                          ),
                                          itemBuilder: (context, index) {
                                            final product =
                                                serTech.sparePartsList[index];
                                            final qty =
                                                serTech.selectedSparePartsQty[
                                                        product.productId] ??
                                                    0;
                                            final isOutOfStock =
                                                product.stock <= 0;

                                            return Opacity(
                                              opacity:
                                                  isOutOfStock ? 0.45 : 1.0,
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 10,
                                                        horizontal: 14),
                                                color: qty > 0
                                                    ? blue2C3F.withOpacity(0.08)
                                                    : Colors.transparent,
                                                child: Row(
                                                  children: [
                                                    // ── Product name ──
                                                    Expanded(
                                                      child: Column(
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Text(
                                                            product.productName,
                                                            style: GoogleFonts
                                                                .poppins(
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w500,
                                                              color: isOutOfStock
                                                                  ? grey9B9B
                                                                  : const Color(
                                                                      0xFF2C2C2C),
                                                            ),
                                                          ),
                                                          if (product
                                                              .productDescription
                                                              .isNotEmpty)
                                                            Text(
                                                              product
                                                                  .productDescription,
                                                              style: GoogleFonts
                                                                  .poppins(
                                                                      fontSize:
                                                                          11,
                                                                      color:
                                                                          grey9B9B),
                                                              maxLines: 1,
                                                              overflow:
                                                                  TextOverflow
                                                                      .ellipsis,
                                                            ),
                                                        ],
                                                      ),
                                                    ),

                                                    // ── + / - counter (no checkbox) ──
                                                    Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        // Decrement button
                                                        GestureDetector(
                                                          onTap: qty == 0
                                                              ? null
                                                              : () => serTech
                                                                  .decrementSparePart(
                                                                      product),
                                                          child: Container(
                                                            width: 28,
                                                            height: 28,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: qty > 0
                                                                  ? blueCEF3
                                                                  : Colors.grey
                                                                      .shade300,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6),
                                                            ),
                                                            child: Icon(
                                                              Icons.remove,
                                                              size: 14,
                                                              color: qty > 0
                                                                  ? whiteFFFF
                                                                  : grey9B9B,
                                                            ),
                                                          ),
                                                        ),

                                                        // Qty number
                                                        SizedBox(
                                                          width: 32,
                                                          child: Text(
                                                            '$qty',
                                                            textAlign: TextAlign
                                                                .center,
                                                            style: GoogleFonts
                                                                .poppins(
                                                              fontSize: 13,
                                                              fontWeight:
                                                                  FontWeight
                                                                      .w600,
                                                              color: const Color(
                                                                  0xFF2C2C2C),
                                                            ),
                                                          ),
                                                        ),

                                                        // Increment button
                                                        GestureDetector(
                                                          onTap: isOutOfStock
                                                              ? null
                                                              : () => serTech
                                                                  .incrementSparePart(
                                                                      context,
                                                                      product),
                                                          child: Container(
                                                            width: 28,
                                                            height: 28,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: isOutOfStock
                                                                  ? Colors.grey
                                                                      .shade300
                                                                  : blueCEF3,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          6),
                                                            ),
                                                            child: Icon(
                                                              Icons.add,
                                                              size: 14,
                                                              color: isOutOfStock
                                                                  ? grey9B9B
                                                                  : whiteFFFF,
                                                            ),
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
                                      ),
                                    ),
                        ),
                      ],
                    ],
                  );
                }),
                // const Padding(
                //   padding: EdgeInsets.only(left: 2),
                //   child: Align(
                //     alignment: Alignment.centerLeft,
                //     child: Text_Widget(
                //       text: "Remark",
                //       fontSize: 14,
                //       fontweight: FontWeight.w400,
                //       color: grey9B9B,
                //     ),
                //   ),
                // ),
                // Consumer<Servicerequestcontrollers>(
                //     builder: (context, provider, child) {
                //     return Container(
                //       height: 45,
                //       width: width,
                //       decoration: BoxDecoration(
                //         borderRadius: BorderRadius.circular(12),
                //         color: whiteFFFF,
                //       ),
                //       child: TextFormField(
                //         controller: provider.remarkController,
                //         decoration: InputDecoration(
                //           hintText: "Type Here",
                //           hintStyle: GoogleFonts.poppins(
                //             fontWeight: FontWeight.w400,
                //             fontSize: 14,
                //             color: grey9B9B,
                //           ),
                //           border: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(12),
                //             borderSide: const BorderSide(
                //                 color: Colors.transparent), // Remove border here
                //           ),
                //           enabledBorder: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(12),
                //             borderSide: const BorderSide(
                //                 color: Colors.transparent), // Remove border here
                //           ),
                //           focusedBorder: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(12),
                //             borderSide: const BorderSide(
                //                 color: Colors.transparent), // Remove border here
                //           ),
                //           disabledBorder: OutlineInputBorder(
                //             borderRadius: BorderRadius.circular(12),
                //             borderSide: const BorderSide(
                //                 color: Colors.transparent), // Remove border here
                //           ),
                //         ),
                //       ),
                //     );
                //   }
                // ),
                // const SizedBox(
                //   height: 23,
                // ),
                // InkWell(
                //   onTap: () {
                //     print("choose image to upload");
                //     showBottomSheet(context, request);
                //   },
                //   child: DottedBorder(
                //     borderType: BorderType.RRect,
                //     radius: const Radius.circular(12),
                //     strokeWidth: 1,
                //     color: blue8ED0,
                //     child: Consumer<Servicerequestcontrollers>(
                //       builder: (context, provider, child) {
                //         return Container(
                //           height: height / 5.5,
                //           width: width,
                //           decoration: BoxDecoration(
                //             color: whiteFFFF,
                //             borderRadius: BorderRadius.circular(12),
                //           ),
                //           child: provider.serviceRequestPhotoFile != null
                //               ? Image.file(
                //             provider.serviceRequestPhotoFile!,
                //             fit: BoxFit.fill,
                //             errorBuilder: (context, error, stackTrace) {
                //               return Column(
                //                 mainAxisAlignment: MainAxisAlignment.center,
                //                 children: [
                //                   Image.asset(
                //                     "assets/icons/uploadImage.png",
                //                     scale: 5,
                //                   ),
                //                   sizedBoxHT10,
                //                   const Text_Widget(
                //                     text: "Error Loading Image",
                //                     fontSize: 14,
                //                     fontweight: FontWeight.w400,
                //                     textAlign: TextAlign.center,
                //                     color: black1111,
                //                   ),
                //                 ],
                //               );
                //             },
                //           )
                //               : Column(
                //             mainAxisAlignment: MainAxisAlignment.center,
                //             children: [
                //               Image.asset(
                //                 "assets/icons/uploadImage.png",
                //                 scale: 5,
                //               ),
                //               sizedBoxHT10,
                //               const Text_Widget(
                //                 text: "Upload Product\nImage ",
                //                 fontSize: 14,
                //                 fontweight: FontWeight.w400,
                //                 textAlign: TextAlign.center,
                //                 color: black1111,
                //               ),
                //             ],
                //           ),
                //         );
                //       },
                //     ),
                //   ),
                // ),
                const SizedBox(
                  height: 60,
                ),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: false,
        floatingActionButton: Consumer<Servicerequestcontrollers>(
            builder: (context28, provider, child) {
          return Container(
            margin: const EdgeInsets.symmetric(horizontal: 16),
            height: 43,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                InkWell(
                  onTap: () {
                    final serviceTechPro = Provider.of<ServiceTechProvider>(
                        context,
                        listen: false);
                    serviceTechPro.clearEstimateDateTime();
                    alertDialogForPostponed(
                        context,
                        userId,
                        userName,
                        userPhone,
                        userRouteNumber,
                        userRegionId,
                        userRegion,
                        userDesignation,
                        userPhoto,
                        request,
                        provider.remarkController.text);
                  },
                  child: Container(
                    width: width / 2.25,
                    padding: const EdgeInsets.symmetric(vertical: 10),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: whiteF4F4,
                        border: Border.all(color: blue2C3F, width: 1)),
                    child: Center(
                      child: Text_Widget(
                        text: 'Postponed',
                        fontSize: font14,
                        color: blue2C3F,
                        fontweight: wt600,
                      ),
                    ),
                  ),
                ),
                Consumer<ServiceTechProvider>(
                  builder: (context, serTechPro, _) {
                    return InkWell(
                      onTap: () async {
                        if (serTechPro.isDamageMarked) {
                          final damageReason =
                              serTechPro.damageReasonController.text.trim();
                          if (damageReason.isEmpty) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                backgroundColor: Colors.red,
                                content: Text('Please enter damage reason'),
                              ),
                            );
                            return;
                          }

                          serTechPro.setDamageSubmitting(true);

                          await provider.submitDamagedRequest(
                            request.serviceRequestId,
                            request.serialNumber,
                            damageReason,
                          );

                          serTechPro.damageReasonController.clear();
                          serTechPro.setDamageMarked(false);
                          serTechPro.setDamageSubmitting(false);

                          pushAndRemoveUntil(
                            ServiceTechnicianHomeScreen(
                              userName: userName,
                              userId: userId,
                              userPhone: userPhone,
                              userRouteNumber: userRouteNumber,
                              userRegionId: userRegionId,
                              userRegion: userRegion,
                              userDesignation: userDesignation,
                              userPhoto: userPhoto,
                            ),
                            context,
                          );
                          return;
                        }

                        final sparePartsData =
                            serTechPro.selectedSpareParts.map((entry) {
                          return {
                            'PRODUCT_ID': entry.key.productId,
                            'PRODUCT_NAME': entry.key.productName,
                            'QUANTITY': entry.value,
                          };
                        }).toList();

                        if (serTechPro.selectedSpareParts.isNotEmpty) {
                          final db = FirebaseFirestore.instance;
                          print(
                              "🔍 Total selected spare parts: ${serTechPro.selectedSpareParts.length}");

                          for (final entry in serTechPro.selectedSpareParts) {
                            final part = entry.key;
                            final qty = entry.value;

                            print("──────────────────────────────");
                            print("🛒 Processing Part:");
                            print("   product.productId  : ${part.productId}");
                            print(
                                "   product.productName: ${part.productName}");
                            print("   quantity           : $qty");
                            print(
                                "   serviceRequestId   : ${request.serviceRequestId}");
                            print(
                                "   Firestore Path     : SERVICE_REQUEST/${request.serviceRequestId}/SPARE_PARTS/${part.productId}");

                            final sparePartDoc = await db
                                .collection("SERVICE_REQUEST")
                                .doc(request.serviceRequestId)
                                .collection("SPARE_PARTS")
                                .doc(part.productId)
                                .get();

                            print(
                                "   sparePartDoc.exists: ${sparePartDoc.exists}");
                            if (sparePartDoc.exists) {
                              print(
                                  "   sparePartDoc data  : ${sparePartDoc.data()}");
                            }

                            if (sparePartDoc.exists) {
                              final spareSaleId = DateTime.now()
                                  .millisecondsSinceEpoch
                                  .toString();

                              final spareSaleData = {
                                "PRODUCT_ID": part.productId,
                                "PRODUCT_NAME": part.productName,
                                "QUANTITY": qty,
                              };

                              print("   SPARE_SALE docId   : $spareSaleId");
                              print("   SPARE_SALE data    : $spareSaleData");
                              print(
                                  "   SPARE_SALE Path    : SERVICE_REQUEST/${request.serviceRequestId}/SPARE_PARTS/${part.productId}/SPARE_SALE/$spareSaleId");

                              await db
                                  .collection("SERVICE_REQUEST")
                                  .doc(request.serviceRequestId)
                                  .collection("SPARE_PARTS")
                                  .doc(part.productId)
                                  .collection("SPARE_SALE")
                                  .doc(spareSaleId)
                                  .set(spareSaleData);

                              print(
                                  "✅ SPARE_SALE added for: ${part.productName} x$qty");
                            } else {
                              print(
                                  "❌ Product not found in SPARE_PARTS: ${part.productId}");
                            }
                            print("──────────────────────────────");
                          }
                        }

                        provider.servicedRequest(
                            request.serviceRequestId, request.serialNumber);
                        showServicedSuccessDialog(
                          context: context,
                          onDismiss: () {
                            pushAndRemoveUntil(
                              ServiceTechnicianHomeScreen(
                                userName: userName,
                                userId: userId,
                                userPhone: userPhone,
                                userRouteNumber: userRouteNumber,
                                userRegionId: userRegionId,
                                userRegion: userRegion,
                                userDesignation: userDesignation,
                                userPhoto: userPhoto,
                              ),
                              context,
                            );
                          },
                        );
                      },
                      child: Container(
                        width: width / 2.25,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: blue2C3F),
                        child: Center(
                          child: serTechPro.isDamageSubmitting
                              ? const SizedBox(
                                  height: 18,
                                  width: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : Text_Widget(
                                  text: serTechPro.isDamageMarked
                                      ? 'Submit'
                                      : 'Serviced',
                                  fontSize: font14,
                                  color: whiteFFFF,
                                  fontweight: wt600,
                                ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          );
        }));
  }
}

void showBottomSheet(
  BuildContext context,
  ServiceRequestSalesMan customer,
) {
  final provider =
      Provider.of<Servicerequestcontrollers>(context, listen: false);
  showModalBottomSheet(
    elevation: 10,
    backgroundColor: Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.only(
        topLeft: Radius.circular(10.0),
        topRight: Radius.circular(10.0),
      ),
    ),
    context: context,
    builder: (BuildContext bc) {
      return SafeArea(
        child: Wrap(
          children: <Widget>[
            ListTile(
              leading: const Icon(Icons.camera_enhance_sharp),
              title: const Text('Camera'),
              onTap: () {
                // Replace 'from' and 'id' with appropriate values
                provider.imageFromCamera(
                    'facility_service', customer.serviceRequestId, context);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text('Gallery'),
              onTap: () {
                // Replace 'from' and 'id' with appropriate values
                provider.imageFromGallery(
                    'facility_service', customer.serviceRequestId, context);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    },
  );
}
