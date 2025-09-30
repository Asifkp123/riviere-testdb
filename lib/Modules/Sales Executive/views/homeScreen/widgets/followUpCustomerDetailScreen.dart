import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/General%20Manager(Web)/Views/Store/storeOperator/showAddStoreOperatorDialog.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/salesExecutiveHomeScreenProvider.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/EditCustomerProfileScreen/editCustomerDetails.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/sales_details_screen.dart';
import 'package:riviere/Providers/MainProvider.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/iconTextButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../controller/salesExecutiveProvider.dart';
import '../../../models/customerDetailsModel.dart';

class FollowUpCustomerDetailsScreen extends StatelessWidget {
  final CustomerDetailsModel customerData;
  String addedById;
  String addedByName;
  String addedByPhone;
   FollowUpCustomerDetailsScreen({
    super.key,
    required this.customerData,
    required this.addedById,required this.addedByName,required this.addedByPhone
  });

  @override
  Widget build(BuildContext context) {
    final dateProvider = Provider.of<SalesExecutiveHomeScreenProvider>(context);
    TextEditingController _dateController = TextEditingController(text: dateProvider.formattedDate);
    final TextEditingController remarkController = TextEditingController();
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        backgroundColor: whiteFFFF,
        title: 'Customer Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<MainProvider>(builder: (context56, value, child) {
              return InkWell(
                onTap: () {
                  value.toggle(); // Toggle function from provider
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                  margin: const EdgeInsets.all(16),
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
                                backgroundImage:
                                    AssetImage('assets/icons/person2_Icon.png'),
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
                                text:customerData.customerPhone,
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
                                        text:customerData.classification,
                                        fontSize: font10,
                                        color: blue3F9D,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Spacer(),
                          IconTextButton_Widget(
                            image: 'assets/icons/edit_Icon.png',
                            label: 'Edit',
                            onPressed: () {
                              callNext(EditCustomerProfileScreen(), context);
                            },
                            backgroundColor: blue8ED0,
                            iconColor: whiteFFFF,
                            width: 70,
                            height: 30,
                            borderRadius: 4,
                          ),
                        ],
                      ),

                      sizedBoxHT10,
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Bottle Price",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "${customerData.customerPrice.toStringAsFixed(1)} AED", fontSize: font14),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Expanded(
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    print('map Button clicked');
                                    launchMaps(customerData.latitude,customerData.longitude);
                                  },
                                  child: Image.asset(
                                    'assets/mapButton.png',
                                    scale: 2.5,
                                  ),
                                ),
                                sizedBoxWT20,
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
                            ),
                          ),
                        ],
                      ),
                      sizedBoxHT10,
                      Text_Widget(
                          text: "Building Name",
                          color: grey9B9B,
                          fontSize: font12),
                      sizedBoxHT5,

                      Text_Widget(
                          text: customerData.buildingName, fontSize: font14),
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
                                Text_Widget(text: customerData.roomNumber, fontSize: font14),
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
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "FollowUp Date",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Consumer<SalesExecutiveProvider>(
                                    builder: (context23,provider,child) {
                                      return Text_Widget(
                                          text:provider.outputDateFormat.format(customerData.followUpDate!) , fontSize: font14);
                                    }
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
                                text: customerData.email, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Location",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.buildingLocation, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Street Name",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text:customerData.streetName, fontSize: font14),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Main Road",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: customerData.mainRoad, fontSize: font14),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Required Bottles",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(text: customerData.requiredBottles.toString(), fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Required Dispensers",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(text:customerData.noOfDispensers.toString(), fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Previous Supplier",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.previousSupplier, fontSize: font14),
                            sizedBoxHT10,
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Current Price",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: "${customerData.currentPrice.toStringAsFixed(2)} AED", fontSize: font14),
                                    ],
                                  ),
                                ),
                                SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Current Weekly Consumption",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: customerData.weeklyConsumption.toString(), fontSize: font14),
                                    ],
                                  ),
                                )
                              ],
                            ),
                            sizedBoxHT10,
                            Text_Widget(
                                text: "Remarks",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(
                                text: customerData.remarks,
                                fontSize: font14),
                          ],
                        ),

                      Align(
                        alignment: Alignment.centerRight,
                        child: InkWell(
                            onTap: () {
                              value.toggle(); // Toggle function from provider
                            },
                            child: Text_Widget(
                              text:
                                  value.isExpanded ? "Show Less" : "Show More",
                              fontSize: 16,
                              color: blue3F9D,
                              fontweight: wt500,
                            )),
                      ),
                    ],
                  ),
                ),
              );
            }),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              margin: const EdgeInsets.symmetric(horizontal: 16),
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
                  Align(
                    alignment: Alignment.center,
                    child: Text_Widget(
                      text: " Update Next Follow-Up",
                      fontSize: font15,
                      fontweight: wt600,
                    ),
                  ),
                  sizedBoxHT15,
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text_Widget(
                      text: "Next Follow Up Date",
                      color: grey5454,
                      fontSize: font14,
                      fontweight: wt400,
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      TextFormField(
                        readOnly: true,
                        onTap: () => dateProvider.pickDate(context),
                        controller: _dateController, //
                        style: TextStyle(
                            fontWeight: FontWeight.w400, fontSize: 14),
                        decoration: InputDecoration(
                          fillColor: Colors.grey[200],
                          filled: true,
                          hintText: 'Select Date',
                          suffixIcon: InkWell(
                            onTap: () => dateProvider.pickDate(context),
                            child: Icon(
                              Icons.calendar_month_outlined,
                              color: Colors.black,
                            ),
                          ),
                          border: OutlineInputBorder(
                            borderSide: BorderSide.none,
                            borderRadius: BorderRadius.circular(14),
                          ),
                        ),
                      ),
                    ],
                  ),
                  sizedBoxHT10,
                  Padding(
                    padding: const EdgeInsets.only(left: 8.0),
                    child: Text_Widget(
                      text: "Remark",
                      color: grey5454,
                      fontSize: font14,
                      fontweight: wt400,
                    ),
                  ),
                  TextField(
                    //controller: remarkController,
                    decoration: InputDecoration(
                      fillColor: whiteF4F4,
                      filled: true,
                      hintStyle: TextStyle(
                          color: grey5454, fontSize: 14, fontWeight: wt400),
                      hintText: 'Demo Remark',
                      border: OutlineInputBorder(
                          borderSide: BorderSide.none,
                          borderRadius: BorderRadius.circular(14)),
                    ),
                  ),
                  sizedBoxHT10,
                  Row(
                    children: [
                      Expanded(
                          child: SecondaryButton_Widget(
                              text: 'Clear',
                              onPressed: () {
                                _dateController.clear();
                                remarkController.clear();
                              })),
                      sizedBoxWT10,
                      Expanded(
                          child: PrimaryButton_Widget(
                              text: 'Update',
                              onPressed: () {
                                dateProvider.updateShowEditButton();
                              }))
                    ],
                  )
                ],
              ),
            ),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              margin: const EdgeInsets.all(16),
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
                  Text_Widget(
                    text: "Follow-Up History",
                    fontSize: font16,
                    fontweight: wt500,
                  ),
                  sizedBoxHT10,
                  Text_Widget(
                      text: "Remark", color: grey9B9B, fontSize: font12),
                  Text_Widget(text: "Demo Remark", fontSize: font14),
                  Text_Widget(
                      text: DateFormat('dd-MM-yyyy hh:mm a')
                          .format(DateTime.now()),
                      color: grey5454,
                      fontSize: font12),
                  sizedBoxHT10,
                  Text_Widget(
                      text: "Remark", color: grey9B9B, fontSize: font12),
                  Text_Widget(text: "Demo Remark", fontSize: font14),
                  Text_Widget(
                      text: DateFormat('dd-MM-yyyy hh:mm a')
                          .format(DateTime.now()),
                      color: grey5454,
                      fontSize: font12),
                  sizedBoxHT10,
                  Text_Widget(
                      text: "Remark", color: grey9B9B, fontSize: font12),
                  Text_Widget(text: "Demo Remark", fontSize: font14),
                  Text_Widget(
                      text: DateFormat('dd-MM-yyyy hh:mm a')
                          .format(DateTime.now()),
                      color: grey5454,
                      fontSize: font12),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.only(
                left: 16.0,
              ),
              margin: EdgeInsets.symmetric(
                horizontal: 15,
              ),
              height: height / 18.7,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(14),
                color: whiteFFFF,
              ),
              child: Row(
                //mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Row(
                    children: [
                      Image.asset(
                        'assets/notfolloup.png',
                        scale: 2,
                      ),
                      const SizedBox(width: 10),
                      Text_Widget(
                        text: 'Follow-Up Not Required',
                        fontSize: font12,
                      )
                    ],
                  ),
                  const Spacer(),
                  EnableSwitch_Widget1(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(16),
        child: PrimaryButton_Widget(
            text: 'Continue',
            width: width / 1.1,
            onPressed: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => SalesDetailsScreen(customerData: CustomerDetailsModel.dummy(),addedByPhone: addedByPhone,addedById: addedById,addedByName: addedByName, fromWhere: '', phoneOrderId: '', userDesignation: '', fromShiftLocation: '',),
                  ));
            }),
      ),
    );
  }
}

class EnableSwitch_Widget1 extends StatefulWidget {
  const EnableSwitch_Widget1({super.key});

  @override
  _EnableSwitch_Widget1State createState() => _EnableSwitch_Widget1State();
}

class _EnableSwitch_Widget1State extends State<EnableSwitch_Widget1> {
  bool isSwitched = false; // Manage state internally

  void toggleSwitch(bool value) {
    setState(() {
      isSwitched = value;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Transform.scale(
      scale: 0.5,
      child: Switch(
        value: isSwitched,
        onChanged: toggleSwitch,
        activeColor: whiteFFFF, // Color when the switch is on
        inactiveThumbColor: whiteFFFF, // Color of the thumb when off
        inactiveTrackColor: grey9F9F, // Color of the track when off
        trackColor: WidgetStateProperty.resolveWith<Color?>(
          (Set<WidgetState> states) {
            if (states.contains(WidgetState.selected)) {
              return red30000; // Color of the track when on
            }
            return grey9F9F; // Color of the track when off
          },
        ),
      ),
    );
  }
}
