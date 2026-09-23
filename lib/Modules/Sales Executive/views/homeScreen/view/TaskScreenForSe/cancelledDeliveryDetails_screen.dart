import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Constants/my_functions.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/buttonWidgets/primaryButtonWithIcon_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../../controller/salesExecutiveProvider.dart';
import '../../../../models/cancelDeliveriesModel.dart';
import 'consumption_history_for_se.dart';

class CancelledDeliveryDetailsScreen extends StatelessWidget {
  final CancelDeliveryModel customerData;
  CancelledDeliveryDetailsScreen({super.key, required this.customerData});

  @override
  Widget build(BuildContext context) {
    var width = MediaQuery.of(context).size.width;
    return  Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Cancelled deliveries ',
        fontSize: font16,
        fontWeight: wt600,
        onBackPressed: () {
          Navigator.pop(context);
        },
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(15),
          child: SingleChildScrollView(
            child: Column(
              children: [
                Consumer<MainProvider>(builder: (context, value, child) {
                  return InkWell(
                    onTap: () {
                      value.toggle(); // Toggle function from provider
                    },
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 300),
                      padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                      decoration: BoxDecoration(
                        color: whiteFFFF,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: grey.withOpacity(0.1),
                            spreadRadius: 0.5,
                            blurRadius: 1,
                            offset: const Offset(0, 1),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sizedBoxHT10,
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Column(
                                children: [
                                  sizedBoxHT10,
                                  const CircleAvatar(
                                    radius: 22,
                                    backgroundColor: whiteFFFF,
                                    backgroundImage: AssetImage(
                                        'assets/icons/person2_Icon.png'),
                                  ),
                                ],
                              ),
                              sizedBoxWT5,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                    text: customerData.customerName,
                                    fontSize: font14,
                                    fontweight: wt500,
                                  ),
                                  Text_Widget(
                                    text: customerData.customerPhone,
                                    fontSize: font14,
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                        horizontal: 8, vertical: 5),
                                    decoration: BoxDecoration(
                                      color: blueF3FF,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: Row(
                                      children: [
                                        const Icon(
                                          Icons.person_2_outlined,
                                          color: blue3F9D,
                                          size: 12,
                                        ),
                                        Padding(
                                          padding: const EdgeInsets.only(left: 2),
                                          child: Text_Widget(
                                            text: customerData.customerCategory,
                                            fontSize: font10,
                                            color: blue3F9D,
                                          ),
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(top: 16),
                                padding: const EdgeInsets.symmetric(
                                    vertical: 11, horizontal: 28),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14),
                                  color: greyF4F5,
                                ),
                                child: Column(
                                  children: [
                                    Text_Widget(
                                        text: 'Customer Status',
                                        fontSize: font10),
                                    sizedBoxHT3,
                                    Text_Widget(
                                      text: customerData.customerStatus,
                                      fontSize: font16,
                                      fontweight: wt700,
                                      color: greenCB00,
                                    )
                                  ],
                                ),
                              ),
                              sizedBoxWT5,
                              Expanded(
                                child: Container(
                                  margin: const EdgeInsets.only(top: 16),
                                  padding: const EdgeInsets.symmetric(
                                      vertical: 11, horizontal: 10),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    color: greyF4F5,
                                  ),
                                  child: Column(
                                    children: [
                                      Text_Widget(
                                          text: 'Weekly Average Consumption',
                                          fontSize: font10),
                                      sizedBoxHT3,
                                      Consumer<SalesExecutiveProvider>(
                                          builder: (context32,salesEx,_) {
                                            return Text_Widget(
                                              text:salesEx.customerAverageConsumption.toString(),
                                              fontSize: font16,
                                              fontweight: wt700,
                                              color: blue8ED0,
                                            );
                                          }
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT10,
                          Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text_Widget(
                                      text: "DSR Bottles",
                                      color: grey9B9B,
                                      fontSize: font12),
                                  sizedBoxHT5,
                                  Text_Widget(text: customerData.dsrBottles.toString(), fontSize: font14),
                                ],
                              ),
                              Row(
                                children: [
                                  InkWell(
                                    onTap: () {
                                      whatsappLaunch(number: customerData.customerPhone, message: '');
                                    },
                                    child: Image.asset(
                                      'assets/whatsAppButton.png',
                                      scale: 2.5,
                                    ),
                                  ),
                                  sizedBoxWT20,
                                  InkWell(
                                    onTap: () {
                                      launchUrl(Uri.parse("tel://${customerData.customerPhone}"));
                                    },
                                    child: Image.asset(
                                      'assets/callButton.png',
                                      scale: 2.3,
                                    ),
                                  ),
                                ],
                              )
                              // Expanded(
                              //   child: Row(
                              //     mainAxisAlignment: MainAxisAlignment.end,
                              //     children: [
                              //       InkWell(
                              //         onTap: () {
                              //           print('map Button clicked');
                              //           launchMaps(customerData.latitude,customerData.longitude);
                              //
                              //         },
                              //         child: Image.asset(
                              //           'assets/mapButton.png',
                              //           scale: 2.5,
                              //         ),
                              //       ),
                              //       sizedBoxWT20,
                              //       InkWell(
                              //         onTap: () {
                              //           whatsappLaunch(number: customerData.customerPhone, message: '');
                              //         },
                              //         child: Image.asset(
                              //           'assets/whatsAppButton.png',
                              //           scale: 2.5,
                              //         ),
                              //       ),
                              //       sizedBoxWT20,
                              //       InkWell(
                              //         onTap: () {
                              //           launchUrl(Uri.parse("tel://${customerData.customerPhone}"));
                              //         },
                              //         child: Image.asset(
                              //           'assets/callButton.png',
                              //           scale: 2.3,
                              //         ),
                              //       ),
                              //     ],
                              //   ),
                              // ),
                            ],
                          ),
                          sizedBoxHT10,
                          Text_Widget(
                              text: "Building Name",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,

                          Text_Widget(
                              text:customerData.buildingName, fontSize: font14),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Region",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text: customerData.region, fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Route",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text: customerData.route, fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Floor",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text: customerData.floor, fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Room Number",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text: customerData.roomNumber.isNotEmpty?customerData.roomNumber:'Nil', fontSize: font14),
                                  ],
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          // Expanded content
                          if (value.isExpanded)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: SizedBox(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            sizedBoxHT10,
                                            Text_Widget(
                                                text: "Bottle Price",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: "${customerData.customerPrice.toStringAsFixed(2)} AED",
                                                fontSize: font14),
                                          ],
                                        ),
                                      ),
                                    ),
                                    Expanded(
                                      child: SizedBox(
                                        child: Column(
                                          crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                          children: [
                                            sizedBoxHT10,
                                            Text_Widget(
                                                text: "Customer ID",
                                                color: grey9B9B,
                                                fontSize: font12),
                                            sizedBoxHT5,
                                            Text_Widget(
                                                text: customerData.customerId, fontSize: font14),
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                ),
                                Row(
                                  mainAxisAlignment:
                                  MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                        children: [
                                          sizedBoxHT10,
                                          Text_Widget(
                                              text: "Service Day",
                                              color: grey9B9B,
                                              fontSize: font12),
                                          sizedBoxHT5,
                                          Text_Widget(
                                              text: customerData.serviceDay.join(', '), fontSize: font14),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "WhatsApp Number",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(text: customerData.whatsappNumber, fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Email ID",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.email.isNotEmpty?customerData.email:'Nil', fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Location",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.location, fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Street Name",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.streetName, fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Main Road",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.mainRoad, fontSize: font14),
                                sizedBoxHT10,
                              ],
                            ),
                          InkWell(
                            onTap: () {
                              value.toggle(); // Toggle function from provider
                            },
                            child:  Container(
                                margin: const EdgeInsets.only(top: 8,bottom: 8),
                                padding: const EdgeInsets.all(4),
                                // width: width / 1.1,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(16),
                                  color: blueF3FF,
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    const Column(
                                      children: [
                                        Icon(
                                          Icons.keyboard_arrow_up_outlined,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                        Icon(
                                          Icons.keyboard_arrow_down_outlined,
                                          color: blue3F9D,
                                          size: 10,
                                        ),
                                      ],
                                    ),
                                    sizedBoxWT3,
                                    Text_Widget(
                                      text: value.isExpanded? 'View Less' : 'View More',
                                      fontSize: font11,
                                      color: blue3F9D,
                                      fontweight: wt500,
                                    ),
                                  ],
                                )),
                          ),
                        ],
                      ),
                    ),
                  );
                }),
                 sizedBoxHT20,
                Container(
                  width: width,
                  alignment: Alignment.centerLeft,
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: whiteFFFF,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text_Widget(
                        text: 'Delivery cancellation reason',
                        fontSize: font12,
                        fontweight: wt400,
                        color: black5454,
                      ),
                      sizedBoxH1,
                      Text_Widget(
                        text: customerData.cancelledReason,
                        fontSize: font14,
                        fontweight: wt400,
                        color: redF0303,
                      ),
                      sizedBoxHT15,
                      InkWell(
                        onTap: (){
                          showUpdateCustomerResponseDialog(context,customerData.billId,customerData.customerId);
                        },
                        child: Visibility(
                          visible: customerData.responseStatus=="PENDING",
                          child: PrimaryButtonWithIcon_Widget(
                              text: 'Update Response',
                              backgroundColor: violet3F9D,
                              fontSize: font13,
                              fontweight: wt500,
                              width: width ,
                              height: 37,
                              iconColor: violet3F9D,
                              onPressed: () {

                              }),
                        ),
                      ),

                    Visibility(
                      visible: customerData.responseStatus=="COMPLETED",
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text_Widget(
                            text: 'Follow up response',
                            fontSize: font12,
                            fontweight: wt400,
                            color: black5454,
                          ),
                          sizedBoxH1,
                          Text_Widget(
                            text: customerData.customerResponse,
                            fontSize: font14,
                            fontweight: wt400,
                            color: Colors.black,
                          ),
                          sizedBoxHT5,
                        ],
                      ),
                    ),
                      sizedBoxHT5,
                    ],
                  ),
                ),
                sizedBoxHT15,
                InkWell(
                  onTap: () {
                    callNext(
                      ConsumptionHistoryForSE(
                        customerId: customerData.customerId,
                        customerName: customerData.customerName,
                      ),
                      context,
                    );
                  },
                  child: Container(
                    width: width,
                    height: 44,
                    decoration: BoxDecoration(
                      color: blue3F9D,
                      borderRadius: BorderRadius.circular(22),
                      boxShadow: [
                        BoxShadow(
                          color: blue3F9D.withOpacity(0.25),
                          blurRadius: 6,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.history, color: Colors.white, size: 18),
                        sizedBoxWT8,
                        Text_Widget(
                          text: 'Consumption History',
                          fontSize: font13,
                          fontweight: wt600,
                          color: Colors.white,
                        ),
                      ],
                    ),
                  ),
                ),
                sizedBoxHT20,
              ],
            ),
          ),
        ),
      ),
    );
  }

  void showUpdateCustomerResponseDialog(BuildContext context,String billId,String customerId) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          backgroundColor: whiteFFFF,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: Padding(
            padding: const EdgeInsets.all(14.0),
            child: Consumer<SalesExecutiveProvider>(
              builder: (context32,salesExPro,child) {
                return Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                     Text(
                      'Update Customer Response',
                      style: GoogleFonts.poppins(
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 16),
                    TextField(
                      controller: salesExPro.cancelledResponseCt,
                      maxLines: 3,
                      decoration: InputDecoration(
                        hintText: 'Enter customer response',
                        hintStyle:GoogleFonts.poppins(color: Colors.grey,fontSize: 14,fontWeight: FontWeight.w400),
                        enabledBorder:  OutlineInputBorder(
                          borderSide: const BorderSide(color: cl9B9B9B),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        border:  OutlineInputBorder(
                          borderSide: const BorderSide(color: cl9B9B9B),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        contentPadding: const EdgeInsets.all(12),
                      ),
                    ),
                    const SizedBox(height: 20),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: OutlinedButton(
                            style: OutlinedButton.styleFrom(
                              side: const BorderSide(color: Colors.black12),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () => Navigator.pop(context),
                            child: const Text(
                              'Cancel',
                              style: TextStyle(
                                color: Colors.black,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: blue3F9D,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(25),
                              ),
                              padding: const EdgeInsets.symmetric(vertical: 12),
                            ),
                            onPressed: () {
                              String response = salesExPro.cancelledResponseCt.text.trim();
                              if (response.isNotEmpty) {
                                Navigator.pop(context);
                                salesExPro.updateCancelledResponse(billId,customerId);
                                Navigator.pop(context);

                              }else{
                                showSnackbar(context, 'Please enter the customer response');
                              }
                            },
                            child:  Text_Widget(
                              text: 'Submit',
                              fontSize: 14,color: Colors.white,
                              fontweight: wt600,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                );
              }
            ),
          ),
        );
      },
    );
  }

}
