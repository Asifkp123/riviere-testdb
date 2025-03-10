import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Driver/orderCancellation.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderCard_salesExicutive.dart';
import 'package:riviere/Modules/Salesman/controllers/salesmanHomeScreenController.dart';
import 'package:riviere/Modules/Salesman/views/customerScreen/widgets/salesmanCustomerdDetailCard.dart';
import 'package:riviere/Modules/Salesman/views/homeScreen/views/phoneOrderScreen/phoneOrderScreen.dart';
import 'package:riviere/Modules/Salesman/widgets/orderCancellation_ForSalesman.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';
import 'package:riviere/Widgets/textformfieldWidgets/TextFormField_Widget.dart';

import '../../../../../Driver/views/homeScreen.dart/views/phoneOrderScreen/view/widget/salesDetailsContainer_Widget.dart';
import '../../../../../Sales Executive/models/customerDetailsModel.dart';
// import 'provider/phone_order_provider.dart';

class PhoneOrderScreen2 extends StatefulWidget {
  final String customerType;
  final CustomerDetailsModel customerData;

  const PhoneOrderScreen2({super.key, required this.customerType,required this.customerData});

  @override
  State<PhoneOrderScreen2> createState() => _PhoneOrderScreen2State();
}

class _PhoneOrderScreen2State extends State<PhoneOrderScreen2> {
  String? selectedDate;
  String? selectedTime;
  final List<String> timeOptions = [
    '9:00 AM - 11:00 AM',
    '11:00 AM - 1:00 PM',
    '2:00 PM - 4:00 PM',
    '4:00 PM - 6:00 PM'
  ];
  @override
  Widget build(BuildContext context) {
    final phoneOrderProvider = Provider.of<SalesmenHomescreenProvider>(context);

    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        height: 66,
        onBackPressed: () {
          Navigator.pop(context);
        },
        title: "Phone Orders",
      ),
      body: Padding(
        padding: const EdgeInsets.all(11.0),
        child: ListView(
          children: [
             SalesDetailsContainer_Widget(customerData: widget.customerData,),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final DateTime? pickedDate = await showDatePicker(
                        context: context,
                        initialDate: DateTime.now(),
                        firstDate:
                            DateTime(2000), // Earliest date the user can pick
                        lastDate: DateTime.now(), // Latest date is today
                      );

                      if (pickedDate != null) {
                        setState(() {
                          selectedDate =
                              DateFormat('dd-MM-yyyy').format(pickedDate);
                        });
                      }
                    },
                    child: SelectDateTimeContainer(
                      text: selectedDate ?? 'Select Date',
                      icon: const Icon(
                        Icons.calendar_month_outlined,
                        size: 18,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 6),
                // Expanded(
                //   child: SelectDateTimeContainer(
                //     text: 'Delivery Time',
                //     icon: const Icon(
                //       Icons.keyboard_arrow_down,
                //       size: 20,
                //     ),
                //   ),
                // ),
                Expanded(
                  child: Container(
                    height: 44,
                    padding: const EdgeInsets.symmetric(horizontal: 15),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(13),
                    ),
                    child: Theme(
                      data: Theme.of(context).copyWith(
                        popupMenuTheme: PopupMenuThemeData(
                          position: PopupMenuPosition.under,
                        ),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: DropdownButton<String>(
                          value: selectedTime,
                          isExpanded: true, // Added this
                          hint: Center(
                            // Wrapped with Center
                            child: Text(
                              'Delivery Time',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                fontWeight: FontWeight.w400,
                              ),
                            ),
                          ),
                          icon: const Icon(
                            Icons.keyboard_arrow_down,
                            size: 20,
                          ),
                          dropdownColor: whiteFFFF,
                          menuMaxHeight: 200,
                          alignment:
                              AlignmentDirectional.center, // Changed to center
                          items: timeOptions.map((String time) {
                            return DropdownMenuItem<String>(
                              value: time,
                              child: Text(
                                time,
                                style: const TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              selectedTime = newValue;
                            });
                          },
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 15),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 24),
              decoration: BoxDecoration(
                color: whiteFFFF,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text_Widget(
                        text: 'Five Gallon Bottle',
                        fontSize: font16,
                        fontweight: wt500,
                        color: blue3F9D,
                      ),
                      Text_Widget(
                        text: '${widget.customerData.fiveGallonBottle!.facilityPrice} AED / Bottle',
                        fontSize: font16,
                        fontweight: FontWeight.w500,
                        color: blue3F9D,
                      ),
                    ],
                  ),
                  sizedBoxHT20,
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            CupertinoIcons.tag,
                            size: 24,
                            color: black0000,
                          ),
                          sizedBoxWT20,
                          Text_Widget(
                            text: 'Sales',
                            fontSize: font16,
                            fontweight: wt600,
                          ),
                        ],
                      ),
                      SizedBox(
                        width: 107,
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            InkWell(
                              onTap: phoneOrderProvider.decrementSale,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.minus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                            Text_Widget(
                              text: '${phoneOrderProvider.saleCount}',
                              fontSize: font22,
                              fontweight: wt500,
                            ),
                            InkWell(
                              onTap: phoneOrderProvider.incrementSale,
                              child: const CircleAvatar(
                                radius: 15,
                                backgroundColor: blueF3FF,
                                child: Icon(
                                  CupertinoIcons.plus,
                                  color: blue3F9D,
                                  size: 18,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 6),
            Column(
              children: [
                Align(
                  alignment: const Alignment(-0.88, 0),
                  child: Text(
                    'Remarks',
                    style: GoogleFonts.poppins(
                        textStyle: TextStyle(
                            color: grey5454,
                            fontSize: font13,
                            fontWeight: wt400)),
                  ),
                ),
                const SizedBox(
                  height: 2,
                ),
                TextFormField(
                  decoration: InputDecoration(
                    contentPadding: EdgeInsets.symmetric(horizontal: 10),
                    fillColor: whiteFFFF,
                    filled: true,
                    border: OutlineInputBorder(
                      borderSide: BorderSide.none,
                      borderRadius: BorderRadius.circular(14),
                    ),
                    hintStyle: TextStyle(
                      color: Colors.grey,
                      fontSize: 14,
                    ),
                  ),
                  style: GoogleFonts.poppins(
                    fontSize: 14,
                    fontWeight: FontWeight.w400,
                  ),
                  maxLines: 1,
                ),
              ],
            ),
            const SizedBox(height: 6),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 10, left: 10, right: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: SecondaryButton_Widget(
                text: 'Cancel',
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => orderCancellation_ForSalesman(),
                      ));
                },
              ),
            ),
            sizedBoxWT10,
            Expanded(
              child: PrimaryButton_Widget(
                text: "Create Order",
                onPressed: () {
                  showConfirmationDialog(context);
                  //Navigator.pop(context);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void showConfirmationDialog(BuildContext context) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return AlertDialog(
          insetPadding: const EdgeInsets.symmetric(horizontal: 10),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(15),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Image.asset(
                "assets/images/Comfirm_Successfull.gif",
                scale: 7,
              ),
              const Text(
                'Order Successfully Created',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 10),
              // Text_Widget(
              //   text: 'Please Confirm Your Phone Order',
              //   fontSize: 11,
              //   fontweight: FontWeight.w400,
              //   color: grey5454,
              //   textAlign: TextAlign.center,
              // ),
              // const SizedBox(height: 7),
              PrimaryButton_Widget(
                text: "Continue",
                onPressed: () {
                  // callNext(PhoneOrderScreen(), context);
                  callNextReplacement(PhoneOrderScreen(), context);
                },
              ),
            ],
          ),
          backgroundColor: whiteFFFF,
        );
      },
    );
  }
}
// For date formatting

class SelectDateTimeContainer extends StatefulWidget {
  const SelectDateTimeContainer({
    super.key,
    required this.text,
    required this.icon,
  });

  final String text;
  final Icon icon;

  @override
  State<SelectDateTimeContainer> createState() =>
      _SelectDateTimeContainerState();
}

class _SelectDateTimeContainerState extends State<SelectDateTimeContainer> {
  String? selectedDate;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      child: Container(
        height: 44,
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(13),
        ),
        child: Row(
          children: [
            Text(
              selectedDate ?? widget.text, // Display date or placeholder text
              style: const TextStyle(
                color: Colors.grey,
                fontSize: 13,
                fontWeight: FontWeight.w400,
              ),
            ),
            const Spacer(),
            widget.icon,
          ],
        ),
      ),
    );
  }
}
