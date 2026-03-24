import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Service%20Technician/views/homeScreen/serviceTechnician_HomeScreen.dart';
import 'package:riviere/Providers/MainProvider.dart';

import '../../../../Constants/SizedBox.dart';
import '../../../../Constants/fontSize.dart';
import '../../../../Constants/fontWeights.dart';
import '../../../../Constants/myColors.dart';
import '../../../../Models/productModel.dart';
import '../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Salesman/controllers/ServiceRequestControllers.dart';
import '../../../Salesman/controllers/salesManProvider.dart';
import '../../../Salesman/controllers/serviceAgreementController.dart';
import '../../../Salesman/models/serviceRequestSalesman.dart';
import '../../controllers/serviceTech_Provider.dart';

class ServiceDetailsScreen2 extends StatelessWidget {
  String userName;
  String userId;
  String userPhone;
  String userRouteNumber;
  String userRegionId;
  String userRegion;
  String userDesignation;
  String userPhoto;
  String from;
  final ServiceRequestSalesMan request;
  ServiceDetailsScreen2(
      {super.key,
      required this.userName,
      required this.userId,
      required this.userRouteNumber,
      required this.userRegion,
      required this.userPhone,
      required this.userDesignation,
      required this.userRegionId,
      required this.userPhoto,
      required this.from,
      required this.request});

  @override
  Widget build(BuildContext context) {
    print(from);
    print("fgdgdfgdg");

    String formatDate(Timestamp timestamp) {
      final date = timestamp.toDate();
      return DateFormat('dd-MM-yyyy   hh:mm a').format(date);
    }

    final SerTechPro = Provider.of<ServiceTechProvider>(context);
    final serviceReqPro = Provider.of<Servicerequestcontrollers>(context);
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
          // keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          child: Padding(
            padding: EdgeInsets.only(
              left: 16,
              right: 16,
              top: 16,
              bottom: MediaQuery.of(context).viewInsets.bottom + 100,
            ),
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
                          // Top row with ID and status
                          Padding(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 8, vertical: 8),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: Text_Widget(
                                    text: request.serialNumber,
                                    fontSize: font16,
                                    textOverflow: TextOverflow.ellipsis,
                                    maxLine: 2,
                                    color: blue2C3F,
                                    fontweight: wt600,
                                  ),
                                ),
                                Column(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                          horizontal: 13, vertical: 6),
                                      decoration: BoxDecoration(
                                        color: yellowFFCC00.withOpacity(0.06),
                                        borderRadius: BorderRadius.circular(18),
                                      ),
                                      child: Row(
                                        children: [
                                          const Text_Widget(
                                            text: 'Picked Up',
                                            fontSize: 12,
                                            fontweight: FontWeight.w400,
                                            color: yellowFFCC00,
                                          ),
                                          sizedBoxWT3,
                                          Image.asset(
                                            "assets/images/pickupVan.png",
                                            scale: 3.5,
                                            color: yellowFFCC00,
                                          )
                                        ],
                                      ),
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      formatDate(request.pickedupDate),
                                      style: GoogleFonts.poppins(
                                          color: Colors.grey, fontSize: 10),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),

                          // Details Row
                          Padding(
                            padding: const EdgeInsets.all(8.0),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 100,
                                  width: 100,
                                  decoration: BoxDecoration(
                                    border: Border.all(color: grey.shade100),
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
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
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
                                                color: Colors.grey,
                                                fontSize: 11),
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
                                                  print(
                                                      'whatapp Button clicked');
                                                  whatsappLaunch(
                                                      number:
                                                          request.customerPhone,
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
                                                  value1.launchPhoneDialer();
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
                                      sizedBoxHT3,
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
                        ],
                      ),
                    ),
                    const SizedBox(
                      height: 16,
                    ),
                    from == 'Facility'
                        ? Container(
                            width: width,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(22),
                                color: whiteFFFF),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                const Text_Widget(
                                  text: "Add Estimate Date & Time",
                                  fontSize: 14,
                                  fontweight: FontWeight.w600,
                                  color: black1111,
                                ),
                                const SizedBox(
                                  height: 20,
                                ),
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
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 43,
                                      width: width / 1.5,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: greyEBEB,
                                      ),
                                      child: TextFormField(
                                        controller:
                                            SerTechPro.selectedDateController,
                                        decoration: InputDecoration(
                                          hintText: "Set Date",
                                          hintStyle: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: grey9B9B,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () => SerTechPro.selectDate(
                                          context, 'Picked'),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 9.5, horizontal: 11),
                                        decoration: BoxDecoration(
                                          color: greyEBEB,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: const Center(
                                            child: Icon(
                                          Icons.calendar_month_outlined,
                                          color: black1111,
                                          size: 24,
                                        )),
                                      ),
                                    )
                                  ],
                                ),
                                const SizedBox(
                                  height: 10,
                                ),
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
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Container(
                                      height: 43,
                                      width: width / 1.5,
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        color: greyEBEB,
                                      ),
                                      child: TextFormField(
                                        controller:
                                            SerTechPro.selectedTimeController,
                                        decoration: InputDecoration(
                                          hintText: "Set Time",
                                          hintStyle: GoogleFonts.poppins(
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            color: grey9B9B,
                                          ),
                                          border: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                          enabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                          focusedBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                          disabledBorder: OutlineInputBorder(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            borderSide: const BorderSide(
                                                color: Colors
                                                    .transparent), // Remove border here
                                          ),
                                        ),
                                      ),
                                    ),
                                    InkWell(
                                      onTap: () =>
                                          SerTechPro.selectTime(context),
                                      child: Container(
                                        padding: const EdgeInsets.symmetric(
                                            vertical: 9.5, horizontal: 11),
                                        decoration: BoxDecoration(
                                          color: greyEBEB,
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        child: Center(
                                            child: Image.asset(
                                          "assets/icons/updateTimeIcon (2).png",
                                          scale: 2.8,
                                          color: black1111,
                                        )),
                                      ),
                                    )
                                  ],
                                ),
                              ],
                            ),
                          )
                        : Container(
                            width: width,
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: whiteFFFF,
                              borderRadius: BorderRadius.circular(22),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Text_Widget(
                                    text: 'Service Charge',
                                    fontSize: 14,
                                    fontweight: FontWeight.w600,
                                    color: blue2C3F,
                                  ),
                                ),
                                const SizedBox(height: 20),

                                //— List of added charges ————————————————
                                Consumer<Servicerequestcontrollers>(
                                  builder: (context, serReq, _) {
                                    return Column(
                                      children: List.generate(
                                          serReq.serviceCharges.length,
                                          (index) {
                                        final service =
                                            serReq.serviceCharges[index];
                                        return Padding(
                                          padding:
                                              const EdgeInsets.only(bottom: 12),
                                          child: Row(
                                            children: [
                                              // service name
                                              SizedBox(
                                                width: width / 2,
                                                child: Text_Widget(
                                                  text: service['SERVICE_NAME'],
                                                  fontSize: 14,
                                                  fontweight: FontWeight.w400,
                                                  color: black1111,
                                                ),
                                              ),
                                              SizedBox(
                                                width: 10,
                                              ),
                                              Text_Widget(
                                                text:
                                                    '${service['SERVICE_AMOUNT']} AED',
                                                fontSize: 14,
                                                fontweight: FontWeight.w600,
                                                color: blue2C3F,
                                              ),
                                              const SizedBox(width: 10),
                                              // delete icon
                                              InkWell(
                                                onTap: () {
                                                  serReq.removeServiceCharge(
                                                      index);
                                                },
                                                child: const Icon(
                                                    Icons.delete_outline,
                                                    size: 20,
                                                    color: grey9B9B),
                                              ),
                                            ],
                                          ),
                                        );
                                      }),
                                    );
                                  },
                                ),

                                //— Input row ——————————————————————————
                                Consumer<Servicerequestcontrollers>(
                                    builder: (context, serReq, _) {
                                  return Row(
                                    children: [
                                      Expanded(
                                        flex: 2,
                                        child: Container(
                                          height: 43,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: greyEBEB,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12),
                                          child: TextFormField(
                                            controller:
                                                serReq.serviceNameController,
                                            decoration: InputDecoration(
                                              hintText: 'Type Service',
                                              hintStyle: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w400,
                                                  color: grey9B9B),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // amount field
                                      Expanded(
                                        child: Container(
                                          height: 43,
                                          decoration: BoxDecoration(
                                            borderRadius:
                                                BorderRadius.circular(12),
                                            color: greyEBEB,
                                          ),
                                          padding: const EdgeInsets.symmetric(
                                              horizontal: 12),
                                          child: TextFormField(
                                            controller:
                                                serReq.serviceAmountController,
                                            keyboardType: TextInputType.number,
                                            decoration: InputDecoration(
                                              hintText: 'Enter Amount',
                                              hintStyle: GoogleFonts.poppins(
                                                  fontSize: 14,
                                                  fontWeight: FontWeight.w200,
                                                  color: grey9B9B),
                                              border: InputBorder.none,
                                            ),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      // add button
                                      Consumer<Servicerequestcontrollers>(
                                          builder: (context, serReq, _) {
                                        return InkWell(
                                          onTap: () {
                                            serReq.addServiceChargeToUI(
                                                serReq
                                                    .serviceNameController.text,
                                                serReq.serviceAmountController
                                                    .text);
                                          },
                                          child: Container(
                                            height: 43,
                                            width: 43,
                                            decoration: BoxDecoration(
                                              // your brand colour
                                              borderRadius:
                                                  BorderRadius.circular(12),
                                            ),
                                            child: const Icon(Icons.add,
                                                color: Colors.black),
                                          ),
                                        );
                                      }),
                                    ],
                                  );
                                }),

                                const SizedBox(height: 16),
                                //— Divider
                                const Divider(height: 1, color: greyEBEB),
                                const SizedBox(height: 12),

                                //— Total amount row ————————————————
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    const Text_Widget(
                                      text: 'Total Amount',
                                      fontSize: 14,
                                      fontweight: FontWeight.w600,
                                      color: black1111,
                                    ),
                                    Consumer<Servicerequestcontrollers>(
                                      builder: (context, serReq, _) {
                                        return Text_Widget(
                                          text:
                                              '${serReq.totalAmount.toStringAsFixed(2)} AED',
                                          fontSize: 14,
                                          fontweight: FontWeight.w600,
                                          color: black1111,
                                        );
                                      },
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                    const SizedBox(height: 20),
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
                                opacity:
                                    serTech.selectedSpareParts.isNotEmpty ||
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
                                      borderSide: BorderSide(
                                          color: Colors.red.shade200),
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
                    Consumer<ServiceTechProvider>(
                        builder: (context, serTech, _) {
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
                                        onTap: () =>
                                            serTech.removeSparePart(part),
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
                                : () =>
                                    serTech.toggleSparePartsDropdown(context),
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
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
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
                                      duration:
                                          const Duration(milliseconds: 250),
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
                                          borderRadius:
                                              BorderRadius.circular(12),
                                          child: ConstrainedBox(
                                            constraints: const BoxConstraints(
                                                maxHeight: 250),
                                            child: ListView.separated(
                                              shrinkWrap: true,
                                              padding:
                                                  const EdgeInsets.symmetric(
                                                      vertical: 6),
                                              itemCount:
                                                  serTech.sparePartsList.length,
                                              separatorBuilder: (_, __) =>
                                                  Divider(
                                                height: 1,
                                                color: Colors.grey.shade300,
                                                indent: 12,
                                                endIndent: 12,
                                              ),
                                              itemBuilder: (context, index) {
                                                final product = serTech
                                                    .sparePartsList[index];
                                                final qty =
                                                    serTech.selectedSparePartsQty[
                                                            product
                                                                .productId] ??
                                                        0;
                                                final isOutOfStock =
                                                    product.stock <= 0;

                                                return Opacity(
                                                  opacity:
                                                      isOutOfStock ? 0.45 : 1.0,
                                                  child: Container(
                                                    padding: const EdgeInsets
                                                        .symmetric(
                                                        vertical: 10,
                                                        horizontal: 14),
                                                    color: qty > 0
                                                        ? blue2C3F
                                                            .withOpacity(0.08)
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
                                                                product
                                                                    .productName,
                                                                style:
                                                                    GoogleFonts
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

                                                        // ── + / - counter ──
                                                        Row(
                                                          mainAxisSize:
                                                              MainAxisSize.min,
                                                          children: [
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
                                                                      : Colors
                                                                          .grey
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
                                                            SizedBox(
                                                              width: 32,
                                                              child: Text(
                                                                '$qty',
                                                                textAlign:
                                                                    TextAlign
                                                                        .center,
                                                                style:
                                                                    GoogleFonts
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
                                                                      ? Colors
                                                                          .grey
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
                  ],
                ),
              ],
            ),
          ),
        ),
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        resizeToAvoidBottomInset: false,
        floatingActionButton: Container(
          margin: const EdgeInsets.symmetric(horizontal: 16),
          height: 41,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Consumer<MainProvider>(builder: (context, mainPro, _) {
                return InkWell(
                  onTap: () async {
                    // bool isUpdated = await serviceReqPro.updateServicePickupStatus(
                    //   request.customerId,
                    // );
                    //
                    // if (!isUpdated) {
                    //   ScaffoldMessenger.of(context).showSnackBar(
                    //     const SnackBar(
                    //         backgroundColor: Colors.red,
                    //         content: Text('Failed to update service pickup status')),
                    //   );
                    //   return;
                    // }
                    callNextReplacement(
                        ServiceTechnicianHomeScreen(
                            userName: userName,
                            userId: userId,
                            userPhone: userPhone,
                            userRouteNumber: userRouteNumber,
                            userRegionId: userRegionId,
                            userRegion: userRegion,
                            userDesignation: userDesignation,
                            userPhoto: userPhoto),
                        context);
                    serviceReqPro.pendingServicedRequest(
                        request.serviceRequestId, request.serialNumber);

                    final salesmanPro =
                        Provider.of<SalesManProvider>(context, listen: false);
                    final customerDetailsModel = await salesmanPro
                        .getCustomerDetails(request.customerId);
                    ServiceProductModel? productModel;
                    final products = request.products;
                    if (products != null && products.isNotEmpty) {
                      final firstProduct = products.values.first;

                      final firstPlan = firstProduct.plans.isNotEmpty
                          ? firstProduct.plans
                          : ''; // or empty string ''

                      productModel = ServiceProductModel(
                        firstProduct.productId,
                        firstProduct.productName,
                        firstProduct.price,
                        firstPlan, // always a String now
                        firstProduct.productCategory,
                        request.region,
                        request.serialNumber,
                        firstProduct.returnProductId,
                      );
                    }
                    if (customerDetailsModel != null) {
                      final billId =
                          DateTime.now().microsecondsSinceEpoch.toString();
                      salesmanPro.productReturnAgreement(
                          customerDetailsModel,
                          billId,
                          '',
                          "SERVICE_REQUEST",
                          "WITH_TECHNICIAN",
                          productModel!);
                    }
                    // serviceReqPro.fetchServicePendingRequests(userRegionId);
                    // mainPro.setServiceTechCategory("Pending");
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
                        text: from == 'Sales' ? 'Cancel' : 'Skip',
                        fontSize: font14,
                        color: blue2C3F,
                        fontweight: wt600,
                      ),
                    ),
                  ),
                );
              }),
              Consumer2<MainProvider, ServiceTechProvider>(
                builder: (context, mainPro, serTech, _) {
                  return InkWell(
                    onTap: () async {
                      final salesmanPro =
                          Provider.of<SalesManProvider>(context, listen: false);
                      final serviceReqPro =
                          Provider.of<Servicerequestcontrollers>(context,
                              listen: false);
                      if (from == 'Sales') {
                        // Handle Sales flow: Add service charges and set to Awaiting Approval
                        serviceReqPro
                            .addServiceCharge(request.serviceRequestId);
                        await serviceReqPro
                            .awaitApprovalRequest(request.serviceRequestId);
                        await serviceReqPro
                            .fetchCustomerApprovalServiceRequests(
                                userRouteNumber);
                        mainPro.setServiceTechCategory("Awaiting Approval");
                        callNextReplacement(
                          ServiceTechnicianHomeScreen(
                            selectedServiceCategory: "Awaiting Approval",
                            userId: userId,
                            userName: userName,
                            userPhone: userPhone,
                            userRouteNumber: userRouteNumber,
                            userRegionId: userRegionId,
                            userRegion: userRegion,
                            userDesignation: userDesignation,
                            userPhoto: userPhoto,
                          ),
                          context,
                        );
                        mainPro.setServiceTechCategory("Awaiting Approval");
                        return; // Exit the callback to skip date/time logic
                      }

                      if (serTech.isDamageMarked) {
                        final damageReason =
                            serTech.damageReasonController.text.trim();
                        if (damageReason.isEmpty) {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text('Please enter damage reason'),
                            ),
                          );
                          return;
                        }

                        serTech.setDamageSubmitting(true);
                        callNextReplacement(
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
                        await serviceReqPro.submitDamagedRequest(
                          request.serviceRequestId,
                          request.serialNumber,
                          damageReason,
                        );

                        serTech.damageReasonController.clear();
                        serTech.setDamageMarked(false);
                        serviceReqPro.notifyListeners();
                        serTech.setDamageSubmitting(false);
                        return;
                      }

                      // Non-Sales flow: Validate date and time, update to In Progress
                      final dateStr =
                          SerTechPro.selectedDateController.text.trim();
                      final timeStr =
                          SerTechPro.selectedTimeController.text.trim();

                      if (dateStr.isEmpty || timeStr.isEmpty) {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              backgroundColor: Colors.red,
                              content: Text('Please select date and time')),
                        );
                        return;
                      }

                      DateTime estimateDateTime;
                      try {
                        estimateDateTime =
                            DateFormat('dd/MM/yyyy hh:mm a').parse(
                          "${SerTechPro.selectedDateController.text} ${SerTechPro.selectedTimeController.text}",
                        );
                      } on FormatException {
                        ScaffoldMessenger.of(context).showSnackBar(
                          const SnackBar(
                              content: Text('Invalid date/time format')),
                        );
                        return;
                      }
                      // bool isUpdated = await serviceReqPro.updateServicePickupStatus(
                      //   request.customerId,
                      // );
                      //
                      // if (!isUpdated) {
                      //   ScaffoldMessenger.of(context).showSnackBar(
                      //     const SnackBar(
                      //         backgroundColor: Colors.red,
                      //         content: Text('Failed to update service pickup status')),
                      //   );
                      //   return;
                      // }
                      callNextReplacement(
                        ServiceTechnicianHomeScreen(
                          // selectedServiceCategory: "In Progress",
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
                      await serviceReqPro.inProgressRequest(
                          request.serviceRequestId,
                          request.serialNumber,
                          estimateDateTime);

                      if (serTech.selectedSpareParts.isNotEmpty) {
                        final db = FirebaseFirestore.instance;
                        print(
                            "🔍 Total selected spare parts: ${serTech.selectedSpareParts.length}");

                        for (final entry in serTech.selectedSpareParts) {
                          final part = entry.key;
                          final qty = entry.value;

                          print("──────────────────────────────");
                          print("🛒 Processing Part:");
                          print("   product.productId  : ${part.productId}");
                          print("   product.productName: ${part.productName}");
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

                      final customerDetailsModel = await salesmanPro
                          .getCustomerDetails(request.customerId);
                      ServiceProductModel? productModel;
                      final products = request.products;
                      if (products != null && products.isNotEmpty) {
                        final firstProduct = products.values.first;
                        final firstPlan = firstProduct.plans.isNotEmpty
                            ? firstProduct.plans
                            : '';
                        productModel = ServiceProductModel(
                          firstProduct.productId,
                          firstProduct.productName,
                          firstProduct.price,
                          firstPlan, // always a String now
                          firstProduct.productCategory,
                          request.region,
                          request.serialNumber,
                          firstProduct.returnProductId,
                        );
                      }
                      if (customerDetailsModel != null) {
                        final billId =
                            DateTime.now().microsecondsSinceEpoch.toString();
                        final userData = await salesmanPro.getUserData();
                        salesmanPro.productReturnAgreement(
                            customerDetailsModel,
                            billId,
                            '',
                            "SERVICE_REQUEST",
                            "WITH_TECHNICIAN",
                            productModel!);
                      }
                      // await serviceReqPro.fetchInProgressServiceRequests(userRouteNumber);
                      // mainPro.setServiceTechCategory("In Progress");

                      // mainPro.setServiceTechCategory("In Progress");
                    },
                    child: Container(
                      width: width / 2.25,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(50),
                        color: blue2C3F,
                      ),
                      child: Center(
                        child: serTech.isDamageSubmitting
                            ? const SizedBox(
                                height: 18,
                                width: 18,
                                child: CircularProgressIndicator(
                                  strokeWidth: 2,
                                  color: Colors.white,
                                ),
                              )
                            : Text_Widget(
                                text: from == 'Sales'
                                    ? 'Send Request'
                                    : serTech.isDamageMarked
                                        ? 'Submit'
                                        : 'Update',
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
        ));
  }
}
