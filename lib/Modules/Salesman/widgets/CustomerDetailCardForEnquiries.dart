import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
// import 'package:provider/provider.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/Provider/Driver_provider.dart';
import 'package:riviere/Modules/Sales%20Executive/Dialogs/showMarkVacationDialog.dart';
// import 'package:riviere/Modules/Salesman/controllers/customerDetailScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/views/EditCustomerProfileScreen/editCustomerDetails.dart';
import '../../../../../../Constants/SizedBox.dart';
import '../../../../../../Constants/fontSize.dart';
import '../../../../../../Constants/fontWeights.dart';
import '../../../../../../Constants/myColors.dart';
import '../../../../../../Providers/MainProvider.dart';
import '../../../../../../Widgets/appbarWidgets/appbar_Widget.dart';
import '../../../../../../Widgets/textWidget/texts_Widget.dart';
import '../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../Widgets/buttonWidgets/secondaryButton_Widget.dart';
// import '../controllers/customerDetailScreenController.dart';
import '../controllers/customerDetailScreenController.dart';
import '../views/customerScreen/views/PhoneOrderFroCustomer/PhoneOrderCustomer.dart';
import '../views/customerScreen/views/customerAddEnquiryScreen/salesDetailsScreen_salesman.dart';
import 'EditCustomerProfileSalesMenEnquiries.dart';

class CustomerDetailsScreenForSalesmanForEnqiries extends StatelessWidget {
  CustomerDetailsScreenForSalesmanForEnqiries(
      {super.key, this.showEditButton = false});
  final bool? showEditButton;
  TextEditingController remarkController = TextEditingController();
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Customer Details',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Consumer<MainProvider>(builder: (context, value, child) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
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
                            CircleAvatar(
                              radius: 22,
                              backgroundColor: whiteFFFF,
                              backgroundImage:
                                  AssetImage('assets/icons/person2_Icon.png'),
                            ),
                          ],
                        ),
                        sizedBoxWT10,
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                              text: 'Muhammed Al Waris P ',
                              fontSize: font14,
                              fontweight: wt500,
                            ),
                            Text_Widget(
                              text: '+0548392361',
                              fontSize: font14,
                            ),
                            sizedBoxHT5,
                            Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 20, vertical: 6),
                              decoration: BoxDecoration(
                                color: blueF3FF,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Row(
                                children: [
                                  // const Icon(
                                  //   Icons.person_2_outlined,
                                  //   color: blue3F9D,
                                  //   size: 12,
                                  // ),
                                  Padding(
                                    padding: const EdgeInsets.only(left: 2),
                                    child: Text_Widget(
                                      text: 'Residence Customer',
                                      fontSize: font12,
                                      color: blue3F9D,
                                      fontweight: wt500,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ],
                        ),
                        Spacer(),
                        showEditButton == true
                            ? IconTextButton_WidgetForSalseMen(
                                image: 'assets/icons/edit_Icon.png',
                                label: 'Edit',
                                onPressed: () {
                                  // callNext(
                                  //     EditCustomerProfileScreen(), context);
                                  callNext(EditCustomerProfileScreenSales(),
                                      context);
                                },
                                backgroundColor: blue8ED0,
                                iconColor: whiteFFFF,
                                width: 70,
                                height: 30,
                                borderRadius: 4,
                              )
                            : SizedBox(),
                      ],
                    ),

                    // Row(
                    //   children: [
                    //     FittedBox(
                    //       child: Container(
                    //         margin: const EdgeInsets.only(top: 16),
                    //         padding: const EdgeInsets.symmetric(
                    //             vertical: 11, horizontal: 20),
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(14),
                    //           color: greyF4F5,
                    //         ),
                    //         child: Column(
                    //           children: [
                    //             Text_Widget(
                    //                 text: 'Customer Status', fontSize: font10),
                    //             sizedBoxHT3,
                    //             Text_Widget(
                    //               text: 'Active',
                    //               fontSize: font16,
                    //               fontweight: wt700,
                    //               color: greenCB00,
                    //             )
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //     sizedBoxWT5,
                    //     Expanded(
                    //       child: Container(
                    //         margin: const EdgeInsets.only(top: 16),
                    //         padding: const EdgeInsets.symmetric(
                    //             vertical: 11, horizontal: 10),
                    //         decoration: BoxDecoration(
                    //           borderRadius: BorderRadius.circular(14),
                    //           color: greyF4F5,
                    //         ),
                    //         child: Column(
                    //           children: [
                    //             Text_Widget(
                    //                 text: 'Weekly Average Consumption',
                    //                 fontSize: font10),
                    //             sizedBoxHT3,
                    //             Text_Widget(
                    //               text: '2',
                    //               fontSize: font16,
                    //               fontweight: wt700,
                    //               color: blue8ED0,
                    //             ),
                    //           ],
                    //         ),
                    //       ),
                    //     ),
                    //   ],
                    // ),
                    sizedBoxHT20,
                    Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text_Widget(
                                text: "Five Gallon Bottle Price",
                                color: grey9B9B,
                                fontSize: font12),
                            sizedBoxHT5,
                            Text_Widget(text: "6.5 AED", fontSize: font14),
                          ],
                        ),
                        Expanded(
                          child: Consumer<DriverProvider>(
                              builder: (context1, value1, child) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.end,
                              children: [
                                InkWell(
                                  onTap: () {
                                    value1.launchGoogleMaps();
                                  },
                                  child: Image.asset(
                                    'assets/mapButton.png',
                                    scale: 2.5,
                                  ),
                                ),
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () {
                                    print('whatapp Button clicked');
                                    value1.launchWhatsApp();
                                  },
                                  child: Image.asset(
                                    'assets/whatsAppButton.png',
                                    scale: 2.55,
                                  ),
                                ),
                                sizedBoxWT10,
                                InkWell(
                                  onTap: () {
                                    print('call Button clicked');
                                    value1.launchPhoneDialer();
                                  },
                                  child: Image.asset(
                                    'assets/callButton.png',
                                    scale: 2.5,
                                  ),
                                ),
                              ],
                            );
                          }),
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
                        text: "Shadhiya STC Building", fontSize: font14),

                    sizedBoxHT5,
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
                              Text_Widget(text: "Dubai", fontSize: font14),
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
                              Text_Widget(text: "105", fontSize: font14),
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
                              Text_Widget(text: "12", fontSize: font14),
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
                              Text_Widget(text: "313", fontSize: font14),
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
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Follow Up Date",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "10/12/2024", fontSize: font14),
                                  ],
                                ),
                              ),
                            ],
                          ),
                          sizedBoxHT20,
                          Text_Widget(
                              text: "WhatsApp Number",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "+027741491", fontSize: font14),
                          sizedBoxHT20,
                          Text_Widget(
                              text: "Email ID",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(
                              text: "customer@gmail.com", fontSize: font14),
                          sizedBoxHT20,
                          Text_Widget(
                              text: "Location",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Location Name", fontSize: font14),
                          sizedBoxHT20,
                          Text_Widget(
                              text: "Street Name",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Street Name", fontSize: font14),
                          sizedBoxHT20,
                          Text_Widget(
                              text: "Main Road",
                              color: grey9B9B,
                              fontSize: font12),
                          sizedBoxHT5,
                          Text_Widget(text: "Road Name", fontSize: font14),
                          sizedBoxHT10,
                          Row(
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Required Bottles",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(text: "5", fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 6.55,
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Required Dispensers ",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(text: "1", fontSize: font14),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Previous Supplier ",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "Rainbow Water LLC",
                                        fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 3.88,
                              ),
                              // SizedBox(
                              //   child: Column(
                              //     crossAxisAlignment: CrossAxisAlignment.start,
                              //     // mainAxisAlignment: MainAxisAlignment.center,
                              //     children: [
                              //       sizedBoxHT10,
                              //       Text_Widget(
                              //           text: "Customer ID",
                              //           color: grey9B9B,
                              //           fontSize: font12),
                              //       sizedBoxHT5,
                              //       Text_Widget(
                              //           text: "12313", fontSize: font14),
                              //     ],
                              //   ),
                              // )
                            ],
                          ),
                          sizedBoxHT10,
                          Row(
                            // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              SizedBox(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sizedBoxHT10,
                                    Text_Widget(
                                        text: "Current Price",
                                        color: grey9B9B,
                                        fontSize: font12),
                                    sizedBoxHT5,
                                    Text_Widget(
                                        text: "6 AED", fontSize: font14),
                                  ],
                                ),
                              ),
                              SizedBox(
                                width: width / 4.88,
                              ),
                              Expanded(
                                child: SizedBox(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    // mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      sizedBoxHT10,
                                      Text_Widget(
                                          text: "Current Weekly Consumption",
                                          color: grey9B9B,
                                          fontSize: font12),
                                      sizedBoxHT5,
                                      Text_Widget(
                                          text: "313", fontSize: font14),
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                          sizedBoxHT10,
                          SizedBox(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sizedBoxHT10,
                                Text_Widget(
                                    text: "Remarks",
                                    color: grey9B9B,
                                    fontSize: font12),
                                sizedBoxHT5,
                                Text_Widget(
                                    text: "Proffered deliver time 8 AM - 12 PM",
                                    fontSize: font14),
                              ],
                            ),
                          ),
                        ],
                      ),

                    InkWell(
                      onTap: () {
                        value.toggle(); // Toggle function from provider
                      },
                      child: Container(
                          margin: EdgeInsets.symmetric(vertical: 8),
                          padding: const EdgeInsets.all(5),
                          width: width / 1.2,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: greyF4F5,
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text_Widget(
                                text: value.isExpanded
                                    ? 'View Less'
                                    : 'View More',
                                fontSize: font16,
                                color: blue3F9D,
                              ),
                            ],
                          )),
                    ),
                  ],
                ),
              );
            }),
            Consumer<CustomerDetailsProvider>(
                builder: (context1, value, child) {
              return Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                ),
                child: Container(
                  padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(20.0),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Text_Widget(
                          text: 'Update Next Follow Up ',
                          fontSize: font14,
                          fontweight: wt600,
                        ),
                      ),
                      const SizedBox(height: 25),

                      /// From Date
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Next Follow Up Date',
                          fontSize: font12,
                          color: grey5454,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            vertical: 5, horizontal: 12),
                        height: height / 18.7,
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteF4F4,
                        ),
                        child: const CalendarTextfield_MarckVacationDate(),
                      ),

                      sizedBoxHT20,

                      /// To Date
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text_Widget(
                          text: 'Remark',
                          fontSize: font12,
                          color: grey5454,
                        ),
                      ),
                      sizedBoxHT5,

                      /// Remarks
                      Container(
                        height: height / 18.7,
                        width: width / 1.1,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(14),
                          color: whiteF4F4,
                        ),
                        child: TextFormField(
                          controller: remarkController,
                          textAlign: TextAlign.start,
                          keyboardType: TextInputType.name,
                          decoration: InputDecoration(
                            hintText: 'Demo Remark',
                            hintStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                color: grey5454,
                                fontSize: font12,
                                fontWeight: wt400,
                              ),
                            ),
                            labelStyle: GoogleFonts.poppins(
                              textStyle: TextStyle(
                                fontSize: font14,
                                color: black0000,
                              ),
                            ),
                            contentPadding: EdgeInsets.symmetric(
                                vertical: 6, horizontal: 12),
                            floatingLabelBehavior: FloatingLabelBehavior.always,
                            border: OutlineInputBorder(
                              borderSide: BorderSide.none,
                            ),
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter Remarks';
                            }
                            return null;
                          },
                        ),
                      ),
                      sizedBoxHT20,

                      /// Buttons
                      Row(
                        children: [
                          Expanded(
                            child: SecondaryButton_Widget(
                              text: 'Cancel',
                              fontSize: font14,
                              onPressed: () {
                                // Handle cancel button action
                              },
                              width: width / 3,
                            ),
                          ),
                          sizedBoxWT5,
                          Expanded(
                            child: PrimaryButton_Widget(
                              text: 'Update',
                              fontSize: font14,
                              onPressed: () {
                                remarkController.clear();
                                value.clearField();
                              },
                              width: width / 3,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              );
            }),
            sizedBoxHT20,
            InkWell(
              onTap: () {
                callNext(PhoneOrderScreenCustomer(), context);
              },
              child: Container(
                width: width / 1.09,
                padding: EdgeInsets.symmetric(horizontal: 14, vertical: 10),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20.0),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    sizedBoxHT5,
                    Text_Widget(
                      text: "Follow-Up History",
                      fontSize: font15,
                      fontweight: wt500,
                    ),
                    sizedBoxHT10,
                    Text_Widget(
                      text: "Remarks",
                      color: grey9B9B,
                      fontSize: font12,
                      fontweight: wt400,
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: "Demo Remark",
                      fontSize: font14,
                      fontweight: wt400,
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: "18-10-2025  10:00 AM",
                      color: black5454,
                      fontSize: font12,
                      fontweight: wt400,
                    ),
                    // second date.......
                    sizedBoxHT20,
                    sizedBoxHT10,
                    Text_Widget(
                      text: "Remarks",
                      color: grey9B9B,
                      fontSize: font12,
                      fontweight: wt400,
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: "Demo Remark",
                      fontSize: font14,
                      fontweight: wt400,
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: "14-10-2025  10:00 AM",
                      color: black5454,
                      fontSize: font12,
                      fontweight: wt400,
                    ),

                    // 3rd date.......
                    sizedBoxHT20,
                    sizedBoxHT10,
                    Text_Widget(
                      text: "Remarks",
                      color: grey9B9B,
                      fontSize: font12,
                      fontweight: wt400,
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: "Demo Remark",
                      fontSize: font14,
                      fontweight: wt400,
                    ),
                    sizedBoxHT5,
                    Text_Widget(
                      text: "12-10-2025  10:00 AM",
                      color: black5454,
                      fontSize: font12,
                      fontweight: wt400,
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              height: 15,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 2),
              child: Container(
                padding: EdgeInsets.only(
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
            ),
            sizedBoxHT15,
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: SizedBox(
                width: width,
                height: 45,
                child: PrimaryButton_Widget(
                  text: "Continue",
                  onPressed: () {
                    callNext(SalesDetailsScreen_salesman(), context);
                  },
                ),
              ),
            ),
            sizedBoxHT10,
          ],
        ),
      ),
    );
  }
}

class CalendarTextfield_MarckVacationDate extends StatelessWidget {
  final String? label;
  final Color? iconColor;

  const CalendarTextfield_MarckVacationDate({
    super.key,
    this.label,
    this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Consumer<CustomerDetailsProvider>(
      builder: (context, value1, child) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 8.0),
          child: InkWell(
            onTap: () {
              onTapFunction(context, value1);
            },
            child: TextField(
              onTap: () {
                onTapFunction(context, value1);
              },
              readOnly: true,
              style: GoogleFonts.poppins(
                textStyle: TextStyle(
                  fontSize: font14,
                  color: black0000,
                ),
              ),
              controller: value1.marckVacationfromDate, // ✅ Use correctly
              decoration: InputDecoration(
                contentPadding: EdgeInsets.only(bottom: 8),
                hintText: label,
                focusedBorder: InputBorder.none,
                enabledBorder: InputBorder.none,
                errorBorder: InputBorder.none,
                disabledBorder: InputBorder.none,
                suffixIcon: Icon(
                  Icons.calendar_month_outlined,
                  color: Colors.black,
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  void onTapFunction(
      BuildContext context, CustomerDetailsProvider value1) async {
    DateTime? pickedDate = await showDatePicker(
      context: context,
      lastDate: DateTime(9999),
      firstDate: DateTime(2015),
      initialDate: DateTime.now(),
    );

    if (pickedDate != null) {
      value1.marckVacationfromDate.text =
          DateFormat('dd-MM-yyyy').format(pickedDate);
    }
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
        activeColor: whiteFFFF,
        inactiveThumbColor: whiteFFFF,
        inactiveTrackColor: grey9F9F,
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
