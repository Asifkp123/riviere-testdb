import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Constants/my_functions.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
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
   FacilityInProgressServiceDetailsScreen({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto,required this.request});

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
            padding:  EdgeInsets.all(16.0),
            child: Column(
              children: [
                Consumer<ServiceTechProvider>(
                    builder: (context, provider, child) {
                  return InkWell(
                    onTap: () {
                      provider.toggle(0);
                    },
                    child: AnimatedContainer(
                      duration:  Duration(milliseconds: 300),
                      padding:  EdgeInsets.symmetric(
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
                                child: const Column(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    Text_Widget(
                                      text: "Weekly Average \n Consumption",
                                      fontSize: 10,
                                      fontweight: FontWeight.w400,
                                      color: black1111,
                                    ),
                                    Text_Widget(
                                      text: "2",
                                      fontSize: 16,
                                      fontweight: FontWeight.w700,
                                      color: blue008E,
                                    ),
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
                                        whatsappLaunch(number: request.whatsappnum, message: '');
                                        print('whatapp Button clicked');
                                      },
                                      child: Image.asset(
                                        'assets/whatsAppButton.png',
                                        scale: 2.7,
                                      ),
                                    ),
                                    sizedBoxWT20,
                                    Consumer<ServiceTechProvider>(
                                        builder: (context1,value1,child) {
                                        return InkWell(
                                          onTap: () {
                      launchUrl(
                      Uri.parse("tel://${request.customerPhone}"));

                                            print('call Button clicked');
                                          },
                                          child: Image.asset(
                                            'assets/callButton.png',
                                            scale: 2.6,
                                          ),
                                        );
                                      }
                                    ),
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
                                    text: userRegion,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Route",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Text_Widget(
                                    text: userRouteNumber,
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: "Floor Number",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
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
                                  Text_Widget(
                                    text: "Room Number",
                                    fontSize: 12,
                                    fontweight: FontWeight.w400,
                                    color: grey9B9B,
                                  ),
                                  SizedBox(
                                    height: 3,
                                  ),
                                  Text_Widget(
                                    text:request.roomNo,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width: width / 2.5,
                                    child: const Text_Widget(
                                      text: "Bottle Prize",
                                      fontSize: 12,
                                      fontweight: FontWeight.w400,
                                      color: grey9B9B,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 3,
                                  ),
                                  const Text_Widget(
                                    text: "6.5 AED",
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    color: black1111,
                                  ),
                                ],
                              ),
                              if (provider.isExpanded(0))
                                 Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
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
                                  text:request.location,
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
                                const Text_Widget(
                                  text: "Previous Supplier",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                const Text_Widget(
                                  text: "Rainbow Water LLC",
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  height: 16,
                                ),
                                const Text_Widget(
                                  text: "Remarks",
                                  fontSize: 12,
                                  fontweight: FontWeight.w400,
                                  color: grey9B9B,
                                ),
                                const SizedBox(
                                  height: 3,
                                ),
                                const Text_Widget(
                                  text: "Preffered Deliver Time 8 AM - 12 PM",
                                  fontSize: 14,
                                  fontweight: FontWeight.w400,
                                  color: black1111,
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
                            Text_Widget(
                              text: request.serviceRequestId,
                              fontSize: font16,
                              color: blue2C3F,
                              fontweight: wt600,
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
                                  image: request.servicePhoto.isNotEmpty
                                      ? NetworkImage(request.servicePhoto)
                                      : const AssetImage('assets/images/water.png')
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
                                    style: const TextStyle(color: Colors.grey, fontSize: 12),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 10,vertical: 8),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(42),
                            color: const Color.fromARGB(125, 244, 244, 245),
                          ),
                          padding:
                          const EdgeInsets.symmetric(vertical: 7, horizontal: 13),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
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
                                      builder: (context1,value1,child) {
                                        return Expanded(
                                          child: Row(
                                            mainAxisAlignment: MainAxisAlignment.end,
                                            children: [
                                              InkWell(
                                                onTap: () {
                                                  print('whatapp Button clicked');
                                                  whatsappLaunch(number: request.whatsappnum, message: '');
                                                },
                                                child: Image.asset(
                                                  'assets/whatsAppButton.png',
                                                  scale: 2.50,
                                                ),
                                              ),
                                              sizedBoxWT10,
                                              InkWell(
                                                onTap: () {
                                  launchUrl(
                                 Uri.parse("tel://${request.customerPhone}"));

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
                                      }
                                  ),
                                ],
                              ),
                              Row(mainAxisAlignment: MainAxisAlignment.start,
                                children: [
                                  SizedBox(
                                    width:width/5,
                                    child: Text_Widget(
                                      text: request.buildingno,
                                      fontweight: wt400,
                                      fontSize: font10,
                                      color: grey5A5A,
                                    ),
                                  ),
                                  SizedBox(
                                    width:width/2,
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                            const SizedBox(width: 2,),
                                            Text_Widget(
                                              text: request.floorno,
                                              fontweight: wt400,
                                              fontSize: font10,
                                              color: grey5454,
                                            ),

                                          ],
                                        ),

                                        Row(
                                          children: [
                                            Image.asset("assets/images/routeimg.png",scale: 4.5,color: grey5454,),
                                            const SizedBox(width: 2,),
                                            Text_Widget(
                                              text: request.routeno,
                                              fontweight: wt400,
                                              fontSize: font10,
                                              color: grey5454,
                                            ),

                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Image.asset("assets/images/userIcon.png",scale: 4.5,color: grey5454,),
                                            const SizedBox(width: 2,),
                                            Text_Widget(
                                              text: 'Rahman Ali',
                                              fontweight: wt400,
                                              fontSize: font10,
                                              color: grey5454,
                                            ),

                                          ],
                                        ),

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
                SizedBox(
                  height: 10,
                ),
                const Padding(
                  padding: EdgeInsets.only(left: 2),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: Text_Widget(
                      text: "Remark",
                      fontSize: 14,
                      fontweight: FontWeight.w400,
                      color: grey9B9B,
                    ),
                  ),
                ),
                Consumer<Servicerequestcontrollers>(
                    builder: (context, provider, child) {
                    return Container(
                      height: 43,
                      width: width,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(12),
                        color: whiteFFFF,
                      ),
                      child: TextFormField(
                        controller: provider.remarkController,
                        decoration: InputDecoration(
                          hintText: "Type Here",
                          hintStyle: GoogleFonts.poppins(
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            color: grey9B9B,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Colors.transparent), // Remove border here
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Colors.transparent), // Remove border here
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Colors.transparent), // Remove border here
                          ),
                          disabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: const BorderSide(
                                color: Colors.transparent), // Remove border here
                          ),
                        ),
                      ),
                    );
                  }
                ),
                SizedBox(
                  height: 23,
                ),
                InkWell(
                  onTap: () {
                    print("choose image to upload");
                    showBottomSheet(context, request);
                  },
                  child: DottedBorder(
                    borderType: BorderType.RRect,
                    radius: const Radius.circular(12),
                    strokeWidth: 1,
                    color: blue8ED0,
                    child: Consumer<Servicerequestcontrollers>(
                      builder: (context, provider, child) {
                        return Container(
                          height: height / 5.5,
                          width: width,
                          decoration: BoxDecoration(
                            color: whiteFFFF,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: provider.serviceRequestPhotoFile != null
                              ? Image.file(
                            provider.serviceRequestPhotoFile!,
                            fit: BoxFit.fill,
                            errorBuilder: (context, error, stackTrace) {
                              return Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    "assets/icons/uploadImage.png",
                                    scale: 5,
                                  ),
                                  sizedBoxHT10,
                                  const Text_Widget(
                                    text: "Error Loading Image",
                                    fontSize: 14,
                                    fontweight: FontWeight.w400,
                                    textAlign: TextAlign.center,
                                    color: black1111,
                                  ),
                                ],
                              );
                            },
                          )
                              : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Image.asset(
                                "assets/icons/uploadImage.png",
                                scale: 5,
                              ),
                              sizedBoxHT10,
                              const Text_Widget(
                                text: "Upload Product\nImage ",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                textAlign: TextAlign.center,
                                color: black1111,
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ),
                SizedBox(
                  height: 60,
                ),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: false,
        floatingActionButton:Consumer<Servicerequestcontrollers>(
            builder: (context, provider, child) {
            return Container(
              margin: const EdgeInsets.symmetric(horizontal: 16),
              height: 43,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  InkWell(
                    onTap: () {
            
                      alertDialogForPostponed(context, userId,
                         userName,
                         userPhone,
                         userRouteNumber,
                         userRegionId,
                         userRegion,
                         userDesignation,userPhoto,request,provider.remarkController.text);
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
                  InkWell(
                    onTap: () {
                      provider.servicedRequest(request.serviceRequestId,provider.remarkController.text);
                      servicedSuccessAlertDialog(context, userId,
                         userName,
                         userPhone,
                         userRouteNumber,
                         userRegionId,
                         userRegion,
                         userDesignation,userPhoto);
                    },
                    child: Container(
                      width: width / 2.25,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(50), color: blue2C3F),
                      child: Center(
                        child: Text_Widget(
                          text: 'Serviced',
                          fontSize: font14,
                          color: whiteFFFF,
                          fontweight: wt600,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            );
          }
        ));
  }
}

void showBottomSheet(BuildContext context,ServiceRequestSalesMan customer,) {
  final provider = Provider.of<Servicerequestcontrollers>(context, listen: false);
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
                provider.imageFromCamera('facility_service',customer.serviceRequestId , context);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.photo),
              title: const Text('Gallery'),
              onTap: () {
                // Replace 'from' and 'id' with appropriate values
                provider.imageFromGallery('facility_service', customer.serviceRequestId, context);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      );
    },
  );
}
