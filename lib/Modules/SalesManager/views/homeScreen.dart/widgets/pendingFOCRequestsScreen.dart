import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';
import 'package:riviere/Constants/SizedBox.dart';
import 'package:riviere/Constants/fontWeights.dart';
import 'package:riviere/Modules/SalesManager/Widgets/custom_autocomplete_search.dart';
import 'package:riviere/Modules/SalesManager/controllers/salesmanager_Home_Screen_Controller.dart';

import '../../../../../Constants/fontSize.dart';
import '../../../../../Constants/myColors.dart';
import '../../../../../Widgets/buttonWidgets/primaryButton_Widget.dart';
import '../../../../../Widgets/textWidget/texts_Widget.dart';
import '../focRequestsScreen.dart';

class PendingFocRequestsScreen extends StatelessWidget {
  PendingFocRequestsScreen({super.key});
  final List<String> customerType = [
    'Corparate Customer',
    'Residence Customer',
    'Watchman',
    'Shop',
  ];
  @override
  Widget build(BuildContext context) {
    return Container(
      child: ListView(
        children: [
          sizedBoxHT8,
          CustomAutocomplete(
            showTitle: false,
            height: 50,
            title: "",
            hintText: "Select Routes",
            options: [
              'Rout 101',
              'Rout 102',
              'Rout 103',
              'Rout 104',
              'Rout 105',
              'Rout 106',
            ],
            onSelected: (String selection) {},
            borderRadius: 14,
          ),
          DatePickerButtons(),
          ListView.separated(
              physics: NeverScrollableScrollPhysics(),
              shrinkWrap: true,
              itemBuilder: (context, index) => FOCRequestedPendingDetailCard(
                  showRedGreenIcon: false, customerType: customerType[index]),
              separatorBuilder: (context, index) => sizedBoxHT10,
              itemCount: customerType.length)
        ],
      ),
    );
  }
}

class FOCRequestedPendingDetailCard extends StatelessWidget {
  const FOCRequestedPendingDetailCard(
      {super.key, required this.customerType, required this.showRedGreenIcon});
  final String customerType;
  final bool showRedGreenIcon;

  @override
  Widget build(BuildContext context) {
    final focProvider = Provider.of<SalesManagerHomeScreenController>(context);
    var height = MediaQuery.of(context).size.height;
    var width = MediaQuery.of(context).size.width;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 15),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: whiteFFFF,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text_Widget(
            text: 'New Customer',
            fontSize: 13,
            fontweight: wt400,
          ),
          Text_Widget(
            text: 'Remarks',
            fontSize: 13,
            fontweight: wt400,
            color: redF0303,
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8),
                //  constraints: BoxConstraints(maxWidth: width/1.8,),
                decoration: BoxDecoration(
                  color: blueF3FF,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Row(
                  children: [
                    Padding(
                        padding: const EdgeInsets.symmetric(vertical: 3),
                        child: customerType == "Residence Customer"
                            ? Icon(
                                CupertinoIcons.person,
                                color: Colors
                                    .blue, // Replace with your blue3F9D color
                                size: 13,
                              )
                            : customerType == "Corparate Customer"
                                ? Image.asset(
                                    "assets/icons/corporate.png",
                                    scale: 2.5,
                                    color: blue3F9D,
                                  )
                                : customerType == "Residence Customer"
                                    ? Image.asset(
                                        "assets/images/person.png",
                                        scale: 2.5,
                                        color: blue3F9D,
                                      )
                                    : customerType == "Shop"
                                        ? Image.asset(
                                            "assets/icons/shop.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )
                                        : Image.asset(
                                            "assets/icons/watchman.png",
                                            scale: 2.5,
                                            color: blue3F9D,
                                          )),
                    Padding(
                      padding:
                          const EdgeInsets.only(top: 3, bottom: 3, left: 5),
                      child: Text_Widget(
                        text: customerType,
                        fontSize: font11,
                        color: blue3F9D,
                      ),
                    ),
                  ],
                ),
              ),
              Text_Widget(
                text: '12/12/2024',
                fontSize: 13,
                fontweight: wt400,
              )
            ],
          ),
          sizedBoxHT5,
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.corporate_fare_outlined,
                    color: black0000,
                    size: 24,
                  ),
                  Padding(
                    padding: const EdgeInsets.only(left: 8),
                    child: Text_Widget(
                      text: 'Demo Building Name',
                      fontSize: font14,
                      fontweight: wt500,
                    ),
                  )
                ],
              ),
              Container()
            ],
          ),
          CustomerCardWidgetForSalesManager(
            showContactButtons: true,
          ),
          sizedBoxHT8,
          Row(
            children: [
              Expanded(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    InkWell(
                      onTap: focProvider.decrementFacility,
                      child: CircleAvatar(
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
                      text: '${focProvider.facilityQuantity}',
                      fontSize: font22,
                      fontweight: wt500,
                    ),
                    InkWell(
                      onTap: focProvider.incrementFacility,
                      child: CircleAvatar(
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
              sizedBoxWT8,
              Expanded(
                child: PrimaryButton_Widget(
                  text: "Approve",
                  onPressed: () {},
                  backgroundColor: blue8ED0,
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}

class DatePickerButtons extends StatefulWidget {
  @override
  _DatePickerButtonsState createState() => _DatePickerButtonsState();
}

class _DatePickerButtonsState extends State<DatePickerButtons> {
  DateTime? fromDate;
  DateTime? toDate;

  Future<void> selectDate(BuildContext context, bool isFromDate) async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = DateTime(2000);
    DateTime lastDate = DateTime(2100);

    final DateTime? pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null) {
      setState(() {
        if (isFromDate) {
          fromDate = pickedDate;
        } else {
          toDate = pickedDate;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // From Date Picker
          Expanded(
            child: GestureDetector(
              onTap: () => selectDate(context, true),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  //border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      fromDate != null
                          ? DateFormat('yyyy-MM-dd').format(fromDate!)
                          : 'From Date',
                      style: TextStyle(color: Colors.black),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.calendar_month, color: Colors.black),
                  ],
                ),
              ),
            ),
          ),
          sizedBoxWT8,
          // To Date Picker
          Expanded(
            child: GestureDetector(
              onTap: () => selectDate(context, false),
              child: Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  // border: Border.all(color: Colors.grey),
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      toDate != null
                          ? DateFormat('yyyy-MM-dd').format(toDate!)
                          : 'To Date',
                      style: TextStyle(color: Colors.black),
                    ),
                    const SizedBox(width: 8),
                    const Icon(Icons.calendar_month, color: Colors.black),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
