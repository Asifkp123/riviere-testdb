import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/fontSize.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Constants/myColors.dart';
import 'package:riviere/Constants/my_functions.dart';
import 'package:riviere/Modules/Sales%20Executive/controller/createPhoneOrderScreenController.dart';
import 'package:riviere/Modules/Sales%20Executive/views/homeScreen/view/phoneOrderScreen/view/pendingOrderCard_salesExicutive.dart';
import 'package:riviere/Widgets/appbarWidgets/appbar_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/primaryButton_Widget.dart';
import 'package:riviere/Widgets/buttonWidgets/secondaryButton_Widget.dart';
import 'package:riviere/Widgets/costomerCanceled_Widget.dart';
import 'package:riviere/Widgets/customerUnavailable_Widget.dart';
import 'package:riviere/Widgets/textWidget/texts_Widget.dart';

import '../../../../../../../Constants/SizedBox.dart';

class PendingOrdersList_salesExecutive extends StatelessWidget {
  const PendingOrdersList_salesExecutive({super.key});

  @override
  Widget build(BuildContext context) {
    final List<String> customerTypes = [
      'Residence Customer',
      'Corporate Customer',
      'Shop',
      'Watchman'
    ];

    return ListView.separated(
        physics: const NeverScrollableScrollPhysics(),
        shrinkWrap: true,
        itemBuilder: (context, index) => InkWell(
            onTap: () {
              Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        PhoneOrderDetailScreenForSalesExecutive(
                            customerType: customerTypes[index]),
                  ));
            },
            child: PendingOrderCard_salesExecutive(
                customerType: customerTypes[index])),
        separatorBuilder: (context, index) => sizedBoxHT10,
        itemCount: customerTypes.length);
  }
}

class PhoneOrderDetailScreenForSalesExecutive extends StatefulWidget {
  final String customerType;

  const PhoneOrderDetailScreenForSalesExecutive(
      {super.key, required this.customerType});

  @override
  State<PhoneOrderDetailScreenForSalesExecutive> createState() =>
      _PhoneOrderDetailScreenForSalesExecutiveState();
}

class _PhoneOrderDetailScreenForSalesExecutiveState
    extends State<PhoneOrderDetailScreenForSalesExecutive> {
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
    final phoneOrderProvider =
        Provider.of<Createphoneorderscreencontroller>(context);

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
        padding: const EdgeInsets.all(14.0),
        child: ListView(
          children: [
            PendingOrderCard_salesExecutive(
              showUpdateDeliveryTimeButon: false,
              customerType: widget.customerType,
            ),
            const SizedBox(height: 14),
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
                        text: '50 AED / Bottle',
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
                        builder: (context) =>
                            OrderCancellation_ForSalesExecutive(),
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
                  Navigator.pop(context);
                  Navigator.pop(context);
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

class OrderCancellation_ForSalesExecutive extends StatefulWidget {
  const OrderCancellation_ForSalesExecutive({super.key});

  @override
  State<OrderCancellation_ForSalesExecutive> createState() =>
      _OrderCancellation_ForSalesExecutiveState();
}

class _OrderCancellation_ForSalesExecutiveState
    extends State<OrderCancellation_ForSalesExecutive> {
  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;
    return Scaffold(
      backgroundColor: whiteF7F7,
      appBar: Appbar_Widget(
        title: 'Order Cancellation',
        onBackPressed: () {
          Navigator.pop(context);
        },
        height: height / 12.7,
      ),
      body: DefaultTabController(
        length: 2, // Number of tabs
        child: Column(
          children: [
            sizedBoxHT20,
            Center(
                child: Image.asset("assets/icons/orderCancel.png", scale: 1)),
            sizedBoxHT10,
            Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text_Widget(
                  text: 'Order Cancellation, before you go...',
                  fontSize: font14,
                  fontweight: wt500,
                  color: black0000,
                ),
                Text_Widget(
                  text: 'Please tell us why it was cancelled?',
                  fontSize: font12,
                  fontweight: wt400,
                  color: grey5454,
                ),
              ],
            ),
            sizedBoxHT10,
            TabBar(
              unselectedLabelColor: grey5454,
              labelColor: blue8ED0,
              indicatorColor: blue8ED0,
              indicatorWeight: width / 95,
              tabs: [
                Tab(text: 'Customer Canceled'),
                Tab(text: 'Customer Unavailable'),
              ],
              indicatorSize: TabBarIndicatorSize.tab,
            ),
            Expanded(
              child: TabBarView(
                children: [
                  CustomerCanceledWidget(),
                  CustomerUnavailableWidget(),
                ],
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(bottom: 45, left: 10),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text(
                "Go Back",
                style: TextStyle(
                  color: blue8ED0,
                  fontSize: 14,
                  fontWeight: wt600,
                ),
              ),
            ),
            sizedBoxWT10,
            PrimaryButton_Widget(
              text: 'Continue',
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (BuildContext context) {
                    return const AlertBoxOrderCancellation();
                  },
                );
              },
              width: width / 2.25,
              height: height / 20.5,
              textColor: whiteFFFF,
            ),
          ],
        ),
      ),
    );
  }
}

class AlertBoxOrderCancellation extends StatelessWidget {
  const AlertBoxOrderCancellation({super.key});

  @override
  Widget build(BuildContext context) {
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    Future.delayed(const Duration(seconds: 3), () {
      Navigator.pop(context);
      Navigator.pop(context);
      Navigator.pop(context);
    });

    return AlertDialog(
      backgroundColor: Colors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(15),
      ),
      content: Container(
        width: width * 0.88,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ClipOval(
              child: Image.asset(
                "assets/images/Right gif.gif",
                width: 56,
                height: 56,
                fit: BoxFit.cover,
              ),
            ),
            sizedBoxHT10,
            Text_Widget(
              text: 'Order Cancellation Successful',
              fontSize: 13,
              fontweight: wt500,
              color: black0000,
            ),
            sizedBoxHT10,
            const FittedBox(
              fit: BoxFit.fill,
              child: Text(
                'Your Order Cancellation Has Been Processed Successfully',
                style: TextStyle(
                  fontSize: 11,
                  fontWeight: FontWeight.w400,
                ),
                overflow: TextOverflow.visible,
                softWrap: false,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
