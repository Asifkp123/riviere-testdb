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
import '../../../../Providers/MainProvider.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../controllers/serviceTech_Provider.dart';
import 'package:dotted_border/dotted_border.dart';

class FacilityPendingServiceDetailsScreen extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  final ServiceRequestSalesMan request;
   FacilityPendingServiceDetailsScreen({super.key,required this.userName,required this.userId,required this.userRouteNumber,required this.userRegion,required this.userPhone,required this.userDesignation,required this.userRegionId,required this.userPhoto,required this.request});
  Future<void> _selectDate(BuildContext context) async {
    final homeProvider = Provider.of<ServiceTechProvider>(context, listen: false);

    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: homeProvider.selectedDate,
      lastDate: DateTime(2200),
      firstDate: DateTime.now(),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme:const ColorScheme.light(primary: blue3F9D),
          ),
          child: child!,
        );
      },
    );

    if (picked != null && picked != homeProvider.selectedDate) {
      homeProvider.updateDate(picked);
    }
  }

  Future<void> _selectTime(BuildContext context) async {
    final homeProvider = Provider.of<ServiceTechProvider>(context, listen: false);
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      homeProvider.updateTime(picked);
    }
  }

  @override
  Widget build(BuildContext context) {
    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }
    final SerTechPro = Provider.of<ServiceTechProvider>(context);
    final serviceReqPro = Provider.of<Servicerequestcontrollers>(context,listen: false);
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
            padding: const EdgeInsets.all(16.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Container(
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.grey.withOpacity(0.3),
                            spreadRadius: 2,
                            blurRadius: 5,
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8,vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text_Widget(
                                  text: request.serialNumber,
                                  textOverflow: TextOverflow.ellipsis,
                                  maxLine: 2,
                                  fontSize: font16,
                                  color: blue2C3F,
                                  fontweight: wt600,
                                ),
                                Column(crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(horizontal: 13,vertical: 6),
                                      decoration: BoxDecoration(
                                        color:orange9501.withOpacity(0.06),
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Row(mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          const Text_Widget(text: "Pending", fontSize: 12,fontweight: FontWeight.w400,
                                              color: orange8000),
                                          sizedBoxWT3,
                                          Image.asset("assets/images/avg_pace.png",scale: 3.5,)
                                        ],
                                      ),
                                    ),
                                    sizedBoxHT5,
                                    Text(
                                      formatDate(request.pickedupDate),
                                      style: GoogleFonts.poppins(color: Colors.grey, fontSize: 10),
                                    ),

                                  ],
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
                                      image: request.serviceProductImage!=null
                                          ? MemoryImage(request.serviceProductImage!)
                                          : const AssetImage('assets/images/cooler.jpg')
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
                                  sizedBoxHT3,
                                  Row(mainAxisAlignment: MainAxisAlignment.start,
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
                                        width:width/2,
                                        child: Row(
                                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                Image.asset("assets/images/location.png",scale: 4.5,color: grey5454,),
                                                const SizedBox(width: 2,),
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
                    const SizedBox(height: 16,),

                    Container(
                      width: width,
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(22),
                          color: whiteFFFF
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text_Widget(
                            text: "Add Estimate Date & Time", fontSize: 14,
                            fontweight: FontWeight.w600,color: black1111,),
                          const SizedBox(height: 20,),
                          const Padding(
                            padding: EdgeInsets.only(left: 2),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Date",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                            ),
                          ),
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 43,
                                width: width / 1.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: greyEBEB,
                                ),
                                child: TextFormField(
                                  controller:SerTechPro.selectedDateController,
                                  decoration: InputDecoration(
                                    hintText: "Set Date",
                                    hintStyle: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: grey9B9B,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                    disabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: () => _selectDate(context),
                                child: Container(
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 9.5, horizontal: 11),
                                  decoration: BoxDecoration(
                                    color: greyEBEB,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child:  const Center(
                                      child: Icon(
                                        Icons.calendar_month_outlined,
                                        color: black1111,
                                        size: 24,
                                      )),
                                ),
                              )

                            ],
                          ),
                          const SizedBox(height: 10,),
                          const Padding(
                            padding: EdgeInsets.only(left: 2),
                            child: Align(
                              alignment: Alignment.centerLeft,
                              child: Text_Widget(
                                text: "Service Time",
                                fontSize: 14,
                                fontweight: FontWeight.w400,
                                color: grey9B9B,
                              ),
                            ),
                          ),
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                height: 43,
                                width: width / 1.5,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(12),
                                  color: greyEBEB,
                                ),
                                child: TextFormField(
                                  controller: SerTechPro.selectedTimeController,
                                  decoration: InputDecoration(
                                    hintText: "Set Time",
                                    hintStyle: GoogleFonts.poppins(
                                      fontWeight: FontWeight.w400,
                                      fontSize: 14,
                                      color: grey9B9B,
                                    ),
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                    enabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                    disabledBorder: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                      borderSide: const BorderSide(color: Colors.transparent), // Remove border here
                                    ),
                                  ),
                                ),
                              ),
                              InkWell(
                                onTap: ()=>_selectTime(context),
                                child: Container(
                                  padding:
                                  const EdgeInsets.symmetric(vertical: 9.5, horizontal: 11),
                                  decoration: BoxDecoration(
                                    color: greyEBEB,
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  child: Center(
                                      child: Image.asset(
                                        "assets/icons/updateTimeIcon (2).png",
                                        scale: 2.9,
                                        color: black1111,
                                      )),
                                ),
                              )

                            ],
                          ),
                        ],
                      ),
                    ),



                  ],
                ),
                const SizedBox(height: 10,),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: false,
        floatingActionButton:  Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          height: 41,
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              InkWell(
                onTap: (){
                  callNextReplacement(ServiceTechnicianHomeScreen(userId: userId,
                    userName: userName,
                    userPhone: userPhone,
                    userRouteNumber: userRouteNumber,
                    userRegionId: userRegionId,
                    userRegion: userRegion,
                    userDesignation: userDesignation,userPhoto: userPhoto), context);
                },
                child: Container(
                  width: width/2.25,
                  padding: const EdgeInsets.symmetric(vertical: 10),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(50),
                      color: whiteF4F4,
                      border: Border.all(color: blue2C3F,width: 1)
                  ),
                  child:  Center(
                    child: Text_Widget(
                      text: 'Skip',
                      fontSize: font14,
                      color: blue2C3F,
                      fontweight: wt600,),
                  ),

                ),
              ),
              Consumer<MainProvider>(
                  builder: (context,mainPro,_) {
                    return InkWell(
                      onTap: () async {
                        final dateStr = SerTechPro.selectedDateController.text.trim();
                        final timeStr = SerTechPro.selectedTimeController.text.trim();

                        if (dateStr.isEmpty || timeStr.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Please select date and time')),
                          );
                          return;
                        }

                        DateTime eta;
                        try {
                          eta = DateFormat('dd/MM/yyyy hh:mm a').parse(
                            "${SerTechPro.selectedDateController.text} ${SerTechPro.selectedTimeController.text}",
                          );
                          // Use eta...
                        } on FormatException {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Invalid date/time format')),
                          );
                          return;
                        }

                        serviceReqPro.inProgressRequest(request.serviceRequestId,request.serialNumber,eta);




                        // Navigate away …
                        callNextReplacement(
                          ServiceTechnicianHomeScreen(
                            selectedServiceCategory: "In Progress",
                            userId:        userId,
                            userName:      userName,
                            userPhone:     userPhone,
                            userRouteNumber: userRouteNumber,
                            userRegionId:  userRegionId,
                            userRegion:    userRegion,
                            userDesignation: userDesignation,
                            userPhoto:     userPhoto,
                          ),
                          context,
                        );
                        mainPro.setServiceTechCategory("In Progress");
                      },
                      child: Container(
                        width: width/2.25,
                        padding: const EdgeInsets.symmetric(vertical: 10),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(50),
                            color: blue2C3F
                        ),
                        child: Center(
                          child: Text_Widget(
                            text: 'Update',
                            fontSize: font14,
                            color: whiteFFFF,
                            fontweight: wt600,),
                        ),
                      ),
                    );
                  }
              ),
            ],
          ),
        )
    );
  }
}

