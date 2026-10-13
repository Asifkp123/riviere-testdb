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
  const CancelledDeliveryDetailsScreen({super.key, required this.customerData});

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
                                      text: customerData.customerStatus.isNotEmpty
                                          ? customerData.customerStatus
                                          : 'Nil',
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: "Building Name",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: customerData.buildingName.isNotEmpty
                                            ? customerData.buildingName
                                            : 'Nil',
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 15),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text_Widget(
                                        text: "Building Number",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: customerData.buildingNumber.isNotEmpty
                                            ? customerData.buildingNumber
                                            : 'Nil',
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                            ],
                          ),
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
                                    Text_Widget(text: customerData.region.isNotEmpty ? customerData.region : 'Nil', fontSize: font14),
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
                                    Text_Widget(text: customerData.route.isNotEmpty ? customerData.route : 'Nil', fontSize: font14),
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
                                    Text_Widget(text: customerData.floor.isNotEmpty ? customerData.floor : 'Nil', fontSize: font14),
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
                                                text: customerData.customerId.isNotEmpty ? customerData.customerId : 'Nil', fontSize: font14),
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
                                              text: customerData.serviceDay.isNotEmpty ? customerData.serviceDay.join(', ') : 'Nil', fontSize: font14),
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
                                Text_Widget(text: customerData.whatsappNumber.isNotEmpty ? customerData.whatsappNumber : 'Nil', fontSize: font14),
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
                                    text: customerData.location.isNotEmpty ? customerData.location : 'Nil', fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Street Name",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.streetName.isNotEmpty ? customerData.streetName : 'Nil', fontSize: font14),
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Main Road",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: customerData.mainRoad.isNotEmpty ? customerData.mainRoad : 'Nil', fontSize: font14),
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

  void showUpdateCustomerResponseDialog(
      BuildContext context, String billId, String customerId) {
    String? selectedResponse;
    final TextEditingController otherReasonCt = TextEditingController();

    final List<String> responseOptions = [
      'Financial Constraints',
      'Dissatisfied with the delivery time',
      'Customer on vacation',
      'No need',
      'Already delivered',
      'Next week',
      'Call is not answered',
      'Switch off',
      'Gated Community/Building with no access',
      'Shift location',
      'Not available',
      'Wrong number',
      'Bottle loss',
      'Remainder',
      'Other reason',
    ];

    showDialog(
      context: context,
      builder: (context) {
        return StatefulBuilder(
          builder: (context, setState) {
            return Dialog(
              backgroundColor: whiteFFFF,
              insetPadding: const EdgeInsets.symmetric(horizontal: 20),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(22),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Consumer<SalesExecutiveProvider>(
                  builder: (context32, salesExPro, child) {
                    return SingleChildScrollView(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                        
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Update Customer Response',
                                      style: GoogleFonts.poppins(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: black0000,
                                      ),
                                    ),
                                    Text(
                                      'Select the customer follow-up response',
                                      style: GoogleFonts.poppins(
                                        fontSize: 11.5,
                                        fontWeight: FontWeight.w400,
                                        color: grey5454,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 18),
              
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14),
                              color: const Color(0xFFF8FAFC),
                              border: Border.all(
                                color: selectedResponse != null
                                    ? blue3F9D.withOpacity(0.5)
                                    : const Color(0xFFE2E8F0),
                                width: 1.2,
                              ),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.02),
                                  blurRadius: 4,
                                  offset: const Offset(0, 1),
                                ),
                              ],
                            ),
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 2),
                            child: DropdownButtonHideUnderline(
                              child: DropdownButton<String>(
                                isExpanded: true,
                                value: selectedResponse,
                                menuMaxHeight: 250,
                                dropdownColor: Colors.white,
                                borderRadius: BorderRadius.circular(16),
                                elevation: 8,
                                hint: Row(
                                  children: [
                                    const Icon(
                                      Icons.list_alt_rounded,
                                      size: 18,
                                      color: grey9B9B,
                                    ),
                                    const SizedBox(width: 8),
                                    Text(
                                      'Select response',
                                      style: GoogleFonts.poppins(
                                        color: grey9B9B,
                                        fontSize: 13,
                                        fontWeight: FontWeight.w400,
                                      ),
                                    ),
                                  ],
                                ),
                                icon: Container(
                                  padding: const EdgeInsets.all(4),
                                  decoration: BoxDecoration(
                                    color: selectedResponse != null
                                        ? blue3F9D.withOpacity(0.1)
                                        : Colors.grey.withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Icon(
                                    Icons.keyboard_arrow_down_rounded,
                                    color: selectedResponse != null
                                        ? blue3F9D
                                        : Colors.grey.shade600,
                                    size: 18,
                                  ),
                                ),
                                items: responseOptions.map((String option) {
                                  final bool isSelected =
                                      selectedResponse == option;
                                  return DropdownMenuItem<String>(
                                    value: option,
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                          vertical: 8, horizontal: 8),
                                      decoration: BoxDecoration(
                                        color: isSelected
                                            ? blue3F9D.withOpacity(0.08)
                                            : Colors.transparent,
                                        borderRadius: BorderRadius.circular(8),
                                      ),
                                      child: Row(
                                        children: [
                                          Icon(
                                            isSelected
                                                ? Icons.check_circle_rounded
                                                : Icons.radio_button_unchecked_rounded,
                                            size: 16,
                                            color: isSelected
                                                ? blue3F9D
                                                : Colors.grey.shade400,
                                          ),
                                          const SizedBox(width: 10),
                                          Expanded(
                                            child: Text(
                                              option,
                                              style: GoogleFonts.poppins(
                                                fontSize: 13,
                                                fontWeight: isSelected
                                                    ? FontWeight.w600
                                                    : FontWeight.w400,
                                                color: isSelected
                                                    ? blue3F9D
                                                    : black0000,
                                              ),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  );
                                }).toList(),
                                selectedItemBuilder: (BuildContext context) {
                                  return responseOptions.map((String option) {
                                    return Row(
                                      children: [
                                        const Icon(
                                          Icons.check_circle_outline_rounded,
                                          size: 18,
                                          color: blue3F9D,
                                        ),
                                        const SizedBox(width: 8),
                                        Expanded(
                                          child: Text(
                                            option,
                                            style: GoogleFonts.poppins(
                                              fontSize: 13,
                                              fontWeight: FontWeight.w500,
                                              color: black0000,
                                            ),
                                            overflow: TextOverflow.ellipsis,
                                          ),
                                        ),
                                      ],
                                    );
                                  }).toList();
                                },
                                onChanged: (String? newValue) {
                                  setState(() {
                                    selectedResponse = newValue;
                                    if (newValue != 'Other reason') {
                                      otherReasonCt.clear();
                                    }
                                  });
                                },
                              ),
                            ),
                          ),
                          if (selectedResponse == 'Other reason') ...[
                            const SizedBox(height: 14),
                            Text(
                              'Specify Reason',
                              style: GoogleFonts.poppins(
                                fontSize: 12.5,
                                fontWeight: FontWeight.w500,
                                color: black0000,
                              ),
                            ),
                            const SizedBox(height: 6),
                            Container(
                              decoration: BoxDecoration(
                                color: const Color(0xFFF8FAFC),
                                borderRadius: BorderRadius.circular(14),
                                border: Border.all(
                                    color: const Color(0xFFE2E8F0), width: 1.2),
                              ),
                              child: TextField(
                                controller: otherReasonCt,
                                maxLines: 3,
                                style: GoogleFonts.poppins(
                                    fontSize: 13, color: black0000),
                                decoration: InputDecoration(
                                  hintText: 'Type your reason here...',
                                  hintStyle: GoogleFonts.poppins(
                                    color: grey9B9B,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w400,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: const EdgeInsets.all(12),
                                ),
                              ),
                            ),
                          ],
                          const SizedBox(height: 22),
                          Row(
                            children: [
                              Expanded(
                                child: OutlinedButton(
                                  style: OutlinedButton.styleFrom(
                                    side: const BorderSide(
                                        color: Color(0xFFE2E8F0)),
                                    backgroundColor: const Color(0xFFF8FAFC),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 13),
                                  ),
                                  onPressed: () => Navigator.pop(context),
                                  child: Text(
                                    'Cancel',
                                    style: GoogleFonts.poppins(
                                      color: Colors.black87,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(width: 12),
                              Expanded(
                                child: ElevatedButton(
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: blue3F9D,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 13),
                                  ),
                                  onPressed: () {
                                    if (selectedResponse == null ||
                                        selectedResponse!.isEmpty) {
                                      showSnackbar(context,
                                          'Please select a customer response');
                                      return;
                                    }

                                    String finalResponse = selectedResponse!;
                                    if (selectedResponse == 'Other reason') {
                                      final customReason =
                                          otherReasonCt.text.trim();
                                      if (customReason.isEmpty) {
                                        showSnackbar(context,
                                            'Please enter the reason');
                                        return;
                                      }
                                      finalResponse = customReason;
                                    }

                                    salesExPro.cancelledResponseCt.text =
                                        finalResponse;
                                    Navigator.pop(context);
                                    salesExPro.updateCancelledResponse(
                                        billId, customerId);
                                    Navigator.pop(context);
                                  },
                                  child: Text(
                                    'Submit',
                                    style: GoogleFonts.poppins(
                                      fontSize: 13,
                                      color: Colors.white,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }

}
